/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_782ed84671b152fb.gsc
**********************************************/

#using script_44102c05f33e9b1e;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_70ebaadbdb24c64d;

function init() {
  level.var_11133cb0607b498f = level.var_11133cb0607b498f ?? {};
  level.var_11133cb0607b498f.var_7df46f7e792a7ed = [];
  level.var_11133cb0607b498f.var_7df46f7e792a7ed["addCallbacksForContextualTips"] = &addCallbacksForContextualTips;
}

function function_cc2f74a7cb8daa12(var_891c1e15e69a5293) {
  self.var_11133cb0607b498f = self.var_11133cb0607b498f ?? {};
  self.var_11133cb0607b498f.var_48f40acb84a2265c = self.var_11133cb0607b498f.var_48f40acb84a2265c ?? [];

  if(!self.var_11133cb0607b498f.var_48f40acb84a2265c[var_891c1e15e69a5293]) {
    self.var_11133cb0607b498f.var_48f40acb84a2265c[var_891c1e15e69a5293] = [];
    var_81b93d3cf5844830 = level.var_11133cb0607b498f.var_3128982b9edb0001[var_891c1e15e69a5293];

    if(var_81b93d3cf5844830) {
      foreach(key, value in var_81b93d3cf5844830) {
        self.var_11133cb0607b498f.var_48f40acb84a2265c[var_891c1e15e69a5293][key] = value;
      }
    }
  }

  return self.var_11133cb0607b498f.var_48f40acb84a2265c[var_891c1e15e69a5293];
}

function addCallbacksForContextualTips(params) {
  callback::add(params.callbackname, &function_590b61c93b9bda37, params);
}

function function_590b61c93b9bda37(params, additionalparams) {
  if(!isPlayer(self) || isbot(self)) {
    return;
  }

  var_48f40acb84a2265c = function_cc2f74a7cb8daa12(additionalparams.var_891c1e15e69a5293);

  switch (additionalparams.callbacktype) {
    case #"hash_a0c0b0fcd18bbfc8":
      var_48f40acb84a2265c[additionalparams.datakey] = additionalparams.var_9b3000a2f37ff90f;
      break;
    case #"hash_17bb2ffef212433b":
      var_48f40acb84a2265c[additionalparams.datakey] = (var_48f40acb84a2265c[additionalparams.datakey] ?? 0) + additionalparams.var_9b3000a2f37ff90f;
      break;
    default:
      break;
  }
}

