/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_fce6a4f48ce9847.gsc
*********************************************/

#using script_208a12cbcccbfa63;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_inventory_groups.gsc;
#using script_629fd7d4479d556d;
#using scripts\mp\quickprompt.gsc;
#using script_6995a3eb7d571a9f;
#using scripts\mp\health_chunks.gsc;
#using scripts\common\callbacks;
#using scripts\common\dev;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\armor;
#using scripts\mp\flags;
#using scripts\mp\loot\common_item;
#using scripts\mp\playerhealth;

#namespace namespace_c96d31a1521582c1;

function private autoexec __init__system__() {
  system::register(#"hash_8367e525f77f66b0", #"hash_639fbf247da7f09d", &init, undefined);
}

function private init() {
  if(!isenabled() || !common_item::items_isenabled()) {
    return;
  }

  function_bd7c8a2556eaef1b();
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"player_damaged", &onplayerdamaged);
  callback::add(#"hash_f73c7f07acadb8e1", &function_c14cbd2b301dcaf1);
  callback::add(#"player_spawned", &OnSpawned);
  callback::add(#"hash_8a9074faaf7b732f", &function_feb3b1429e105dec);
  callback::add(#"hash_a382cb0476596a3c", &function_d5654e1a4c6202c7);
  callback::add(#"hash_af86079511109cd5", &function_5ee702f5eb5d65e8);
  callback::add(#"hash_9741c7ee14b21924", &function_964e631da185fc64);
  callback::add(#"hash_aa7c0dbef3e86ee4", &function_be5aa2b016d17cbd);
  callback::add(#"hash_42a07c459e05796d", &function_88beb0b0354f83e);
  callback::add(#"armor_damaged", &function_67ea77a1c360b27);
  callback::add(#"hash_2e196020fbbbe5a8", &function_88beb0b0354f83e);
  callback::add(#"hash_53881fc7cd6e3503", &function_88beb0b0354f83e);
  callback::add(#"hash_91012fd98c668c5f", &function_25dfeb2a608a9131);

  if(health_chunks::isenabled()) {
    callback::add(#"hash_564154fd82037502", &function_ab3de13d2a78dd8c);
    callback::add(#"hash_9f85dd470a0b7a0c", &function_ab3de13d2a78dd8c);
  }

  utility::registersharedfunc(#"hash_8367e525f77f66b0", #"hash_ccaff0c8d05d796", &function_3e75b34009daf933);

  thread dev::devcommandwatcher(@ "hash_a51f3c7825138039", &function_d6720a92e1898efb);
}

function isenabled() {
  return getdvarint(@ "hash_ec84f0b5e4230a9f", istrue(level.gametypebundle.var_346b669e78a5157d));
}

function private function_bd7c8a2556eaef1b() {
  if(!isDefined(level.var_aa5d856ff74f6b34)) {
    level.var_aa5d856ff74f6b34 = [];
  }

  var_ddfbc7691b51df3d = [#"hash_564154fd82037502"];
  var_13950fa389818dfd = [#"player_damaged"];
  var_13950fa389818dfd = arraycombine(var_13950fa389818dfd, var_ddfbc7691b51df3d);
  var_25441fcd3a5efe3f = [#"hash_a382cb0476596a3c"];
  var_2148deef9d98bddf = [#"hash_c656c190f3aa3ff"];
  var_7ea483c935fc4fda = [#"hash_aa7c0dbef3e86ee4", #"armor_damaged", #"hash_2e196020fbbbe5a8"];
  var_da5a803d2e34a22c = [#"hash_49297ede69697865"];
  var_aacf3202f9286486 = [#"hash_8202d29dd9e45bc9", #"hash_7f2ab1c469498f65"];
  function_91d951100a9cd2ed("NONE", &function_5f17b1802122dfb1, [#"hash_ea42d01838887f04"]);
  function_91d951100a9cd2ed("BANDAGE", &function_aaa19462edbc8628, var_ddfbc7691b51df3d);
  function_91d951100a9cd2ed("MEDKIT", &function_dfbedfe2535b1c18, var_ddfbc7691b51df3d);
  function_91d951100a9cd2ed("PAIN_KILLERS", &function_aebf36cfa34093c4, var_13950fa389818dfd);
  function_91d951100a9cd2ed("NOREPINEPHRINE", &function_5f17b1802122dfb1, var_25441fcd3a5efe3f);
  function_91d951100a9cd2ed("SEDATIVE_INHALER", &function_5f17b1802122dfb1, var_2148deef9d98bddf);
  function_91d951100a9cd2ed("ARMOR", &function_f265964fc950467b, var_7ea483c935fc4fda);
  function_91d951100a9cd2ed("RAD_BLOCKERS", &function_5f17b1802122dfb1, var_da5a803d2e34a22c);
  function_91d951100a9cd2ed("NVG", &function_70abb62c015faa43, var_aacf3202f9286486);
}

function private function_91d951100a9cd2ed(var_9a868ae1400e3424, var_e93626ade8200569, var_f955eb87595f422e, comparefunc, var_ed87842e2b91e859) {
  if(!isDefined(level.var_aa5d856ff74f6b34[var_9a868ae1400e3424])) {
    level.var_aa5d856ff74f6b34[var_9a868ae1400e3424] = {};
  }

  if(!isDefined(level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items)) {
    level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items = [];
  }

  level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_e93626ade8200569 = var_e93626ade8200569;
  level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].comparefunc = comparefunc;
  level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_f955eb87595f422e = var_f955eb87595f422e;
  level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_ed87842e2b91e859 = var_ed87842e2b91e859;

  if(!isDefined(level.var_b9879b8ca3f4afac)) {
    level.var_b9879b8ca3f4afac = [];
  }

  foreach(event in var_f955eb87595f422e) {
    if(!isDefined(level.var_b9879b8ca3f4afac[event])) {
      level.var_b9879b8ca3f4afac[event] = [];
    }

    level.var_b9879b8ca3f4afac[event] = arraycombineunique(level.var_b9879b8ca3f4afac[event], [var_9a868ae1400e3424]);
  }
}

function private function_c03321eb45610b7b(callbackevent) {
  if(!level.var_b9879b8ca3f4afac) {
    return [];
  }

  if(!callbackevent) {
    var_7fdf583a68fb5a78 = [];

    foreach(eventtypes in level.var_b9879b8ca3f4afac) {
      foreach(eventtype in eventtypes) {
        var_7fdf583a68fb5a78 = arraycombineunique(var_7fdf583a68fb5a78, [eventtype]);
      }
    }

    return var_7fdf583a68fb5a78;
  }

  return level.var_b9879b8ca3f4afac[callbackevent] ?? [];
}

function private function_116a11bd01778bec(itembundle) {
  if(!itembundle || !level.var_4901567bf5b2a56c) {
    return;
  }

  bundlename = common_item::function_e044c3e813daec3a(itembundle);

  if(!bundlename || !level.var_4901567bf5b2a56c[bundlename]) {
    return;
  }

  return level.var_4901567bf5b2a56c[bundlename].var_9a868ae1400e3424;
}

function private function_fd455cee9746325(var_9a868ae1400e3424) {
  if(!level.var_4901567bf5b2a56c || !var_9a868ae1400e3424) {
    return;
  }

  return level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_54ebd87920538705;
}

function private function_6b1a30e162172513(itembundlename) {
  itembundle = getscriptbundlefieldvalues(itembundlename, [#"ref", #"scriptable", #"lootitemtype", #"hash_f9ca6f3694e970a0", #"hash_e70f2bf9f78cdae9", #"hash_6a874022cbaa963f", #"hash_be973748e231069a", #"hash_55d961ad8c478bcb", #"hash_5a7a3a821da1e057"]);
  itembundle.itembundlename = itembundlename;
  return itembundle;
}

function private function_25dfeb2a608a9131(params) {
  itembundlename = params.itembundlename;
  itembundle = function_6b1a30e162172513(itembundlename);

  if(!itembundle.var_83be7c04f3ecef21) {
    return;
  }

  var_9a868ae1400e3424 = "NONE";
  var_54ebd87920538705 = undefined;

  if(itembundle.var_6b2f3ddaab966fec) {
    typedata = getscriptbundlefieldvalues(itembundle.var_6b2f3ddaab966fec, [#"hash_9bb775a76bbdd82f", #"hash_23318d77cc46cf2"]);
    var_9a868ae1400e3424 = typedata.var_9a868ae1400e3424;
    var_54ebd87920538705 = typedata.var_54ebd87920538705;

    if(!isDefined(level.var_4901567bf5b2a56c)) {
      level.var_4901567bf5b2a56c = [];
    }

    level.var_4901567bf5b2a56c[itembundlename] = typedata;
  }

  if(!isDefined(level.var_aa5d856ff74f6b34)) {
    level.var_aa5d856ff74f6b34 = [];
  }

  if(!isDefined(level.var_aa5d856ff74f6b34[var_9a868ae1400e3424])) {
    level.var_aa5d856ff74f6b34[var_9a868ae1400e3424] = {};
  }

  if(!isDefined(level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items)) {
    level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items = [];
  }

  level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_54ebd87920538705 = var_54ebd87920538705;
  level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items[level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items.size] = itembundle;
  level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items = arraysort(level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items, undefined, &function_ac7e1c2c9bb76c0a);

  if(!isDefined(level.var_d0e159df5d64faa6)) {
    level.var_d0e159df5d64faa6 = [];
  }

  indexes = [];

  foreach(var_3b5be570256737c5 in itembundle.var_4740e7bf22614c6b) {
    if(var_3b5be570256737c5.var_b775a5f73ecf849a) {
      index = quickprompt::function_34974cec7d4d14eb(var_3b5be570256737c5.var_b775a5f73ecf849a);

      if(isDefined(index)) {
        level.var_d0e159df5d64faa6[index] = 1;
        indexes[indexes.size] = index;
      }
    }
  }

  if(!isDefined(level.var_7c2e2e929eb2ea59)) {
    level.var_7c2e2e929eb2ea59 = [];
  }

  if(!isDefined(level.var_7c2e2e929eb2ea59[itembundle.var_dccdc786c72b8620 ?? "DEFAULT"])) {
    level.var_7c2e2e929eb2ea59[itembundle.var_dccdc786c72b8620 ?? "DEFAULT"] = {};
  }

  if(!isDefined(level.var_7c2e2e929eb2ea59[itembundle.var_dccdc786c72b8620 ?? "DEFAULT"].var_d0e159df5d64faa6)) {
    level.var_7c2e2e929eb2ea59[itembundle.var_dccdc786c72b8620 ?? "DEFAULT"].var_d0e159df5d64faa6 = [];
  }

  level.var_7c2e2e929eb2ea59[itembundle.var_dccdc786c72b8620 ?? "DEFAULT"].var_d0e159df5d64faa6 = arraycombine(level.var_7c2e2e929eb2ea59[itembundle.var_dccdc786c72b8620 ?? "DEFAULT"].var_d0e159df5d64faa6, indexes);

  if(itembundle.var_5e666a1cea606c50) {
    if(!level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_58ed3b67dc10f4ef && var_9a868ae1400e3424 == "NVG") {
      level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_58ed3b67dc10f4ef = 1;
      var_89e780838f15b3ed = getnoentvolumearray("prompt_volume_toggle_nvg", #script_noteworthy);

      if(var_89e780838f15b3ed && var_89e780838f15b3ed.size > 0) {
        foreach(var_fc3bb83740d2912c in var_89e780838f15b3ed) {
          trigger::makeenterexittrigger(var_fc3bb83740d2912c, &function_d5cf11fa80a00b39, &function_ddb2018fced67a6d, undefined, undefined, &function_4b8d3dca87a81d0);
        }
      }
    }
  }
}

function private function_4aae569737c390b1(a, b, player) {
  if(!isDefined(player) || !player.maxhealth) {
    return function_2387a9046f5e7d75(a, b);
  }

  var_9fe3fc0ab5beb674 = int(player.maxhealth - player.maxhealth * player playerhealth::function_b2900ab8be3b86ba(1));

  if(a.var_d3239fa3cd205b87 == b.var_d3239fa3cd205b87) {
    return function_2387a9046f5e7d75(a, b);
  }

  var_2364df11b1e35fc9 = a.var_d3239fa3cd205b87 >= var_9fe3fc0ab5beb674;
  var_d48571f8caa5f89e = b.var_d3239fa3cd205b87 >= var_9fe3fc0ab5beb674;

  if(var_2364df11b1e35fc9 && var_d48571f8caa5f89e) {
    return (a.var_d3239fa3cd205b87 <= b.var_d3239fa3cd205b87);
  } else if(var_2364df11b1e35fc9) {
    return 1;
  } else if(var_d48571f8caa5f89e) {
    return 0;
  }

  var_bceaf25544f59a33 = a.var_ad6f440daf82c2d9 >= var_9fe3fc0ab5beb674;
  var_ef5b455f9d93859c = b.var_ad6f440daf82c2d9 >= var_9fe3fc0ab5beb674;

  if(var_bceaf25544f59a33 && var_ef5b455f9d93859c) {
    return (a.var_ad6f440daf82c2d9 <= b.var_ad6f440daf82c2d9);
  } else if(var_bceaf25544f59a33) {
    return 1;
  } else if(var_ef5b455f9d93859c) {
    return 0;
  }

  return function_2387a9046f5e7d75(a, b);
}

function private function_ac7e1c2c9bb76c0a(a, b, player) {
  var_a1286729b8c545c9 = function_116a11bd01778bec(a);
  var_3016ef9c5f237140 = function_116a11bd01778bec(b);

  if(var_a1286729b8c545c9 == var_3016ef9c5f237140 && level.var_aa5d856ff74f6b34[var_a1286729b8c545c9].comparefunc) {
    return self[[level.var_aa5d856ff74f6b34[var_a1286729b8c545c9].comparefunc]](a, b, player);
  }

  return function_2387a9046f5e7d75(a, b);
}

function private function_2387a9046f5e7d75(a, b) {
  return (a.var_60d0fa0219644fa3 ?? a.var_59e18820492963f4 ?? 0) > (b.var_60d0fa0219644fa3 ?? b.var_59e18820492963f4 ?? 0);
}

function private function_7d2f37727ac73b1c(var_9a868ae1400e3424, params) {
  if(!level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_e93626ade8200569 || !self[[level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].var_e93626ade8200569]](params)) {
    return false;
  }

  return true;
}

function private function_e9afe2df9621fb54(item, var_9a868ae1400e3424, var_4eec328dbc49d2c1, params) {
  if(!item.itembundlename) {
    return false;
  }

  if(!self.var_2b02866e9cb008f0 || !self.var_2b02866e9cb008f0[item.itembundlename] || !self.var_2b02866e9cb008f0[item.itembundlename].itembundle) {
    return false;
  }

  if(var_4eec328dbc49d2c1 && var_4eec328dbc49d2c1 != (self.var_2b02866e9cb008f0[item.itembundlename].itembundle.var_dccdc786c72b8620 ?? "DEFAULT")) {
    return false;
  }

  if(!function_7d2f37727ac73b1c(var_9a868ae1400e3424, params)) {
    return false;
  }

  return true;
}

function private function_e03def80dff4f041(var_9a868ae1400e3424, params) {
  omnvar = function_fd455cee9746325(var_9a868ae1400e3424);

  if(!omnvar) {
    return;
  }

  self setclientomnvar(omnvar, function_7d2f37727ac73b1c(var_9a868ae1400e3424));
}

function private function_3e75b34009daf933(var_4bffb08fbb61e10e, itembundle, var_a41ea75eea855b01, var_4eec328dbc49d2c1, params) {
  if(!level.var_aa5d856ff74f6b34) {
    return 0;
  }

  var_f2993d10ed5965b8 = [];
  var_e417c45fdf3d1b55 = undefined;

  if(!itembundle) {
    var_e417c45fdf3d1b55 = function_c03321eb45610b7b(var_4bffb08fbb61e10e);

    foreach(var_9a868ae1400e3424 in var_e417c45fdf3d1b55) {
      if(!level.var_aa5d856ff74f6b34[var_9a868ae1400e3424]) {
        continue;
      }

      foreach(item in level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items) {
        if(var_f2993d10ed5965b8[item.itembundlename]) {
          continue;
        }

        if(function_e9afe2df9621fb54(item, var_9a868ae1400e3424, var_4eec328dbc49d2c1, params)) {
          bundle = self.var_2b02866e9cb008f0[item.itembundlename].itembundle;

          if(var_a41ea75eea855b01 || function_eb8f6983c4b12b27(bundle)) {
            bundle = structcopy(self.var_2b02866e9cb008f0[item.itembundlename].itembundle);
            bundle.var_60d0fa0219644fa3 = (bundle.var_59e18820492963f4 ?? 0) + (bundle.var_dbb73e7b96937aaa ?? 1000);
          }

          var_f2993d10ed5965b8[item.itembundlename] = bundle;
        }
      }
    }
  } else {
    itembundlename = common_item::function_e044c3e813daec3a(itembundle);
    item = {
      #itembundlename: itembundlename
    };
    var_9a868ae1400e3424 = function_116a11bd01778bec(itembundle) ?? "NONE";
    var_e417c45fdf3d1b55 = [var_9a868ae1400e3424];

    if(function_e9afe2df9621fb54(item, var_9a868ae1400e3424, var_4eec328dbc49d2c1, params)) {
      bundle = itembundle;

      if(var_a41ea75eea855b01 || function_eb8f6983c4b12b27(bundle)) {
        bundle = structcopy(self.var_2b02866e9cb008f0[item.itembundlename].itembundle);
        bundle.var_60d0fa0219644fa3 = (bundle.var_59e18820492963f4 ?? 0) + (bundle.var_dbb73e7b96937aaa ?? 1000);
      }

      var_f2993d10ed5965b8[item.itembundlename] = bundle;
    }
  }

  foreach(type in var_e417c45fdf3d1b55) {
    function_e03def80dff4f041(type, params);
  }

  if(!isDefined(self.var_c414206804b86889)) {
    self.var_c414206804b86889 = [];
  }

  foreach(slot in self.var_c414206804b86889) {
    if(!slot.itembundle) {
      continue;
    }

    itembundlename = common_item::function_e044c3e813daec3a(slot.itembundle);

    if(!itembundlename || var_f2993d10ed5965b8[itembundlename]) {
      continue;
    }

    item = {
      #itembundlename: itembundlename
    };
    var_9a868ae1400e3424 = function_116a11bd01778bec(slot.itembundle) ?? "NONE";

    if(function_e9afe2df9621fb54(item, var_9a868ae1400e3424, var_4eec328dbc49d2c1, params)) {
      var_f2993d10ed5965b8[itembundlename] = slot.itembundle;
    }
  }

  if(var_f2993d10ed5965b8.size > 1) {
    var_f2993d10ed5965b8 = arraysort(var_f2993d10ed5965b8, self, &function_ac7e1c2c9bb76c0a);
  }

  var_56bd3b58a13b7db2 = [];

  foreach(itembundle in var_f2993d10ed5965b8) {
    slot = itembundle.var_dccdc786c72b8620 ?? "DEFAULT";

    if(var_56bd3b58a13b7db2[slot]) {
      continue;
    }

    result = function_2fb4714a901b0985(itembundle, var_a41ea75eea855b01, var_4bffb08fbb61e10e, slot, var_4eec328dbc49d2c1);

    if(result) {
      var_56bd3b58a13b7db2[slot] = 1;
    }
  }

  var_604e9e33787cd756 = level.var_7c2e2e929eb2ea59;

  if(var_4eec328dbc49d2c1) {
    var_604e9e33787cd756 = [];
    var_604e9e33787cd756[var_4eec328dbc49d2c1] = 1;
  }

  foreach(slot, _ in var_604e9e33787cd756) {
    if(!var_56bd3b58a13b7db2[slot]) {
      self.var_c414206804b86889[slot] = undefined;
      self notify("quick_use_slot_cleared_" + slot);
      function_6f7d6a4d5c193e0(slot);
    }
  }

  if(!self.var_c414206804b86889["DEFAULT"] && hasomnvar("ui_quick_use_item_id")) {
    self setclientomnvar("ui_quick_use_item_id", 0);
  }
}

function private function_6f7d6a4d5c193e0(var_61ab9c577ce15958) {
  if(quickprompt::function_106bde9d618791e9() && arraycontains(level.var_7c2e2e929eb2ea59[var_61ab9c577ce15958].var_d0e159df5d64faa6, self.quickprompt.type)) {
    quickprompt::function_998c6af627ede485();

    foreach(slot, _ in level.var_7c2e2e929eb2ea59) {
      if(slot != var_61ab9c577ce15958 && self.var_c414206804b86889 && self.var_c414206804b86889[slot]) {
        function_8378b842790a37d5(self.var_c414206804b86889[slot].itembundle, undefined, slot);
        break;
      }
    }
  }

  if(self.var_c1e5365cb212a166 == var_61ab9c577ce15958) {
    self notify(#"quick_use_prompt_cleared");
  }
}

function private function_dbffb269cf7b6dfe(itembundle) {
  typeref = common_item::function_16e8c106491eeaca(itembundle);

  if(!isDefined(typeref)) {
    return;
  }

  callbacks = common_item::function_9f00d6361edd38ce(typeref);
  return callbacks.funcs[#"hash_2d3b76ff260f2d68"];
}

function private function_b1bdbe633a5c6807(slot) {
  if(!flags::gameflag("prematch_done")) {
    return;
  }

  if(!self.var_c414206804b86889 || !slot || !self.var_c414206804b86889[slot]) {
    return;
  }

  itembundle = self.var_c414206804b86889[slot].itembundle;
  usecallback = function_dbffb269cf7b6dfe(itembundle);

  if(!isDefined(usecallback)) {
    return;
  }

  groupindex = 1;
  index = common_inventory_groups::function_e7c426ab761c55e4(groupindex, itembundle);

  if(!isDefined(index)) {
    groupindex = 2;
    index = common_inventory_groups::function_e7c426ab761c55e4(groupindex, itembundle);
  }

  funcs = common_inventory_groups::function_987405ff5ee23e99(groupindex);

  if(!(isDefined(funcs.fromfunc) && isDefined(funcs.var_65a6f7922d118cdd))) {
    return;
  }

  lootid = common_item::function_779887309ec71dfe(itembundle);
  self[[usecallback]](index, itembundle, lootid, 1, groupindex);
  function_6f7d6a4d5c193e0(slot);
}

function private function_eca7c9bc715eb04() {
  if(!self.var_c414206804b86889) {
    return -1;
  }

  maxval = -1;

  foreach(slot in self.var_c414206804b86889) {
    maxval = int(max(maxval, slot.priority));
  }

  return maxval;
}

function private function_2fb4714a901b0985(itembundle, var_a41ea75eea855b01, var_4bffb08fbb61e10e, slot, var_4eec328dbc49d2c1) {
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!player::isaliveandnotinlaststand(self)) {
    return false;
  }

  if(killstreak::function_2512509a946854ce()) {
    return false;
  }

  if(!itembundle.var_83be7c04f3ecef21) {
    return false;
  }

  lootid = common_item::function_779887309ec71dfe(itembundle);

  if(!isDefined(lootid)) {
    return false;
  }

  if(!isDefined(var_4eec328dbc49d2c1)) {
    var_4eec328dbc49d2c1 = "DEFAULT";
  }

  if(!isDefined(self.var_c414206804b86889)) {
    self.var_c414206804b86889 = [];
  }

  if(!isDefined(slot)) {
    slot = itembundle.var_dccdc786c72b8620 ?? "DEFAULT";
  }

  var_c076442497fb50b5 = self.var_c414206804b86889[slot] && common_item::function_779887309ec71dfe(self.var_c414206804b86889[slot].itembundle) == lootid;
  newpriority = itembundle.var_60d0fa0219644fa3 ?? itembundle.var_59e18820492963f4 ?? 0;

  if(var_c076442497fb50b5 && (!var_a41ea75eea855b01 || var_a41ea75eea855b01 && self.var_c414206804b86889[slot].priority == newpriority) && (!self.var_8d4c73ff2c42ed85 || slot == self.var_8d4c73ff2c42ed85)) {
    return true;
  }

  if(var_a41ea75eea855b01 && slot == var_4eec328dbc49d2c1) {
    thread function_e8f5e20e1c4287d2(slot, lootid);
  }

  if(!var_c076442497fb50b5 && self.var_c414206804b86889[slot] && isDefined(self.var_c414206804b86889[slot].priority) && newpriority < self.var_c414206804b86889[slot].priority) {
    return false;
  }

  self.var_c414206804b86889[slot] = {
    #priority: newpriority, #itembundle: itembundle
  };
  itembundle.var_60d0fa0219644fa3 = undefined;
  function_cd2e8c7a76f77ed5(itembundle);

  if(hasomnvar("ui_quick_use_item_id") && slot == "DEFAULT") {
    self setclientomnvar("ui_quick_use_item_id", lootid);
  }

  maxpriority = function_eca7c9bc715eb04();

  if(newpriority < maxpriority) {
    return true;
  }

  function_8378b842790a37d5(itembundle, var_4bffb08fbb61e10e, slot, istrue(var_a41ea75eea855b01));
  return true;
}

function private function_8378b842790a37d5(itembundle, var_4bffb08fbb61e10e, slot, var_c58c1d2eda711a18) {
  var_b775a5f73ecf849a = undefined;
  var_a2bc1af3e9e12b85 = undefined;
  var_15fef5b568b8c972 = undefined;
  var_c77491c358487f7f = undefined;
  callbackevent = #"general";

  if(itembundle.var_4740e7bf22614c6b) {
    foreach(var_3b5be570256737c5 in itembundle.var_4740e7bf22614c6b) {
      if(var_3b5be570256737c5.callbackevent == var_4bffb08fbb61e10e || !var_3b5be570256737c5.callbackevent || var_3b5be570256737c5.callbackevent == #"general") {
        var_b775a5f73ecf849a = var_3b5be570256737c5.var_b775a5f73ecf849a;
        var_a2bc1af3e9e12b85 = var_3b5be570256737c5.var_a2bc1af3e9e12b85;
        var_15fef5b568b8c972 = var_3b5be570256737c5.var_15fef5b568b8c972;
        var_c77491c358487f7f = var_3b5be570256737c5.var_c77491c358487f7f;
        callbackevent = var_3b5be570256737c5.callbackevent ?? #"general";

        if(var_3b5be570256737c5.callbackevent == var_4bffb08fbb61e10e || !var_4bffb08fbb61e10e) {
          break;
        }
      }
    }
  }

  bundlename = common_item::function_e044c3e813daec3a(itembundle);

  if(!isDefined(self.var_2b02866e9cb008f0[bundlename].cooldowns)) {
    self.var_2b02866e9cb008f0[bundlename].cooldowns = [];
  }

  if(self.var_2b02866e9cb008f0[bundlename].cooldowns[callbackevent] && self.var_2b02866e9cb008f0[bundlename].cooldowns[callbackevent] > gettime()) {
    return;
  }

  timeout = var_15fef5b568b8c972 ? 429497 : undefined;
  lootid = common_item::function_779887309ec71dfe(itembundle);
  thread quickprompt::function_661f2ac4b89488a1(var_b775a5f73ecf849a, timeout, undefined, undefined, lootid, var_c58c1d2eda711a18);
  cooldowntime = getcooldowntime(itembundle, var_a2bc1af3e9e12b85);

  if(cooldowntime) {
    self.var_2b02866e9cb008f0[bundlename].cooldowns[callbackevent] = gettime() + cooldowntime;
  }

  self.var_8d4c73ff2c42ed85 = slot;
  settings = quickprompt::function_cf3f7f2b697e78fe(var_b775a5f73ecf849a);

  if(settings.var_edf094f6f941163a && level.var_3ba1cb65c3aa671b && level.var_3ba1cb65c3aa671b[settings.var_edf094f6f941163a]) {
    event = level.var_3ba1cb65c3aa671b[settings.var_edf094f6f941163a];
    thread function_59f96c8fac0e9893(event.duration ?? 5);
    thread function_2e9c243839c72144();
  }

  if(!var_15fef5b568b8c972) {
    thread function_f6871bbb52f8935a(var_b775a5f73ecf849a, var_c77491c358487f7f, lootid, slot);
  }
}

function private function_59f96c8fac0e9893(duration) {
  self notify(#"hash_9ca24ad76eed2db");
  self endon(#"hash_9ca24ad76eed2db");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_db8a72d90f1b67cf");
  self.var_65f1ce7a007e6103 = 1;
  wait duration;
  self.var_65f1ce7a007e6103 = undefined;
}

function private function_2e9c243839c72144() {
  self notify(#"hash_3d82f4af1f4f0b63");
  self endon(#"hash_3d82f4af1f4f0b63");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::waittill_any("death", "last_stand_enter");

  if(!self.var_65f1ce7a007e6103) {
    return;
  }

  self function_971e406eb1e08f74();
  self stopsoundchannel("voice_radio_2d");
  self.var_65f1ce7a007e6103 = undefined;
}

function private function_eb8f6983c4b12b27(itembundle) {
  lootid = common_item::function_779887309ec71dfe(itembundle);

  if(!lootid) {
    return false;
  }

  return self.var_3c3205fac834620b && self.var_3c3205fac834620b[lootid];
}

function private function_e8f5e20e1c4287d2(slot, lootid) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  endonstring = "watch_inflate_priority_" + lootid;
  self notify(endonstring);
  self endon(endonstring);

  if(!isDefined(self.var_3c3205fac834620b)) {
    self.var_3c3205fac834620b = [];
  }

  self.var_3c3205fac834620b[lootid] = 1;
  function_26abf1e3ed6f3a63(slot, lootid);
  self.var_3c3205fac834620b[lootid] = undefined;
}

function private function_26abf1e3ed6f3a63(slot, lootid) {
  self notify(#"hash_f881e9f370cf430a");
  self endon(#"hash_f881e9f370cf430a");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon("quick_use_slot_cleared_" + slot);
  wait function_d097af86e065fb0e();
  self.var_c414206804b86889[slot] = undefined;
  self.var_3c3205fac834620b[lootid] = undefined;
  thread function_3e75b34009daf933();
}

function private function_f6871bbb52f8935a(var_b775a5f73ecf849a, var_c77491c358487f7f, lootid, slot) {
  self notify(#"hash_e794fef0e0807276");
  self endon(#"hash_e794fef0e0807276");

  if(!var_b775a5f73ecf849a || !var_c77491c358487f7f || !lootid) {
    return;
  }

  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"quick_use_prompt_cleared");
  thread function_fd82d4b199f07792(slot);

  while(true) {
    wait var_c77491c358487f7f;
    thread quickprompt::function_661f2ac4b89488a1(var_b775a5f73ecf849a, undefined, undefined, undefined, lootid, 1);
  }
}

function private function_fd82d4b199f07792(slot) {
  self notify(#"hash_92a9f48e51bdd660");
  self endon(#"hash_92a9f48e51bdd660");
  self.var_c1e5365cb212a166 = slot;
  utility::waittill_any("quick_use_prompt_cleared", "last_stand_enter", "death_or_disconnect");
  self.var_c1e5365cb212a166 = undefined;
}

function function_33ce1272468894c7(var_9a868ae1400e3424) {
  if(!self.var_2b02866e9cb008f0) {
    return 0;
  }

  foreach(bundlename in getarraykeys(self.var_2b02866e9cb008f0)) {
    usetype = getscriptbundlefieldvalue(bundlename, #"hash_9bb775a76bbdd82f");

    if(usetype == var_9a868ae1400e3424) {
      return 1;
    }
  }
}

function function_f4cd8a1ae549f98c(slot) {
  if(!slot || !self.var_c414206804b86889 || !self.var_c414206804b86889[slot]) {
    return;
  }

  return self.var_c414206804b86889[slot].itembundle;
}

function function_28b589a4d7479415(itembundle) {
  var_9a868ae1400e3424 = function_116a11bd01778bec(itembundle);

  if(var_9a868ae1400e3424 == "MEDKIT") {
    return true;
  }

  if(self.var_144ad4a5bcb22c3 && (var_9a868ae1400e3424 == "BANDAGE" || var_9a868ae1400e3424 == "PAIN_KILLERS")) {
    return true;
  }

  return false;
}

function private getcooldowntime(itembundle, cooldowntime) {
  if(isDefined(level.var_d6720a92e1898efb.cooldown)) {
    return (level.var_d6720a92e1898efb.cooldown * 1000);
  }

  if(isDefined(cooldowntime)) {
    return cooldowntime;
  }

  if(isDefined(itembundle.var_a2bc1af3e9e12b85)) {
    return itembundle.var_a2bc1af3e9e12b85;
  }

  return (level.gametypebundle.var_a2bc1af3e9e12b85 ?? 60) * 1000;
}

function private function_d097af86e065fb0e() {
  if(isDefined(level.var_d6720a92e1898efb.var_60d0fa0219644fa3)) {
    return (level.var_d6720a92e1898efb.var_60d0fa0219644fa3 * 1000);
  }

  return quickprompt::function_811c31b8825a9d2b() / 1000 + 5;
}

function private function_f265964fc950467b(params) {
  if(!level.allowarmor) {
    return false;
  }

  if(!self.maxarmorhealth) {
    return false;
  }

  return armor::function_33fbba4f082f4aec() > 0;
}

function private function_5f17b1802122dfb1(params) {
  return true;
}

function private function_c61f910ae90f7bc() {
  sprintfrac = self getsprintmeterfraction();
  return sprintfrac <= 0.1;
}

function private function_aaa19462edbc8628(params) {
  return health_chunks::function_57d7450ef7a9c202(1);
}

function private function_dfbedfe2535b1c18(params) {
  return health_chunks::function_57d7450ef7a9c202();
}

function private function_aebf36cfa34093c4(params) {
  return true;
}

function private function_8b109303109c6fe6(pressed) {
  if(!pressed) {
    self notify(#"button_released");

    if(self usinggamepad() && player::isaliveandnotinlaststand(self) && self.var_f8a9874de10eadb8 > gettime()) {
      killstreaks::listenkillstreakaction("streak_select", 1);
    }

    return;
  }

  if(player::isaliveandnotinlaststand(self)) {
    thread function_4dd3613a68836528(gettime());
    thread function_31f3241936901525();
  }
}

function private function_31f3241936901525() {
  self notify(#"hash_a954f18996022eb9");
  self endon(#"hash_a954f18996022eb9");
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::waittill_any("death", "last_stand_enter", "button_released");
  self setclientomnvar("ui_quick_use_progress", 0);
}

function private function_5f7461ec4c7ca88a() {
  return getdvarint(@ "hash_923b34c4661bf18d") ?? 500;
}

function private function_4dd3613a68836528(starttime) {
  self notify(#"hash_19502d9e796d4cce");
  self endon(#"hash_19502d9e796d4cce");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"last_stand_enter");
  self endon(#"button_released");
  endtime = starttime + function_5f7461ec4c7ca88a();
  self.var_f8a9874de10eadb8 = endtime;
  currenttime = starttime;

  while(endtime >= currenttime) {
    currenttime = gettime();
    self setclientomnvar("ui_quick_use_progress", min((currenttime - starttime) / (endtime - starttime), 1));
    waitframe();
  }

  function_b1bdbe633a5c6807("DEFAULT");
  self notify(#"button_released");
}

function private function_b6ddadb0fa18e508() {
  self notify(#"hash_6f11fb416f9d7064");
  self endon(#"hash_6f11fb416f9d7064");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"quick_use_pressed_kbm");

    if(player::isaliveandnotinlaststand(self)) {
      function_b1bdbe633a5c6807("DEFAULT");
    }
  }
}

function private function_82d2b26c2e211dfc() {
  self notify(#"hash_b1151d72d7dbecda");
  self endon(#"hash_b1151d72d7dbecda");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"quick_use_pressed");
    function_8b109303109c6fe6(1);
  }
}

function private function_65467fe2f141d1e1() {
  self notify(#"hash_c9c929b27e61c88b");
  self endon(#"hash_c9c929b27e61c88b");
  level endon(#"game_ended");

  while(true) {
    self waittill(#"quick_use_release");
    function_8b109303109c6fe6(0);
  }
}

function private function_3e810d87c5c085b8() {
  self notify(#"hash_f5e2ce32b6f31397");
  self endon(#"hash_f5e2ce32b6f31397");
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  waitframe();

  if(utility::issharedfuncdefined(#"player", #"hash_f8183f8fa80095b9")) {
    while(!self[[utility::getsharedfunc(#"player", #"hash_f8183f8fa80095b9")]](self)) {
      waitframe();
    }
  }

  function_3e75b34009daf933();

  if(function_33ce1272468894c7("BANDAGE") || function_33ce1272468894c7("PAIN_KILLERS") || function_33ce1272468894c7("MEDKIT")) {
    function_3e75b34009daf933(#"hash_564154fd82037502", undefined, 1);
  }
}

function private function_4161a5998db5cfe() {
  self notify(#"hash_217c9479975fd44f");
  self endon(#"hash_217c9479975fd44f");
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_e07cf6befb507cd3");

  while(true) {
    self waittill(#"spotted_by_enemy_radar");

    if(utility::issharedfuncdefined(#"player", #"hash_f8183f8fa80095b9") && self[[utility::getsharedfunc(#"player", #"hash_f8183f8fa80095b9")]](self)) {
      function_3e75b34009daf933(#"hash_c656c190f3aa3ff", undefined, 1);
    }

    waitframe();
  }
}

function private function_70abb62c015faa43(params) {
  if(params.var_6e707b07634b5bf4 && self isnightvisionon()) {
    return true;
  }

  return !self isnightvisionon() && self.var_70abb62c015faa43;
}

function private function_4b8d3dca87a81d0(var_11bf9622e9646279, trigger, payload) {
  return !isPlayer(var_11bf9622e9646279);
}

function private function_d5cf11fa80a00b39(player, trigger, params) {
  if(player.var_70abb62c015faa43) {
    return;
  }

  if(player isnightvisionon()) {
    var_df7262d31af3644a = common_item::function_c6f3ef3dcb4c55c0("nvg", #"hash_3b20384273982dc8");

    if(!var_df7262d31af3644a) {
      return;
    }

    var_11b199560241ade0 = player[[var_df7262d31af3644a]]();

    if(!var_11b199560241ade0.name) {
      return;
    }

    itembundle = function_6b1a30e162172513(var_11b199560241ade0.name);
    function_e4e5ec01e5ea6aff(itembundle, undefined, 1);
    return;
  }

  player.var_70abb62c015faa43 = 1;

  if(!level.var_aa5d856ff74f6b34["NVG"] || !level.var_aa5d856ff74f6b34["NVG"].items) {
    return;
  }

  player function_3e75b34009daf933(#"hash_8202d29dd9e45bc9", undefined, 1);
}

function private function_ddb2018fced67a6d(player, trigger, params) {
  player.var_70abb62c015faa43 = undefined;
  var_df7262d31af3644a = common_item::function_c6f3ef3dcb4c55c0("nvg", #"hash_3b20384273982dc8");

  if(!var_df7262d31af3644a) {
    return;
  }

  var_11b199560241ade0 = player[[var_df7262d31af3644a]]();

  if(!var_11b199560241ade0.name) {
    return;
  }

  itembundle = function_6b1a30e162172513(var_11b199560241ade0.name);

  if(!player isnightvisionon()) {
    function_e4e5ec01e5ea6aff(itembundle, undefined, 1, undefined, undefined, {
      #var_6e707b07634b5bf4: 1
    });
    return;
  }

  function_e4e5ec01e5ea6aff(itembundle, undefined, 1, #"hash_7f2ab1c469498f65", 1, {
    #var_6e707b07634b5bf4: 1
  });
}

function private function_6c482d9a4e881569(slot) {
  return self.var_c414206804b86889[slot ?? "DEFAULT"];
}

function private function_e4e5ec01e5ea6aff(itembundle, var_fa56e4594fae5eff, var_3c32e1b7f7b47822, var_e482a6f633a02db9, var_a41ea75eea855b01, params) {
  if(!self.var_2b02866e9cb008f0 || !itembundle) {
    return;
  }

  bundlename = itembundle.itembundlename ?? common_item::function_e044c3e813daec3a(itembundle);

  if(!bundlename || !self.var_2b02866e9cb008f0[bundlename]) {
    return;
  }

  lootid = common_item::function_779887309ec71dfe(itembundle);
  slot = itembundle.var_dccdc786c72b8620 ?? "DEFAULT";

  if(self.var_c414206804b86889[slot] && common_item::function_779887309ec71dfe(self.var_c414206804b86889[slot].itembundle) == lootid && (!var_fa56e4594fae5eff || !var_3c32e1b7f7b47822)) {
    self.var_c414206804b86889[slot] = undefined;
  }

  if(!var_3c32e1b7f7b47822) {
    self.var_2b02866e9cb008f0[bundlename].itembundle = undefined;

    if(self.var_2b02866e9cb008f0[bundlename].cooldowns) {
      currenttime = gettime();
      var_426c5129012ec1db = 1;

      foreach(cooldown in self.var_2b02866e9cb008f0[bundlename].cooldowns ?? []) {
        if(cooldown > currenttime) {
          var_426c5129012ec1db = 0;
          break;
        }
      }

      if(var_426c5129012ec1db) {
        self.var_2b02866e9cb008f0[bundlename].cooldowns = undefined;
      }
    }
  }

  function_3e75b34009daf933(var_e482a6f633a02db9, undefined, var_a41ea75eea855b01, undefined, params);
}

function private function_cd2e8c7a76f77ed5(itembundle) {
  if(!isDefined(self.var_2b02866e9cb008f0)) {
    self.var_2b02866e9cb008f0 = [];
  }

  bundlename = common_item::function_e044c3e813daec3a(itembundle);

  if(!isDefined(self.var_2b02866e9cb008f0[bundlename])) {
    self.var_2b02866e9cb008f0[bundlename] = {};
  }

  self.var_2b02866e9cb008f0[bundlename].itembundle = itembundle;
}

function private function_c14cbd2b301dcaf1(params) {
  if(params.empty) {
    function_40eebacc9fdadcda(params);
    return;
  }

  if(params.item) {
    itembundle = common_item::function_6b8ff3d5f2688336(params.item);

    if(itembundle.var_83be7c04f3ecef21) {
      function_cd2e8c7a76f77ed5(itembundle);
      function_3e75b34009daf933(undefined, itembundle);
    }
  }
}

function private function_40eebacc9fdadcda(params) {
  if(!params.additionaldata.scriptable || params.additionaldata.var_ec66b34329c3a64e) {
    return;
  }

  itembundle = common_item::function_80af1e9daffacc7d(params.additionaldata.scriptable);

  if(!itembundle.var_83be7c04f3ecef21) {
    return;
  }

  bundlename = common_item::function_e044c3e813daec3a(itembundle);
  var_fa56e4594fae5eff = 1;
  var_e417c45fdf3d1b55 = function_c03321eb45610b7b();

  foreach(var_9a868ae1400e3424 in var_e417c45fdf3d1b55) {
    if(!level.var_aa5d856ff74f6b34[var_9a868ae1400e3424]) {
      continue;
    }

    foreach(item in level.var_aa5d856ff74f6b34[var_9a868ae1400e3424].items) {
      if(item.itembundlename == bundlename && !function_e9afe2df9621fb54(item, var_9a868ae1400e3424)) {
        var_fa56e4594fae5eff = 0;
        break;
      }
    }

    if(!var_fa56e4594fae5eff) {
      break;
    }
  }

  var_3c32e1b7f7b47822 = 0;
  scriptablename = isxhashasset(params.additionaldata.scriptable) ? params.additionaldata.scriptable : getxhashasset(params.additionaldata.scriptable);

  if(self.inventory.size > 0) {
    foreach(inventorygroup in self.inventory) {
      foreach(additionaldata in inventorygroup) {
        if(scriptablename === additionaldata.scriptable) {
          var_3c32e1b7f7b47822 = 1;
          break;
        }
      }

      if(var_3c32e1b7f7b47822) {
        break;
      }
    }
  }

  if(var_fa56e4594fae5eff && var_3c32e1b7f7b47822) {
    return;
  }

  function_e4e5ec01e5ea6aff(itembundle, var_fa56e4594fae5eff, var_3c32e1b7f7b47822);
}

function private onplayerconnect(params) {
  if(isbot(self)) {
    return;
  }

  thread function_4161a5998db5cfe();
  self notifyonplayercommand("quick_use_release", "-actionslot 4");
  self notifyonplayercommand("quick_use_pressed", "+actionslot 4");
  self notifyonplayercommand("quick_use_pressed_kbm", "killstreak2");
  thread function_82d2b26c2e211dfc();
  thread function_65467fe2f141d1e1();
  thread function_b6ddadb0fa18e508();
}

function private onplayerdamaged(params) {
  if(!isPlayer(params.victim) || isbot(params.victim)) {
    return;
  }

  if(params.objweapon.basename == "rex_radiation_dmz") {
    function_3e75b34009daf933(#"hash_49297ede69697865", undefined, 1);
    return;
  }

  function_3e75b34009daf933(#"player_damaged", undefined, 1);
}

function private function_5ee702f5eb5d65e8(params) {
  if(!params.itembundle) {
    return;
  }

  newparams = {
    #player: self, #additionaldata: {
      #scriptable: params.itembundle.scriptable
    }
  };
  function_40eebacc9fdadcda(newparams);
}

function private OnSpawned(params) {
  if(!params.revivespawn) {
    return;
  }

  function_3e75b34009daf933();
}

function private function_feb3b1429e105dec(params) {
  thread function_3e810d87c5c085b8();
}

function private function_d5654e1a4c6202c7(params) {
  function_3e75b34009daf933(#"hash_a382cb0476596a3c", undefined, 1);
}

function private function_88beb0b0354f83e(params) {
  if(!isPlayer(self)) {
    return;
  }

  function_3e75b34009daf933();
}

function private function_be5aa2b016d17cbd(params) {
  if(!isPlayer(self)) {
    return;
  }

  function_3e75b34009daf933(#"hash_aa7c0dbef3e86ee4", undefined, 1, "ARMOR");
}

function private function_67ea77a1c360b27(params) {
  if(!isPlayer(self)) {
    return;
  }

  if(self.armorhealth > 0 && function_f265964fc950467b(params)) {
    function_3e75b34009daf933(#"armor_damaged", undefined, 1, "ARMOR");
  }
}

function private function_ab3de13d2a78dd8c(params) {
  if(!isent(self) || !isPlayer(self)) {
    return;
  }

  if(params.var_5bd90e28b9212e61) {
    return;
  }

  if(utility::issharedfuncdefined(#"player", #"hash_f8183f8fa80095b9") && self[[utility::getsharedfunc(#"player", #"hash_f8183f8fa80095b9")]](self)) {
    var_4bffb08fbb61e10e = params.removing ? #"hash_564154fd82037502" : undefined;
    function_3e75b34009daf933(var_4bffb08fbb61e10e, undefined, isDefined(var_4bffb08fbb61e10e));
  }
}

function private function_964e631da185fc64(params) {
  if(hasomnvar("ui_quick_use_item_id")) {
    self setclientomnvar("ui_quick_use_item_id", 0);
  }

  if(quickprompt::function_106bde9d618791e9() && level.var_d0e159df5d64faa6[self.quickprompt.type]) {
    quickprompt::function_998c6af627ede485();
  }

  self notify(#"quick_use_prompt_cleared");

  foreach(slot, _ in level.var_7c2e2e929eb2ea59) {
    self.var_c414206804b86889[slot] = undefined;
    self notify("quick_use_slot_cleared_" + slot);
  }
}

function private function_d6720a92e1898efb(command, args) {
  if(!isDefined(level.var_d6720a92e1898efb)) {
    level.var_d6720a92e1898efb = {};
  }

  switch (command) {
    case #"hash_7b6614415d1b2e48":
      if(!isDefined(args[0])) {
        break;
      }

      iprintln("<dev string:x2d>" + int(args[0]));
      level.var_d6720a92e1898efb.cooldown = int(args[0]);
      break;
    case #"hash_d4dde12b38318c68":
      if(!isDefined(args[0])) {
        break;
      }

      iprintln("<dev string:x43>" + int(args[0]));
      level.var_d6720a92e1898efb.timeout = int(args[0]);
      break;
    default:
      break;
  }
}

# /