/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\rewards\reward_cache.gsc
***************************************************/

#using script_7c98336d01c2aba2;
#using scripts\common\logging\playtest_logger;
#using scripts\common\rewards\reward_cache_settings;
#using scripts\common\utility;

#namespace reward_cache;

function spawnrewardcache(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa) {
  if(getdvarint(@ "hash_f5047643143a3941", 0) == 1) {
    thread function_e16bb8976ec7fe45(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa);
    return;
  }

  var_ef09a9be7f01976c = function_a3e4363d792640b2(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa);

  if(!var_ef09a9be7f01976c.success) {
    function_1c06ff6d60be6001(var_baee98df379448aa, 1);
    return;
  }

  lootfunctionargs = var_ef09a9be7f01976c.lootfunctionargs;
  func_oncacheitemtaken = var_ef09a9be7f01976c.func_oncacheitemtaken;
  func_onitemadded = var_ef09a9be7f01976c.func_onitemadded;
  thread function_76b3d44f0bbcffd2(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa);
}

function cleanuprewardcache(rewardcache) {
  function_7ef3bbc623a6e650(rewardcache);
}

function function_ded16316ebf40799(rewardcache, player, lootcontents) {
  if(!isrewardcache(rewardcache)) {
    return;
  }

  if(!isPlayer(player)) {
    return;
  }

  if(!function_81f8943696835ec1(lootcontents)) {
    return;
  }

  grouprewardcache = function_f05326172cca58de(rewardcache, player);

  if(isDefined(grouprewardcache)) {
    function_397a0c8637e0a76e(grouprewardcache, lootcontents);
    return;
  }
}

function function_1b634f56af4b2c30(rewardcache, player) {
  if(!isrewardcache(rewardcache)) {
    return -1;
  }

  if(!isPlayer(player)) {
    return -1;
  }

  grouprewardcache = function_f05326172cca58de(rewardcache, player);

  if(!isDefined(grouprewardcache)) {
    return -1;
  }

  return function_8609f043ae55ffc2(grouprewardcache);
}

function function_8cb9542d8aedb5f7(rewardcache, player, reservedslotindex, item) {
  if(!isrewardcache(rewardcache)) {
    return;
  }

  if(!isPlayer(player)) {
    return;
  }

  if(!isint(reservedslotindex)) {
    return;
  }

  if(!function_81f8943696835ec1([item])) {
    return;
  }

  grouprewardcache = function_f05326172cca58de(rewardcache, player);

  if(!isDefined(grouprewardcache)) {
    return;
  }

  if(reservedslotindex >= grouprewardcache.contents.size) {
    return;
  }

  reserveditem = grouprewardcache.contents[reservedslotindex];

  if(!reserveditem.var_e0f603cef9c13396) {
    return;
  }

  item.var_e0f603cef9c13396 = 1;
  function_c200ccd981bab5b8(grouprewardcache, item, reservedslotindex);
}

function isrewardcache(rewardcache) {
  return isstruct(rewardcache) && rewardcache.isrewardcache;
}

function function_5ce279fad829a1be(grouprewardcache) {
  rewardcache = grouprewardcache.rewardcacheowner;
  nonplayerfound = 0;

  foreach(player in grouprewardcache.playerowners) {
    if(isPlayer(player)) {
      function_9941143ad738972c(rewardcache, player, 2);
      function_647bdbd451e6dd83(rewardcache, player);
      continue;
    }

    nonplayerfound = 1;
  }

  if(nonplayerfound) {
    function_6c5a222c320939f0(rewardcache);
  }
}

function function_68e0647bec178162(rewardcache) {
  foreach(grouprewardcache in rewardcache.grouprewardcaches) {
    function_5ce279fad829a1be(grouprewardcache);
  }
}

function function_b7a770407e22d02(instance, part, state, player, bautouse, usestring) {
  if(!instance.var_b676e2b705962337) {
    return;
  }

  interactionpoint = instance;
  rewardcache = interactionpoint.rewardcacheowner;
  assert(isDefined(rewardcache));
  function_e18bc0df99b155bc(rewardcache, player);
}

function function_83a7eac64f333f2(rewardcache, connectedplayer) {
  function_9de5c30001201a72(rewardcache, connectedplayer);
}

function function_e4abcad98e325366(rewardcache, disconnectedplayer) {
  if(!arraycontains(rewardcache.playerowners, disconnectedplayer)) {
    return;
  }

  function_65c370b8bece4ff1(rewardcache, disconnectedplayer);
  function_7060dadfd7f8d412(rewardcache, disconnectedplayer);

  foreach(grouprewardcache in rewardcache.grouprewardcaches) {
    if(arraycontains(grouprewardcache.playerowners, disconnectedplayer)) {
      grouprewardcache.playerowners = arrayremove(grouprewardcache.playerowners, disconnectedplayer);
    }
  }

  var_ac8b30ccc7c1ab98 = [];
  var_b586bc31ad506f91 = undefined;

  foreach(var_708d5b426571b631 in rewardcache.var_f895f5051913d326) {
    if(var_708d5b426571b631.playerowner == disconnectedplayer) {
      var_b586bc31ad506f91 = var_708d5b426571b631;
      continue;
    }

    var_ac8b30ccc7c1ab98[var_ac8b30ccc7c1ab98.size] = var_708d5b426571b631;
  }

  rewardcache.var_f895f5051913d326 = var_ac8b30ccc7c1ab98;
  function_b8a9778f565e4e68(var_b586bc31ad506f91);
}