function function_69d58ce278635296() {
  level.var_31ba871bbc6d3d12[#"condfalse"] = &function_5dbf24e659c0aa09;
}

function function_c2198fe46a43aff8(tipindex, data) {
  assert(isint(tipindex) && tipindex >= 0 && tipindex < 100, "<dev string:x24>" + tipindex);
  keyhash = getxhash(data.key);
  level.contextualtips[keyhash] = data;
  level.var_13483806c100ad3e[tipindex] = keyhash;
  level.var_2e3590a0be8bd1ef[keyhash] = tipindex;
}

function function_5dbf24e659c0aa09() {
  return false;
}

function function_1081d0f46308197a() {
  data = spawnStruct();
  data.key = "Prematch";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.inprematch = 1;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_fa2a31ff3c992888;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_41a8ddbbb7993cdf;
  function_c2198fe46a43aff8(0, data);
}

function function_d43d10b864e0ad45() {
  data = spawnStruct();
  data.key = "ParachuteControls";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_239f1a2e516d9e97;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_4decc7d41f685eea;
  data.endconditions = [];
  data.endconditions[0] = spawnStruct();
  data.endconditions[0].func = #"hash_2985d7fb1675a4c9";
  data.endconditions[0].action = #"hash_e175bca8011c1c15";
  level.var_31ba871bbc6d3d12[#"hash_e175bca8011c1c15"] = &namespace_44e68768d1d1a5d6::function_96e54646554bf124;
  function_c2198fe46a43aff8(1, data);
}

function function_f7ae54e608caaa8f() {
  data = spawnStruct();
  data.key = "SupplyCache";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_b40e6af1bca2e1c1;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_764a6f92fb3f1e50;
  function_c2198fe46a43aff8(2, data);
  callback::add("lootcache_looted", &namespace_44e68768d1d1a5d6::function_2f7e8aea3e552c46);
}

function function_41321fd83620de64() {
  data = spawnStruct();
  data.key = "Inventory";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 20;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_15e8c2db227acfab;
  function_c2198fe46a43aff8(3, data);
  level thread namespace_44e68768d1d1a5d6::function_5a5268fd00fbd788();
}

function function_73388a5bcfe6c6b6() {
  data = spawnStruct();
  data.key = "Map";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 20;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_bad2eaf0cf5510a0;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_1c6c6e87122d0c9;
  function_c2198fe46a43aff8(4, data);
}

function function_e434792ce13fb774() {
  data = spawnStruct();
  data.key = "BuyStation";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_505083ed8776ba06;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_a2fadcb4852edcfd;
  function_c2198fe46a43aff8(5, data);
}

function function_30a05ad3fe3a00af() {
  data = spawnStruct();
  data.key = "Armor";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_7469a2b459512969;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_6007f889a2f1ca7c;
  function_c2198fe46a43aff8(6, data);
}

function function_b511e5fc0ac11e15() {
  data = spawnStruct();
  data.key = "LoadoutDrop";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_4b7b04c28bcd5e0f;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_ecb4cfeeea0f2e66;
  function_c2198fe46a43aff8(7, data);
}

function function_817ae4c0ebff89aa() {
  data = spawnStruct();
  data.key = "Contract";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_b390b4db4291a3e4;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_de7f57a58497cb73;
  function_c2198fe46a43aff8(8, data);
}

function function_5292b7d150248473() {
  data = spawnStruct();
  data.key = "GasClose";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_ed5db8d44e66b0e1;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_55d2c5926889dd5a;
  function_c2198fe46a43aff8(9, data);
}

function function_714a7f2cc53f688e() {
  data = spawnStruct();
  data.key = "GasAvoid";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_2cae950dde3c313b;
  function_c2198fe46a43aff8(10, data);
}

function function_a8bf1b5d0438ad19() {
  data = spawnStruct();
  data.key = "GasMask";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_46355408a8f5b396;
  function_c2198fe46a43aff8(11, data);
}

function function_24d0b37b472884f3() {
  data = spawnStruct();
  data.key = "BuyBack";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_d11df06dfc63beb1;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_da96c8389f9e70b4;
  data.var_7df69b09c1a2a1c9 = 1;
  function_c2198fe46a43aff8(12, data);
}

function function_4d236e5bf63ee9cc() {
  data = spawnStruct();
  data.key = "Gulag";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.ingulag = 1;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_d6f4feada417e0fe;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_34d363d56476b073;
  function_c2198fe46a43aff8(13, data);
}

function function_c45d107fae9123b9() {
  data = spawnStruct();
  data.key = "EnemyDowned";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_b6ed34fdf8814f4b;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_b0dfe8e28849286a;
  data.var_dd0eac742e1ea485 = 1;
  function_c2198fe46a43aff8(14, data);
}

function function_a830241cc164f893() {
  data = spawnStruct();
  data.key = "ReviveAlly";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_a94d2d2d51fa7c9;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_426acec7a58d5e6a;
  function_c2198fe46a43aff8(15, data);
}

function initializesprint() {
  data = spawnStruct();
  data.key = "Sprint";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_e74bbb2e536cec42;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_ab9c7c897605a051;
  function_c2198fe46a43aff8(16, data);
}

function initializemovement() {
  data = spawnStruct();
  data.key = "Movement";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_72895e0151a7e65f;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_9fccfef2c76a3d50;
  function_c2198fe46a43aff8(17, data);
}

function initializeswimming() {
  data = spawnStruct();
  data.key = "Swimming";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 40;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_512b2c1304a42d13;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_8ad2aa2207e163a8;
  function_c2198fe46a43aff8(18, data);
}

function function_415ae47b5abab275() {
  data = spawnStruct();
  data.key = "PerkPack";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_e93aeaf085511858;
  function_c2198fe46a43aff8(19, data);
}

function initializearmorvest() {
  data = spawnStruct();
  data.key = "ArmorVest";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_7225860b161daa0a;
  function_c2198fe46a43aff8(20, data);
}

function function_867d8f76e6aa98ad() {
  data = spawnStruct();
  data.key = "FalseFlag";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_2c75a06270b84176;
  function_c2198fe46a43aff8(32, data);
}

function function_e7f7ad9b7318b728() {
  data = spawnStruct();
  data.key = "HVLZ";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_e2aa62faf61d0172;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_3f7367749c067bb1;
  function_c2198fe46a43aff8(33, data);
}

function initializecontrols() {
  data = spawnStruct();
  data.key = "Controls";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 60;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_ef247399120b8628;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_ac85f6b6f4b1c457;
  function_c2198fe46a43aff8(21, data);
}

function function_5f0cdf77c54f36ec() {
  data = spawnStruct();
  data.key = "TrainControls";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_655dbd39bdca1172;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_6351cb9a97bc5363;
  function_c2198fe46a43aff8(22, data);
}

function function_4ccfbaf45618c66c() {
  data = spawnStruct();
  data.key = "DrivingGas";
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = 30;
  data.condfunc = &namespace_44e68768d1d1a5d6::function_7068309d25365934;
  data.execfunc = &namespace_44e68768d1d1a5d6::function_4e24335ca30b4bf1;
  function_c2198fe46a43aff8(23, data);
}

function function_c5e5437dd11aa222(var_faa4c9a5c9854f0c, tipindex) {
  if(utility::issharedfuncdefined(var_faa4c9a5c9854f0c, #"initializeftuedata")) {
    data = [[utility::getsharedfunc(var_faa4c9a5c9854f0c, #"initializeftuedata")]]();
    function_c2198fe46a43aff8(tipindex, data);
  }
}

function function_2a1ffa928d6acd27() {
  thread namespace_44e68768d1d1a5d6::function_8ec5da1736d6205d();
}

function function_e7f1fa10c009bf55(key, priority, condfunc, execfunc) {
  data = spawnStruct();
  data.key = key;
  data.var_887f369888f42d5b = [0, 1, 2, 3];
  data.priority = priority;
  data.condfunc = condfunc;
  data.execfunc = execfunc;
  return data;
}