function function_6c5a222c320939f0(rewardcache) {
  function_db2babe45c6fd2c4(rewardcache);
  var_ac8b30ccc7c1ab98 = [];
  var_b586bc31ad506f91 = undefined;

  foreach(var_708d5b426571b631 in rewardcache.var_f895f5051913d326) {
    if(!isDefined(var_708d5b426571b631.playerowner)) {
      function_b8a9778f565e4e68(var_b586bc31ad506f91);
      continue;
    }

    var_ac8b30ccc7c1ab98[var_ac8b30ccc7c1ab98.size] = var_708d5b426571b631;
  }

  rewardcache.var_f895f5051913d326 = var_ac8b30ccc7c1ab98;
}

function function_f05326172cca58de(rewardcache, player) {
  foreach(grouprewardcache in rewardcache.grouprewardcaches) {
    if(arraycontains(grouprewardcache.playerowners, player)) {
      return grouprewardcache;
    }
  }
}

function isempty(rewardcache) {
  foreach(grouprewardcache in rewardcache.grouprewardcaches) {
    if(!grouprewardcache_isempty(grouprewardcache)) {
      return false;
    }
  }

  return true;
}

function grouprewardcache_isempty(grouprewardcache) {
  contents = grouprewardcache.contents ?? [];
  items_remaining = 0;

  foreach(item in contents) {
    items_remaining += item.quantity;
  }

  return items_remaining == 0;
}

function function_f4cf6bc9ebcdf5ea(rewardcache) {
  return rewardcache.interactionpoint.origin;
}

function function_e9f4bcef0aa0d128(rewardcache) {
  return rewardcache.interactionpoint.angles;
}

function function_31a07b8539492f52(rewardcache) {
  return arrayremove(level.players, getplayerowners(rewardcache));
}

function getplayerowners(rewardcache) {
  return rewardcache.playerowners;
}

function function_78b44dd54ba16bd8(rewardcache) {
  return arrayremove(getplayerowners(rewardcache), function_e1b5e151f741bf53(rewardcache));
}

function function_e1b5e151f741bf53(rewardcache) {
  return rewardcache.var_96e082602e433228;
}

function private function_e16bb8976ec7fe45(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa) {
  var_f2f0a72e73b5a9a9 = 0;

  if(!isarray(playergroups)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  if(!function_c61e88a8c87af131(placementstruct)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  if(!isfunction(func_openlootablecontainer)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  if(!isfunction(var_c74a1c6030ca10fb)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  if(!isDefined(lootfunctionargs)) {
    lootfunctionargs = spawnStruct();
  } else if(!isstruct(lootfunctionargs)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  if(isDefined(func_oncacheitemtaken) && !isfunction(func_oncacheitemtaken)) {
    func_oncacheitemtaken = undefined;
  }

  if(isDefined(func_onitemadded) && !isfunction(func_onitemadded)) {
    func_onitemadded = undefined;
  }

  playergrouplootstructs = [];
  spawnorigin = namespace_d2aa328dc866256c::getplacementorigin(placementstruct);
  spawnangles = namespace_d2aa328dc866256c::function_a8eeb78f35811f89(placementstruct);

  foreach(playergroup in playergroups) {
    if(!isarray(playergroup)) {
      continue;
    }

    if(playergroup.size == 0) {
      continue;
    }

    lootfunctionargs.reward_group = playergroup;
    lootcontents = [[var_c74a1c6030ca10fb]](lootfunctionargs);
    playergrouplootstructs[playergrouplootstructs.size] = {
      #lootcontents: lootcontents, #playergroup: playergroup
    };
  }

  if(playergrouplootstructs.size == 0) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  var_c786523ebe9c85c0 = namespace_d2aa328dc866256c::function_b1657d4dc2601384(placementstruct);

  if(var_c786523ebe9c85c0) {
    function_28b7ccd0aed5fedb(playergroups, placementstruct, placementstruct);
    placementstruct waittill(#"hash_5c2ff3ac36ee1341", spawnorigin);
    playergrouplootstructs = function_61b54541c9f74de0(playergrouplootstructs);
    var_f2f0a72e73b5a9a9 = 1;
  }

  if(playergrouplootstructs.size == 0) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  rewardcache = function_37a6c747ff8b7a12(rewardcachesettings, spawnorigin, spawnangles, func_openlootablecontainer, func_oncacheitemtaken, func_onitemadded);

  if(!isDefined(rewardcache)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  success = function_c1c5346d80923fa9(rewardcache, playergrouplootstructs);

  if(!success) {
    cleanuprewardcache(rewardcache);
    return;
  }

  function_6f58042e3920bc5(rewardcache);

  if(isDefined(var_baee98df379448aa)) {
    if(!var_f2f0a72e73b5a9a9) {
      waitframe();
    }

    var_baee98df379448aa notify(#"hash_4f4a891a302e4c2c", rewardcache);
  }
}

function private function_76b3d44f0bbcffd2(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa) {
  var_f2f0a72e73b5a9a9 = 0;
  spawnangles = namespace_d2aa328dc866256c::function_a8eeb78f35811f89(placementstruct);
  spawnoriginworkresult = function_40be0779dff5862e();
  var_f5763015457232f5 = function_40be0779dff5862e();
  thread function_986748fbce1ab36d(spawnoriginworkresult, playergroups, placementstruct);
  thread function_408ce3d853ebf4c(var_f5763015457232f5, playergroups, var_c74a1c6030ca10fb, lootfunctionargs);
  workresults = [spawnoriginworkresult, var_f5763015457232f5];

  for(frameswaited = 0; !function_d85d331a04ee9287(workresults); frameswaited++) {
    waitframe();
    var_f2f0a72e73b5a9a9 = 1;
  }

  if(function_9b77e11ca1849ba4(workresults)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  playergrouplootstructs = var_f5763015457232f5.resultobject;
  spawnorigin = spawnoriginworkresult.resultobject;
  playergrouplootstructs = function_61b54541c9f74de0(playergrouplootstructs);

  if(playergrouplootstructs.size == 0) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  rewardcache = function_37a6c747ff8b7a12(rewardcachesettings, spawnorigin, spawnangles, func_openlootablecontainer, func_oncacheitemtaken, func_onitemadded);

  if(!isDefined(rewardcache)) {
    function_1c06ff6d60be6001(var_baee98df379448aa, !var_f2f0a72e73b5a9a9);
    return;
  }

  success = function_c1c5346d80923fa9(rewardcache, playergrouplootstructs);

  if(!success) {
    cleanuprewardcache(rewardcache);
    return;
  }

  function_6f58042e3920bc5(rewardcache);
  function_34f7a384cd5b96c1(var_baee98df379448aa, rewardcache, !var_f2f0a72e73b5a9a9);
}

function private function_34f7a384cd5b96c1(var_d183fae00e665a75, rewardcache, var_3c5d79cd2fc372d2) {
  if(isDefined(var_d183fae00e665a75)) {
    if(var_3c5d79cd2fc372d2) {
      waitframe();
    }

    var_d183fae00e665a75 notify(#"hash_4f4a891a302e4c2c", rewardcache);
  }
}

function private function_1c06ff6d60be6001(var_d183fae00e665a75, var_3c5d79cd2fc372d2) {
  if(isDefined(var_d183fae00e665a75)) {
    if(var_3c5d79cd2fc372d2) {
      waitframe();
    }

    var_d183fae00e665a75 notify(#"hash_4f4a891a302e4c2c", undefined);
  }
}

function private function_3f8402f5481272c0(rewardcache, players, contents) {
  if(!function_89911c82a0b9e825(players)) {
    return 0;
  }

  if(!function_81f8943696835ec1(contents)) {
    return 0;
  }

  grouprewardcache = function_9db9ada24a5e8459(rewardcache, players, contents);

  if(isDefined(grouprewardcache)) {
    rewardcache.grouprewardcaches[rewardcache.grouprewardcaches.size] = grouprewardcache;
  } else {
    return 0;
  }

  var_22c3000324f14682 = 1;

  foreach(player in grouprewardcache.playerowners) {
    function_d070b816336a05ba(rewardcache, player);
    success = function_915a224fa7290eef(rewardcache, player);

    if(!success) {
      var_22c3000324f14682 = 0;
    }
  }

  return var_22c3000324f14682;
}

function private function_c1c5346d80923fa9(rewardcache, playergrouplootstructs) {
  foreach(playergrouplootstruct in playergrouplootstructs) {
    playergroup = playergrouplootstruct.playergroup;
    lootcontents = playergrouplootstruct.lootcontents;
    success = function_3f8402f5481272c0(rewardcache, playergroup, lootcontents);

    if(!success) {
      return false;
    }
  }

  return true;
}

function private function_28b7ccd0aed5fedb(playergroups, placementstruct, var_1d77102df86df295) {
  spawnposition = namespace_d2aa328dc866256c::getplacementorigin(placementstruct);
  searchradius = namespace_d2aa328dc866256c::function_ddb9d24a4c20769e(placementstruct);
  var_8bb2240b9f87816d = namespace_d2aa328dc866256c::function_12c151c4aad6a1af(placementstruct);
  var_4a8b75209d5e2414 = namespace_d2aa328dc866256c::function_da4e4df9e44f22a5(placementstruct);
  var_35df3c4f5148fed9 = function_ac611bdd895cd2d5(playergroups);
  var_31ebf063d0ac2c41 = namespace_f4242316def354f7::function_de717c4405ea13b5(var_8bb2240b9f87816d, var_4a8b75209d5e2414, var_35df3c4f5148fed9);
  var_739ad2ebadfd6c26 = namespace_f4242316def354f7::function_819b627a62584c41();
  namespace_f4242316def354f7::findnearbyspawnpointguaranteed(spawnposition, searchradius, var_31ebf063d0ac2c41, var_739ad2ebadfd6c26, var_1d77102df86df295);
}

function private function_ac611bdd895cd2d5(playergroups) {
  var_9a60d5677ecbe5be = utility::array_random(playergroups);
  var_35df3c4f5148fed9 = utility::array_random(var_9a60d5677ecbe5be);
  return var_35df3c4f5148fed9;
}

function private function_524ee07850648a8(rewardcache, parent, offset, angles, var_deb347af990b69f8) {
  if(var_deb347af990b69f8 ?? 1) {
    thread function_b6d7a8649fe77c0(rewardcache);
  }

  allscriptables = function_244c18b1dfad6f0e(rewardcache);

  foreach(scriptable in allscriptables) {
    scriptable utility::scriptable_setparententity(parent, offset, angles);
  }
}

function private function_244c18b1dfad6f0e(rewardcache) {
  scriptables = [rewardcache.interactionpoint];

  foreach(grouprewardcache in rewardcache.grouprewardcaches) {
    scriptables[scriptables.size] = grouprewardcache;
  }

  foreach(var_708d5b426571b631 in rewardcache.var_f895f5051913d326) {
    scriptables[scriptables.size] = var_708d5b426571b631;
  }

  return scriptables;
}

function private function_d070b816336a05ba(rewardcache, player) {
  rewardcache.playerowners = arraycombineunique(rewardcache.playerowners, [player]);
}

function private function_65c370b8bece4ff1(rewardcache, player) {
  rewardcache.playerowners = arrayremove(rewardcache.playerowners, player);
}

function private function_db2babe45c6fd2c4(rewardcache) {
  rewardcache.playerowners = function_5713d46873b29625(rewardcache.playerowners);
  rewardcache.var_96e082602e433228 = function_5713d46873b29625(rewardcache.var_96e082602e433228);
}

function private function_647bdbd451e6dd83(rewardcache, player) {
  rewardcache.var_96e082602e433228[rewardcache.var_96e082602e433228.size] = player;
}

function private function_7060dadfd7f8d412(rewardcache, player) {
  rewardcache.var_96e082602e433228 = arrayremove(rewardcache.var_96e082602e433228, player);
}

function private function_37a6c747ff8b7a12(rewardcachesettings, origin, angles, func_openlootablecontainer, func_oncacheitemtaken, func_onitemadded) {
  rewardcache = spawnStruct();
  rewardcache.isrewardcache = 1;
  rewardcache.settings = rewardcachesettings;
  rewardcache.func_openlootablecontainer = func_openlootablecontainer;
  rewardcache.func_oncacheitemtaken = func_oncacheitemtaken;
  rewardcache.func_onitemadded = func_onitemadded;
  rewardcache.objectivemarkerid = function_ee43f848d045a583(rewardcachesettings, origin);
  rewardcache.interactionpoint = function_fbc92a6ec083ae49(rewardcache, origin, angles);

  if(!isDefined(rewardcache.interactionpoint)) {
    return;
  }

  rewardcache.grouprewardcaches = [];
  rewardcache.var_f895f5051913d326 = [];
  rewardcache.playerowners = [];
  rewardcache.var_96e082602e433228 = [];
  return rewardcache;
}

function private function_7ef3bbc623a6e650(rewardcache) {
  rewardcache notify(#"cleanup");
  rewardcache endon(#"cleanup");

  foreach(grouprewardcache in rewardcache.grouprewardcaches) {
    function_906326083b990a47(grouprewardcache);
  }

  foreach(var_708d5b426571b631 in rewardcache.var_f895f5051913d326) {
    function_b8a9778f565e4e68(var_708d5b426571b631);
  }

  function_22879cba8a5e02eb(rewardcache.interactionpoint);
  function_de8083401ed1800b(rewardcache);
}

function private function_9db9ada24a5e8459(rewardcacheowner, players, cachecontents) {
  var_41001281e434e29a = reward_cache_settings::function_94deaff283e30496(rewardcacheowner.settings);
  origin = function_f4cf6bc9ebcdf5ea(rewardcacheowner);
  angles = function_e9f4bcef0aa0d128(rewardcacheowner);
  var_41001281e434e29a = function_50d418fd175abbba(var_41001281e434e29a, origin, angles);

  if(!function_cafbc08a677837f2(var_41001281e434e29a, 2, 1)) {
    function_995cab36678ae05b(var_41001281e434e29a);
    return;
  }

  grouprewardcache = var_41001281e434e29a;
  grouprewardcache.var_7ad1223e3184a1dc = 1;
  grouprewardcache.rewardcacheowner = rewardcacheowner;
  grouprewardcache.contents = [];
  grouprewardcache.func_oncacheitemtaken = rewardcacheowner.func_oncacheitemtaken;
  grouprewardcache.onitemtaken = &function_e2edc5ce1c5c3267;
  grouprewardcache.func_onitemadded = rewardcacheowner.func_onitemadded;
  grouprewardcache.playerowners = players;
  grouprewardcache.currentopener = undefined;
  function_397a0c8637e0a76e(grouprewardcache, cachecontents, 1);
  thread function_5c06c8037a72c1de(grouprewardcache);
  return grouprewardcache;
}

function private function_906326083b990a47(grouprewardcache) {
  grouprewardcache notify(#"cleanup");
  function_995cab36678ae05b(grouprewardcache);
}

function private function_e18bc0df99b155bc(rewardcache, player) {
  grouprewardcache = function_f05326172cca58de(rewardcache, player);

  if(isDefined(grouprewardcache)) {
    function_1d4f923f47a526a(grouprewardcache, player);
    argsstruct = spawnStruct();
    argsstruct.cache = grouprewardcache;
    argsstruct.player = player;
    [[rewardcache.func_openlootablecontainer]](argsstruct);
  }
}

function private function_397a0c8637e0a76e(grouprewardcache, newcontents, var_e72e1a13468e6f14 = 0) {
  if(isarray(newcontents)) {
    foreach(item in newcontents) {
      containerindex = grouprewardcache.contents.size;
      function_c200ccd981bab5b8(grouprewardcache, item, containerindex, var_e72e1a13468e6f14);
    }
  }
}

function private function_8609f043ae55ffc2(grouprewardcache) {
  newcontents = [];
  reserveditem = spawnStruct();
  reserveditem.var_e0f603cef9c13396 = 1;
  reserveditem.lootid = 0;
  reserveditem.quantity = 0;
  reserveditemslotindex = grouprewardcache.contents.size;
  grouprewardcache.contents[reserveditemslotindex] = reserveditem;
  return reserveditemslotindex;
}

function private function_c200ccd981bab5b8(grouprewardcache, item, index, var_e72e1a13468e6f14 = 0) {
  grouprewardcache.contents[index] = item;

  if(!var_e72e1a13468e6f14 && isDefined(grouprewardcache.func_onitemadded)) {
    argsstruct = function_dedecae0476eac2b(grouprewardcache, item.lootid, item.quantity, index, grouprewardcache.currentopener);
    [[grouprewardcache.func_onitemadded]](argsstruct);
  }
}

function private function_dedecae0476eac2b(grouprewardcache, lootid, quantity, containerindex, currentopener) {
  return {
    #currentopener: currentopener, #containerindex: containerindex, #quantity: quantity, #lootid: lootid, #grouprewardcache: grouprewardcache
  };
}

function private function_e935e33d8657d825(grouprewardcache) {
  newcontents = [];

  foreach(item in grouprewardcache.contents) {
    var_6c43c2aec76d1df7 = isDefined(item) && item.lootid != 0;
    var_cc9d65c6840d3745 = isDefined(item.quantity) && item.quantity != 0;

    if(var_6c43c2aec76d1df7 && var_cc9d65c6840d3745) {
      newcontents[newcontents.size] = item;
    }
  }

  grouprewardcache.contents = newcontents;
}

function private function_5c06c8037a72c1de(grouprewardcache) {
  grouprewardcache endon(#"cleanup");

  while(true) {
    grouprewardcache waittill(#"closed");
    function_9ce71b9d7a85cd9b(grouprewardcache);
  }
}

function private function_1d4f923f47a526a(grouprewardcache, player) {
  function_92ba4f8b74bed0ac(grouprewardcache);
  rewardcache = grouprewardcache.rewardcacheowner;
  var_e619eedc7570e359 = function_e870a159469c697b(rewardcache, player);
  function_8adce182bf2231(var_e619eedc7570e359);
  grouprewardcache.currentopener = player;
}

function private function_9ce71b9d7a85cd9b(grouprewardcache) {
  function_b1a7acc0632f58e2(grouprewardcache);
  function_2d18d57792e46f73(grouprewardcache);
  grouprewardcache.currentopener = undefined;
}

function private function_e2edc5ce1c5c3267(grouprewardcache, player) {
  rewardcache = grouprewardcache.rewardcacheowner;

  foreach(player in grouprewardcache.playerowners) {
    var_e619eedc7570e359 = function_e870a159469c697b(rewardcache, player);
    function_f531fe379b8a462e(var_e619eedc7570e359);
  }

  if(isDefined(grouprewardcache.func_oncacheitemtaken)) {
    [[grouprewardcache.func_oncacheitemtaken]](grouprewardcache, player);
  }
}

function private function_2d18d57792e46f73(grouprewardcache) {
  if(function_50a907e8b8353ea8(grouprewardcache)) {
    currentopener = grouprewardcache.currentopener;
    rewardcache = grouprewardcache.rewardcacheowner;
    var_e619eedc7570e359 = function_e870a159469c697b(rewardcache, currentopener);
    function_d295956b97f09708(var_e619eedc7570e359);
  }
}

function private function_50a907e8b8353ea8(grouprewardcache) {
  currentopener = grouprewardcache.currentopener;

  if(!isPlayer(currentopener)) {
    return false;
  }

  rewardcache = grouprewardcache.rewardcacheowner;
  var_bef8d8ea8743d34b = reward_cache_settings::function_bf5102d23412c9fa(rewardcache.settings);

  if(!var_bef8d8ea8743d34b) {
    if(grouprewardcache_isempty(grouprewardcache)) {
      return false;
    }
  }

  return true;
}

function private function_92ba4f8b74bed0ac(grouprewardcache) {
  rewardcache = grouprewardcache.rewardcacheowner;

  foreach(player in grouprewardcache.playerowners) {
    if(function_3db97dfd7f0c8060(rewardcache, player) == 0) {
      function_c61374a9b5b4130c(rewardcache, player);
    }
  }
}

function private function_b1a7acc0632f58e2(grouprewardcache) {
  rewardcache = grouprewardcache.rewardcacheowner;

  foreach(player in grouprewardcache.playerowners) {
    if(function_3db97dfd7f0c8060(rewardcache, player) == 0) {
      function_9993b51672c5beab(rewardcache, player);
    }
  }
}

function private function_fbc92a6ec083ae49(rewardcacheowner, origin, angles) {
  var_8b555827f1fb0bf0 = reward_cache_settings::function_6c5d8e4be0979384(rewardcacheowner.settings);
  scriptable_interactionpoint = function_50d418fd175abbba(var_8b555827f1fb0bf0, origin, angles);

  if(!function_cafbc08a677837f2(scriptable_interactionpoint, 1, 1)) {
    function_995cab36678ae05b(scriptable_interactionpoint);
    return;
  }

  interactionpoint = scriptable_interactionpoint;
  interactionpoint.var_b676e2b705962337 = 1;
  interactionpoint.rewardcacheowner = rewardcacheowner;
  return interactionpoint;
}

function private function_22879cba8a5e02eb(interactionpoint) {
  function_995cab36678ae05b(interactionpoint);
}

function private function_b1dc7d497965e446(rewardcacheowner, playerowner) {
  var_94132b2c5008d349 = reward_cache_settings::function_d5a2c090a6cf9fdd(rewardcacheowner.settings);
  origin = function_f4cf6bc9ebcdf5ea(rewardcacheowner);
  angles = function_e9f4bcef0aa0d128(rewardcacheowner);
  var_e619eedc7570e359 = function_50d418fd175abbba(var_94132b2c5008d349, origin, angles, playerowner);

  if(!function_cafbc08a677837f2(var_e619eedc7570e359, 0, 1)) {
    function_995cab36678ae05b(var_e619eedc7570e359);
    return;
  }

  var_708d5b426571b631 = var_e619eedc7570e359;
  var_708d5b426571b631.rewardcacheowner = rewardcacheowner;
  var_708d5b426571b631.playerowner = playerowner;
  return var_708d5b426571b631;
}

function private function_b8a9778f565e4e68(var_708d5b426571b631) {
  function_995cab36678ae05b(var_708d5b426571b631);
}

function private function_915a224fa7290eef(rewardcache, player) {
  var_708d5b426571b631 = function_b1dc7d497965e446(rewardcache, player);

  if(!isDefined(var_708d5b426571b631)) {
    return false;
  }

  rewardcache.var_f895f5051913d326[rewardcache.var_f895f5051913d326.size] = var_708d5b426571b631;
  return true;
}

function private function_2bc70d7e12a4e881(rewardcache, player, rewardcachestate) {
  var_e619eedc7570e359 = function_e870a159469c697b(rewardcache, player);
  var_94132b2c5008d349 = reward_cache_settings::function_d5a2c090a6cf9fdd(rewardcache.settings);

  if(isDefined(var_e619eedc7570e359)) {
    function_a1789ed6ac758d44(var_e619eedc7570e359, var_94132b2c5008d349, rewardcachestate);
  }
}

function private function_e870a159469c697b(rewardcache, player) {
  foreach(var_708d5b426571b631 in rewardcache.var_f895f5051913d326) {
    if(var_708d5b426571b631.playerowner == player) {
      return var_708d5b426571b631;
    }
  }
}

function function_cf0329c600b38bc5(rewardcache, player) {
  utility::callsharedfunc(#"reward_cache", #"showrewardcachemarkertoplayer", rewardcache, player);
}

function function_ea1c739324051b81(rewardcache, player) {
  utility::callsharedfunc(#"reward_cache", #"hiderewardcachemarkerfromplayer", rewardcache, player);
}

function private function_b6d7a8649fe77c0(rewardcache) {
  rewardcache endon(#"cleanup");

  while(true) {
    waitframe();
    utility::callsharedfunc(#"reward_cache", #"updaterewardcachemarkerposition", rewardcache);
  }
}

function private function_ee43f848d045a583(rewardcachesettings, origin) {
  return utility::callsharedfunc(#"reward_cache", #"createrewardcacheobjectivemarker", rewardcachesettings, origin);
}

function private function_de8083401ed1800b(rewardcache) {
  return utility::callsharedfunc(#"reward_cache", #"destroyrewardcacheobjectivemarker", rewardcache);
}

function private function_6f58042e3920bc5(rewardcache) {
  inactiveplayers = function_31a07b8539492f52(rewardcache);

  foreach(player in inactiveplayers) {
    function_9941143ad738972c(rewardcache, player, 1);
  }

  activeplayers = function_78b44dd54ba16bd8(rewardcache);

  foreach(player in activeplayers) {
    function_9941143ad738972c(rewardcache, player, 0);
  }

  var_1cb0d38c79cf1d9d = function_e1b5e151f741bf53(rewardcache);

  foreach(player in var_1cb0d38c79cf1d9d) {
    function_9941143ad738972c(rewardcache, player, 2);
  }
}

function function_9de5c30001201a72(rewardcache, player) {
  state = function_3db97dfd7f0c8060(rewardcache, player);
  function_9941143ad738972c(rewardcache, player, state);
}

function private function_3db97dfd7f0c8060(rewardcache, player) {
  if(arraycontains(function_e1b5e151f741bf53(rewardcache), player)) {
    return 2;
  }

  if(arraycontains(getplayerowners(rewardcache), player)) {
    return 0;
  }

  return 1;
}

function private function_9993b51672c5beab(rewardcache, player) {
  rewardcache.interactionpoint enablescriptableplayeruse(player);
}

function private function_c61374a9b5b4130c(rewardcache, player) {
  rewardcache.interactionpoint disablescriptableplayeruse(player);
}

function private function_9941143ad738972c(rewardcache, player, rewardcachestate) {
  if(rewardcachestate == 0) {
    function_9993b51672c5beab(rewardcache, player);
    function_cf0329c600b38bc5(rewardcache, player);
  } else {
    function_c61374a9b5b4130c(rewardcache, player);
    function_ea1c739324051b81(rewardcache, player);
  }

  function_2bc70d7e12a4e881(rewardcache, player, rewardcachestate);
}

function function_74471f8245ac348c(scriptableassetname, rewardcachescriptabletype) {
  if(!isDefined(scriptableassetname)) {
    return;
  }

  scriptableinfo = function_dc6f53f8d098ce71(scriptableassetname);
  function_500ec279b11b5d4f(scriptableinfo, rewardcachescriptabletype);
  return scriptableinfo;
}

function function_dc6f53f8d098ce71(scriptable_assetname, scriptablepartname, var_898c4627b30f2532, var_93afa6dd46410b2e, var_e7ddc1c3c4d8d8f4) {
  scriptableinfo = spawnStruct();
  scriptableinfo.assetname = scriptable_assetname;
  scriptableinfo.scriptablepartname = scriptablepartname;
  scriptableinfo.var_898c4627b30f2532 = var_898c4627b30f2532;
  scriptableinfo.var_93afa6dd46410b2e = var_93afa6dd46410b2e;
  scriptableinfo.var_e7ddc1c3c4d8d8f4 = var_e7ddc1c3c4d8d8f4;
  return scriptableinfo;
}

function private function_500ec279b11b5d4f(scriptableinfo, rewardcachescriptabletype) {
  switch (rewardcachescriptabletype) {
    case 0:
      function_5828f0a6c7bb9dfc(scriptableinfo);
      break;
    case 1:
      function_a143ef429e1f312f(scriptableinfo);
      break;
    case 2:
      function_6b5aa1fd380373d7(scriptableinfo);
      break;
    default:
      return;
  }
}

function private function_a143ef429e1f312f(scriptableinfo) {
  scriptableinfo.scriptablepartname = "body";
  scriptableinfo.var_898c4627b30f2532 = "rewardcache_interactionpoint";
  scriptableinfo.var_93afa6dd46410b2e = undefined;
  scriptableinfo.var_e7ddc1c3c4d8d8f4 = undefined;
}

function private function_6b5aa1fd380373d7(scriptableinfo) {
  scriptableinfo.scriptablepartname = "body";
  scriptableinfo.var_898c4627b30f2532 = "rewardcache_lootcache";
  scriptableinfo.var_93afa6dd46410b2e = undefined;
  scriptableinfo.var_e7ddc1c3c4d8d8f4 = undefined;
}

function private function_5828f0a6c7bb9dfc(scriptableinfo) {
  scriptableinfo.scriptablepartname = "body";
  scriptableinfo.var_898c4627b30f2532 = "rewardcache_active";
  scriptableinfo.var_93afa6dd46410b2e = "rewardcache_inactive";
  scriptableinfo.var_e7ddc1c3c4d8d8f4 = "rewardcache_despawn";
}

function private function_50d418fd175abbba(scriptableinfo, origin, angles, playerowner) {
  assetname = scriptableinfo.assetname;
  scriptable = undefined;

  if(isDefined(playerowner)) {
    payload = [#"teamselect", playerowner getentitynumber()];
    scriptable = spawnscriptable(assetname, origin, angles, undefined, payload);
  } else {
    scriptable = spawnscriptable(assetname, origin, angles);
  }

  if(!isDefined(scriptable)) {
    return;
  }

  function_a1789ed6ac758d44(scriptable, scriptableinfo, 0);
  return scriptable;
}

function private function_995cab36678ae05b(rewardcachescriptable) {
  if(!isDefined(rewardcachescriptable)) {
    return;
  }

  if(isent(rewardcachescriptable)) {
    rewardcachescriptable delete();
    return;
  }

  rewardcachescriptable freescriptable();
}

function private function_a1789ed6ac758d44(scriptable, scriptableinfo, rewardcachestate) {
  scriptablepartname = scriptableinfo.scriptablepartname;
  scriptablestatename = undefined;

  switch (rewardcachestate) {
    case 0:
      scriptablestatename = scriptableinfo.var_898c4627b30f2532;
      break;
    case 1:
      scriptablestatename = scriptableinfo.var_f0a586f1c7e9a40b;
      break;
    case 2:
      scriptablestatename = scriptableinfo.var_e7ddc1c3c4d8d8f4;
      break;
    default:
      assertmsg("<dev string:x24>" + rewardcachestate + "<dev string:x38>");
      return;
  }

  function_6b7652dd09aa6214(scriptable, scriptablepartname, scriptablestatename);
}

function private function_6b7652dd09aa6214(scriptable, scriptablepartname, scriptablestatename) {
  if(scriptable getscriptableparthasstate(scriptablepartname, scriptablestatename)) {
    scriptable setscriptablepartstate(scriptablepartname, scriptablestatename);
  }
}

function private function_575980396450b379(scriptable, scriptablepartname, var_f9ee6f3ecbddbbf1, var_48411965732b0836) {
  scriptable notify(scriptablepartname);
  scriptable endon(scriptablepartname);
  var_d3e9852de0aca1fb = scriptable getscriptableparthasstate(scriptablepartname, var_f9ee6f3ecbddbbf1);
  var_3422b788befdce4 = scriptable getscriptableparthasstate(scriptablepartname, var_48411965732b0836);

  if(var_d3e9852de0aca1fb && var_3422b788befdce4) {
    function_6b7652dd09aa6214(scriptable, scriptablepartname, var_f9ee6f3ecbddbbf1);
    waitframe();

    if(isDefined(scriptable)) {
      function_6b7652dd09aa6214(scriptable, scriptablepartname, var_48411965732b0836);
    }

    return;
  }

  if(var_d3e9852de0aca1fb && !var_3422b788befdce4) {}
}

function private function_f531fe379b8a462e(scriptable) {
  thread function_575980396450b379(scriptable, "onitemtaken", "rewardcache_onitemtaken", "rewardcache_inactive");
}

function private function_d295956b97f09708(scriptable) {
  thread function_575980396450b379(scriptable, "onclosed", "rewardcache_onclosed", "rewardcache_inactive");
}

function private function_8adce182bf2231(scriptable) {
  thread function_575980396450b379(scriptable, "onopened", "rewardcache_onopened", "rewardcache_inactive");
}

function function_a1922535df5be8d8() {
  if(!isDefined(level.var_e7b32e4c47188e7)) {
    level.var_e7b32e4c47188e7 = playtest_logger::function_81cc4ca859a01d68(@ "hash_9a8fd13708d50583", @ "hash_9d0c095771c6026d", @ "hash_813ebb2dc2b30d1c", @ "hash_693c22d6aae40d2e", @ "hash_176196b9a9745584", @ "hash_56641085422a272c", @ "hash_bd0e9311e61ffefa", "REWARD_CACHE_LOG ");
  }

  return level.var_e7b32e4c47188e7;
}

function private function_a3e4363d792640b2(rewardcachesettings, playergroups, placementstruct, func_openlootablecontainer, var_c74a1c6030ca10fb, lootfunctionargs, func_oncacheitemtaken, func_onitemadded, var_baee98df379448aa) {
  result = {
    #func_onitemadded: func_onitemadded, #func_oncacheitemtaken: func_oncacheitemtaken, #lootfunctionargs: lootfunctionargs, #success: 1
  };

  if(!isarray(playergroups)) {
    result.success = 0;
  } else if(playergroups.size == 0) {
    result.success = 0;
  }

  if(!function_c61e88a8c87af131(placementstruct)) {
    result.success = 0;
  }

  if(!isfunction(func_openlootablecontainer)) {
    result.success = 0;
  }

  if(!isfunction(var_c74a1c6030ca10fb)) {
    result.success = 0;
  }

  if(!isDefined(lootfunctionargs)) {
    result.lootfunctionargs = spawnStruct();
  } else if(!isstruct(lootfunctionargs)) {
    result.success = 0;
  }

  if(isDefined(func_oncacheitemtaken) && !isfunction(func_oncacheitemtaken)) {
    result.func_oncacheitemtaken = undefined;
  }

  if(isDefined(func_onitemadded) && !isfunction(func_onitemadded)) {
    result.func_onitemadded = undefined;
  }

  return result;
}

function function_81f8943696835ec1(var_2340e0190214ba7d) {
  if(!isarray(var_2340e0190214ba7d)) {
    return false;
  }

  foreach(lootitem in var_2340e0190214ba7d) {
    if(!isstruct(lootitem) || !(isDefined(lootitem.lootid) && isDefined(lootitem.quantity))) {
      return false;
    }
  }

  return true;
}

function function_c61e88a8c87af131(var_351b63bf1bd817e3) {
  return isstruct(var_351b63bf1bd817e3) && isDefined(var_351b63bf1bd817e3.origin) && isDefined(var_351b63bf1bd817e3.angles);
}

function function_89911c82a0b9e825(rewardgroup) {
  if(!isarray(rewardgroup)) {
    return false;
  }

  foreach(player in rewardgroup) {
    if(!isPlayer(player)) {
      return false;
    }
  }

  return true;
}

function private function_61b54541c9f74de0(playergrouplootstructs) {
  var_9dfac2a2c8884bc4 = [];

  foreach(grouplootstruct in playergrouplootstructs) {
    validplayers = function_fe63057a0c3f3191(grouplootstruct.playergroup);

    if(validplayers.size > 0) {
      grouplootstruct.playergroup = validplayers;
      var_9dfac2a2c8884bc4[var_9dfac2a2c8884bc4.size] = grouplootstruct;
    }
  }

  return var_9dfac2a2c8884bc4;
}

function private function_fe63057a0c3f3191(array) {
  validplayers = [];

  foreach(player in array) {
    if(isPlayer(player)) {
      validplayers[validplayers.size] = player;
    }
  }

  return validplayers;
}

function private function_cafbc08a677837f2(scriptableinstance, rewardcachescriptabletype, logerrors = 0) {
  if(!isDefined(scriptableinstance)) {
    return false;
  }

  scriptableinfo = spawnStruct();
  function_500ec279b11b5d4f(scriptableinstance, rewardcachescriptabletype);
  missingstates = function_9ea4023cf3b02f86(scriptableinstance, scriptableinfo);

  if(missingstates.size != 0) {
    return false;
  }

  return true;
}

function private function_9ea4023cf3b02f86(scriptableinstance, scriptableinfo) {
  requiredstates = [scriptableinfo.var_898c4627b30f2532, scriptableinfo.var_93afa6dd46410b2e, scriptableinfo.var_e7ddc1c3c4d8d8f4];
  requiredstates = function_5713d46873b29625(requiredstates);
  return function_447e94aacea60288(scriptableinstance, scriptableinfo.scriptablepartname, requiredstates);
}

function private function_447e94aacea60288(scriptableinstance, partnametocheck, var_a4bd9999ef2b5398) {
  missingstates = [];

  foreach(statename in var_a4bd9999ef2b5398) {
    if(!scriptableinstance getscriptableparthasstate(partnametocheck, statename)) {
      missingstates[missingstates.size] = statename;
    }
  }

  return missingstates;
}

function private function_40be0779dff5862e() {
  return {
    #resultstatus: 0, #resultobject: undefined
  };
}

function private function_d85d331a04ee9287(workresults) {
  foreach(workresult in workresults) {
    if(workresult.resultstatus == 0) {
      return false;
    }
  }

  return true;
}

function private function_9b77e11ca1849ba4(workresults) {
  foreach(workresult in workresults) {
    if(workresult.resultstatus == 2) {
      return true;
    }
  }

  return false;
}

function private function_3ee888a09a3b40a5() {
  return max(1, getdvarint(@ "hash_4e2904a76ce33e39", 8));
}

function private function_986748fbce1ab36d(spawnoriginworkresult, playergroups, placementstruct) {
  var_c786523ebe9c85c0 = namespace_d2aa328dc866256c::function_b1657d4dc2601384(placementstruct);

  if(var_c786523ebe9c85c0) {
    var_1d77102df86df295 = spawnStruct();
    function_28b7ccd0aed5fedb(playergroups, placementstruct, var_1d77102df86df295);
    var_1d77102df86df295 waittill(#"hash_5c2ff3ac36ee1341", spawnorigin);
  } else {
    spawnorigin = namespace_d2aa328dc866256c::getplacementorigin(placementstruct);
  }

  spawnoriginworkresult.resultobject = spawnorigin;
  spawnoriginworkresult.resultstatus = 1;
}

function private function_408ce3d853ebf4c(var_f5763015457232f5, playergroups, var_c74a1c6030ca10fb, lootfunctionargs) {
  playergrouplootstructs = [];
  var_4ecf9903619daba2 = function_3ee888a09a3b40a5();
  var_17b8ab11f4fab80f = ceil(playergroups.size / var_4ecf9903619daba2);
  var_2355a4d2d198e5e2 = 0;
  var_d63b65d30d1f1ee0 = 0;

  foreach(playergroup in playergroups) {
    if(var_2355a4d2d198e5e2 == var_17b8ab11f4fab80f) {
      waitframe();
      var_2355a4d2d198e5e2 = 0;
    }

    if(!isarray(playergroup)) {
      continue;
    }

    validplayersingroup = function_fe63057a0c3f3191(playergroup);

    if(validplayersingroup.size == 0) {
      continue;
    }

    lootfunctionargs.reward_group = validplayersingroup;
    lootcontents = [[var_c74a1c6030ca10fb]](lootfunctionargs);
    playergrouplootstructs[playergrouplootstructs.size] = {
      #lootcontents: lootcontents, #playergroup: validplayersingroup
    };
    var_2355a4d2d198e5e2++;
    var_d63b65d30d1f1ee0++;
  }

  var_f5763015457232f5.resultobject = playergrouplootstructs;
  var_f5763015457232f5.resultstatus = 1;
}