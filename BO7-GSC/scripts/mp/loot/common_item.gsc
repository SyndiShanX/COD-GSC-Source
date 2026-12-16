/*******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_item.gsc
*******************************************/

#using script_16ea1b94f0f381b3;
#using script_191ec2bcea8f4f11;
#using script_1ade2fa7cae9593d;
#using script_4df88f92d46bd747;
#using script_4f9ce8d249a99f4a;
#using script_50bca8faff139478;
#using script_52f6e21d675cefec;
#using script_5560f3066718e34c;
#using script_5ae27f052cdec39;
#using script_6276e85e5a96fa38;
#using script_65a9a12b46a1fac2;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\dev;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\scriptable_group;
#using scripts\common\system;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item_weapon;

#namespace common_item;

function private autoexec __init__system__() {
  system::register(#"common_item", undefined, &items_init, undefined);
}

function items_init() {
  var_7237854e3be197ca = level.commonitem;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  utility::registersharedfunc(#"game", #"iscommonitemenabled", &items_isenabled);

  if(!items_isenabled()) {
    return;
  }

  level.commonitem = spawnStruct();
  level.commonitem.itemcallbacks = [];
  level.commonitem.var_60b382bc384e5620 = [];
  level.commonitem.var_914563511f4d6f78 = getdvarint(@ "common_item_runtime_scriptable_limit", 500);
  level.commonitem.var_d9665d85ee830b4c = getdvarint(@ "hash_42873b98da3e3855", 0);
  level.commonitem.var_b19011d4f497fae7 = getdvarint(@ "hash_5c7949959c1b5c9a", 1) == 1;
  level.commonitem.var_50bc13577ee45475 = getdvarint(@ "hash_330e06df155c6425", 0);

  if(level.commonitem.var_d9665d85ee830b4c == 0) {
    scriptable_group::function_54e1543b9d498b1f("common_items", level.commonitem.var_914563511f4d6f78, 10);
  } else {
    level.commonitem.var_8be065896d711ba0 = getdvarint(@ "hash_657a2552e92fe4b5", 0);
    namespace_ced282d18572587a::function_3d8f0445c920e8f7(level.commonitem.var_914563511f4d6f78, 10);

    if(level.commonitem.var_d9665d85ee830b4c == 3 || level.commonitem.var_d9665d85ee830b4c == 4) {
      namespace_ced282d18572587a::function_5c34c712fcfd241e("common_items");
    } else {
      namespace_ced282d18572587a::function_5c34c712fcfd241e("common_items_nonweapons");
      namespace_ced282d18572587a::function_5c34c712fcfd241e("common_items_weapons");
    }
  }

  level utility::flag_init("common_items_init");
  loot::init();
  thread common_item_quest::function_f132181929ae2ac3();
  scriptable::scriptable_addusedcallback(&function_22b9c8f7c5be4264);
  scriptable::scriptable_addautousecallback(&function_22b9c8f7c5be4264);
  scriptable::function_956535bbfd32b7d6(&function_366a8b5ccb4106f1);
  scriptable::scriptable_addnotifycallback("dropped_state_end", &function_c3f293f2b1d70037);
  callback::add(#"on_ping", &function_8425760df24db4d9);
  utility::registersharedfunc(#"item", #"hash_5a146360fa1d97ab", &function_77600f92048df72d);
  utility::registersharedfunc(#"game", #"getscriptablefromlootid", &items_getscriptablefromlootid);
  utility::registersharedfunc(#"game", #"hash_ca4103c28ac67fef", &function_105527001e21028d);
  utility::registersharedfunc(#"item", #"hash_21d84c663ac62eac", &function_cf68ad18114498b2);
  utility::registersharedfunc(#"game", #"hash_6a1940cb87219089", &function_2b5e2ff57d5f392);
  utility::registersharedfunc(#"game", #"hash_ef39da053eac5f0f", &function_96119bed8ab4c5d9);
  utility::registersharedfunc(#"game", #"showstocklootfeed", &function_c63738c9201561aa);
  utility::registersharedfunc(#"game", #"getlootidfromref", &items_getlootidfromref);
  utility::registersharedfunc(#"game", #"hash_da85e1cf6234f5f2", &function_bc5ff2958b71a708);
  utility::registersharedfunc(#"game", #"initspawnoptions_spawnfromposition", &function_65c7b093a7001815);
  utility::registersharedfunc(#"game", #"initspawnoptions_spawnfromentity", &function_b5f9898fe07a29f9);
  utility::registersharedfunc(#"game", #"spawnpickupfromlist", &function_38cde6a6acb68ea6);
  utility::registersharedfunc(#"game", #"hash_a7fdfd9b3e54da61", &function_577fe3f000fcb275);
  utility::registersharedfunc(#"game", #"spawnitemfromscriptable", &items_spawnitemfromscriptable);
  utility::registersharedfunc(#"game", #"hash_dca65b23d72fe65f", &function_16e8c106491eeaca);
  utility::registersharedfunc(#"item", #"hash_7c5f2583a47f342f", &function_9deb822f286163b1);
  utility::registersharedfunc(#"game", #"hash_4aa5275ed9e408f4", &function_80af1e9daffacc7d);
  utility::registersharedfunc(#"game", #"hash_46d169cc2f231f1b", &function_869d7676e359a627);
  utility::registersharedfunc(#"item", #"hash_8c623dab98d6f709", &function_725abd79805e767e);
  utility::registersharedfunc(#"item", #"hash_d7e5d2a8b89b1a12", &function_c4c43ebb7aa636dc);
  utility::registersharedfunc(#"item", #"hash_5dd38e63b8ac14a4", &function_bbba261e6fdc7e52);
  utility::registersharedfunc(#"item", #"hash_b291851ae2542542", &cleanup_all_items);
  level utility::flag_set("common_items_init");
  level.var_97db93a6b414090d = getdvarint(@ "hash_d575cd4469710052", 0);
  level.var_b596da802bc4f04e = getdvarfloat(@ "hash_3d0c37a1b0da97b3", 0.8);
  level.var_b0ace4a89629a502 = getdvarint(@ "hash_d7fa24253bfb64d8", 0);
  level.var_fc8c25326b291055 = getdvarint(@ "hash_ddb9b0d1b5686e20", 0) ? "common_item_debug_positioning_drawing_reset" : undefined;
  level.var_635178f7bf48e21e = !getdvarint(@ "hash_ddb9b0d1b5686e20", 0) ? getdvarint(@ "hash_bda8934e112f68cd", 2000) : undefined;
  level.var_608f2b17211c7ff4 = getdvarfloat(@ "hash_57c854edfce976dd", 2);
  level.var_79d3cd44bf5dc96e = getdvarfloat(@ "hash_e2cadd2e657c0c27", 0.7);
  level.var_79d23cbd8d065edc = getdvarint(@ "hash_3ca29b429f678228", 1);
  level.var_b0878a4f306c03a8 = getdvarfloat(@ "hash_b91d6bc7e0694ac", 2000);
  level.var_6ddf3426036ea4fe = getdvarint(@ "hash_ff8abba18e62faa0", 22);
  level.var_f285d458084b8d58 = getdvarint(@ "hash_27fc198432e29f5a", 25);
  level.var_9fa769fe9c8b2a15 = getdvarint(@ "hash_e192756880a5f445", 15);
  level.var_cb1501e12a8d7d58 = getdvarint(@ "hash_4b287dc805e35339", 5);
  level.var_eca35f80c78570e0 = getdvarint(@ "hash_81dd144e3d37d482", 0);
  level.commonitem.var_4ad65b54acfaefa1 = getdvarint(@ "hash_c867bb7a1159d0a0", 0);
  level.commonitem.var_43ccd87d8acb8134 = getdvarint(@ "sv_serverobject_partitioning_enabled", 1);
  level.var_2f0a93f86990f4d4 = &function_82b75f5bfa85d5b;
  level.commonitem.var_cd902972aae40099 = common_inventory::inventory_isenabled() && getdvarint(@ "hash_37de17e0ca082cb1", istrue(level.gametypebundle.var_c208158df7ba1979));
  level.commonitem.var_a70b53f4c21b292f = throttle::throttle_initialize_gate("cleanup_all_items", 100, level.framedurationseconds);

  level thread function_b2ca5aa6d6bbce3e();
  level thread dev::devcommandwatcher(@ "debug_item", &debugitem);
  level.var_4e991a74374e63c6 = getdvarint(@ "hash_6791349ae7cc13ce", 0);
}

function items_isenabled() {
  if(isofflinetoolrun(31)) {
    return 0;
  }

  if(getdvarint(@ "common_item_disable", 0)) {
    return 0;
  }

  if(!isDefined(level.gametypebundle)) {
    assertmsg("<dev string:x24>");
    return 0;
  }

  if(!isDefined(level.var_6d09c00f42c02b67)) {
    level.var_6d09c00f42c02b67 = utility::function_edc4cc03e9e60b3e(@ "hash_172b6e8d7278f526", 0, level.gametypebundle.var_c4017808ddc790a2);
  }

  return level.var_6d09c00f42c02b67;
}

function function_4b30c091d3b04a25(itemtype) {
  if(!items_isenabled()) {
    return;
  }

  if(isDefined(level.commonitem.itemcallbacks[itemtype])) {
    assertmsg("<dev string:x76>" + itemtype);
    return;
  }

  level.commonitem.itemcallbacks[itemtype] = {};
}

function function_498ad287e390e8bc(itemtype) {
  return isDefined(level.commonitem.itemcallbacks[itemtype]);
}

function function_ed1cb2c7c4fe57cc(itemtype) {
  switch (itemtype) {
    case #"hash_2acb6b11468fd311":
    case #"hash_5ed0b523d5733ef9":
    case #"hash_dc0a55772fe305c5":
    case #"hash_fb54a7157b952658":
      return 0;
    default:
      return 1;
  }
}

function function_84174b793b5fe9a7(itemtype, var_e8f16b9dd5957931, overridefunc) {
  if(!isDefined(level.commonitem.itemcallbacks)) {
    level.commonitem.itemcallbacks = [];
  }

  if(!isDefined(level.commonitem.itemcallbacks[itemtype])) {
    level.commonitem.itemcallbacks[itemtype] = {};
  }

  if(!isDefined(level.commonitem.itemcallbacks[itemtype].funcs)) {
    level.commonitem.itemcallbacks[itemtype].funcs = [];
  }

  level.commonitem.itemcallbacks[itemtype].funcs[var_e8f16b9dd5957931] = overridefunc;
}

function function_c6f3ef3dcb4c55c0(itemtype, var_e8f16b9dd5957931) {
  return level.commonitem.itemcallbacks[itemtype].funcs[var_e8f16b9dd5957931];
}

function function_9f00d6361edd38ce(itemtype, ignoregroups = 1) {
  if(common_inventory_groups::function_406c484eeb9cca87() && !ignoregroups) {
    return common_inventory_groups::function_5adc07cba5c77aba(itemtype);
  }

  return level.commonitem.itemcallbacks[itemtype];
}

function function_c4c43ebb7aa636dc(itemtype, params = spawnStruct(), ignoregroups = 1) {
  callbacks = function_9f00d6361edd38ce(itemtype, ignoregroups);

  if(isDefined(callbacks.funcs[#"hash_3b20384273982dc8"])) {
    return self[[callbacks.funcs[#"hash_3b20384273982dc8"]]](params);
  }

  return {};
}

function function_bbba261e6fdc7e52(itemtype, params = spawnStruct(), ignoregroups = 1) {
  callbacks = function_9f00d6361edd38ce(itemtype, ignoregroups);

  if(isDefined(callbacks.funcs[#"hash_3a8f206ff8490fd2"])) {
    if(callback::exists_any(#"hash_6be17d27fe58c7b1")) {
      var_33e1f9622e337b17 = function_c4c43ebb7aa636dc(itemtype);

      if(var_33e1f9622e337b17.name) {
        callback::callback(#"hash_6be17d27fe58c7b1", {
          #itembundlename: var_33e1f9622e337b17.name, #player: self
        });
      }
    }

    return self[[callbacks.funcs[#"hash_3a8f206ff8490fd2"]]](params);
  }

  return {};
}

function private function_f14d3021ced85435(var_b5a85552b4efde7e, var_9a5f8402ee65b255, func) {
  assert(isDefined(level.commonitem), "<dev string:xb4>");
  assert(isDefined(var_b5a85552b4efde7e));
  assert(isDefined(var_9a5f8402ee65b255));

  if(!isDefined(var_b5a85552b4efde7e) || !isDefined(var_9a5f8402ee65b255)) {
    return;
  }

  var_18a8c35f530454a1 = function_fab2da776305e989(var_b5a85552b4efde7e, var_9a5f8402ee65b255, 1);

  foreach(callback in var_18a8c35f530454a1.callbacks) {
    if(callback == func) {
      assertmsg("<dev string:x113>" + var_18a8c35f530454a1.debugname);
    }
  }

  var_18a8c35f530454a1.callbacks[var_18a8c35f530454a1.callbacks.size] = func;
}

function private function_5a3b3bc996e8d5a5(var_b5a85552b4efde7e, var_9a5f8402ee65b255, ...) {
  var_18a8c35f530454a1 = function_fab2da776305e989(var_b5a85552b4efde7e, var_9a5f8402ee65b255, 0);
  callbacks = var_18a8c35f530454a1.callbacks;

  foreach(callback in callbacks) {
    thread[[callback]](flat_args(vararg, varargcount));
  }
}

function private function_fab2da776305e989(var_b5a85552b4efde7e, var_9a5f8402ee65b255, var_22784b40e382a8df) {
  if(!isDefined(var_b5a85552b4efde7e) || !isDefined(var_9a5f8402ee65b255)) {
    return;
  }

  if(!isDefined(level.commonitem.var_8b99c1c46cc3f0cc)) {
    level.commonitem.var_8b99c1c46cc3f0cc = [];
  }

  if(!isDefined(level.commonitem.var_8b99c1c46cc3f0cc[var_b5a85552b4efde7e])) {
    level.commonitem.var_8b99c1c46cc3f0cc[var_b5a85552b4efde7e] = [];
  }

  var_7237854e3be197ca = level.commonitem.var_8b99c1c46cc3f0cc[var_b5a85552b4efde7e][var_9a5f8402ee65b255];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(var_22784b40e382a8df) {
    var_18a8c35f530454a1 = {
      #callbacks: []
    };

    var_18a8c35f530454a1.debugname = getxhashsourcename(var_b5a85552b4efde7e) + "<dev string:x141>" + getxhashsourcename(var_9a5f8402ee65b255);

    level.commonitem.var_8b99c1c46cc3f0cc[var_b5a85552b4efde7e][var_9a5f8402ee65b255] = var_18a8c35f530454a1;
    return var_18a8c35f530454a1;
  }
}

function function_c7bbbfcefe78f798(ref, func) {
  assert(isstring(ref));
  function_f14d3021ced85435(#"hash_6fa1b7a8cddbe208", ref, func);
}

function function_5734400f32ca9803(subtype, func) {
  assert(isstring(subtype));
  function_f14d3021ced85435(#"hash_f7e6c86eafa2eab3", subtype, func);
}

function function_e08da1075e1758ef(type, func) {
  assert(isstring(type));
  function_f14d3021ced85435(#"hash_8a0270c421b2093f", type, func);
}

function function_13398f0f1186a3f8(scriptable, func) {
  function_f14d3021ced85435(#"hash_d2b6e74af5f0f2a8", getxhashasset(scriptable), func);
}

function function_9c9e4c71569f3ae8(func) {
  function_f14d3021ced85435(#"hash_9d2a33362cc3f972", #"*", func);
}

function function_134b9624f3886a06(var_9a5f8402ee65b255, func) {
  foreach(var_b5a85552b4efde7e, var_b31770ef3c9a95c8 in level.commonitem.var_8b99c1c46cc3f0cc) {
    var_18a8c35f530454a1 = var_b31770ef3c9a95c8[var_9a5f8402ee65b255];

    if(isDefined(var_18a8c35f530454a1)) {
      var_18a8c35f530454a1.callbacks = arrayremove(var_18a8c35f530454a1.callbacks, func);

      if(var_18a8c35f530454a1.callbacks.size == 0) {
        level.commonitem.var_8b99c1c46cc3f0cc[var_b5a85552b4efde7e][var_9a5f8402ee65b255] = undefined;
      }

      return;
    }
  }
}

function function_52b5ab4ab2188fe5(func) {
  function_134b9624f3886a06(#"*", func);
}

function function_96119bed8ab4c5d9(item, autouse = 0, var_94970c7bddc5ce4c, var_8ec9bd311c662237, var_8e2a9de76678811f) {
  itembundlename = function_33a2c00e46263d99(item);

  if(!isDefined(itembundlename)) {
    return 0;
  }

  if(function_57c30da0e62947f0(itembundlename)) {
    return 0;
  }

  itembundle = getscriptbundle(itembundlename);
  lootid = function_779887309ec71dfe(itembundle);
  itemtype = function_16e8c106491eeaca(itembundle);
  callbacks = function_9f00d6361edd38ce(itemtype);

  if(!isDefined(callbacks)) {
    assertmsg("<dev string:x143>" + itemtype + "<dev string:x17c>");
    return 0;
  }

  if(!function_d4c3b44cc8cb33d1(self, item, itembundle, itemtype, autouse)) {
    return 0;
  }

  canuse = function_5f81801cb8c86ac2(itembundlename, itembundle, item, autouse, itemtype);

  if(common_inventory::inventory_isenabled()) {
    if(canuse) {
      quantityequipped = function_2b5e2ff57d5f392(item, autouse, 1, itembundlename, itembundle, itemtype, var_8e2a9de76678811f);

      if(quantityequipped) {
        if(!var_8ec9bd311c662237) {
          function_eddf962212836a3e(itembundle, 1);
        }

        return quantityequipped;
      }
    } else if(autouse && !itembundle.var_b30083978786aac7) {
      return 0;
    }

    if(!function_5cf4e552f9e871f1(itembundle)) {
      if(!autouse && !var_8ec9bd311c662237) {
        function_eddf962212836a3e(itembundle, 0);
      }

      return 0;
    }

    var_4375d83555c8dd6f = common_inventory_groups::function_406c484eeb9cca87() ? common_inventory_groups::function_c27ac785b5373b73()[0] : undefined;
    var_6ecc64ede36ab68 = undefined;

    if(var_4375d83555c8dd6f && !var_6ecc64ede36ab68) {
      backpacksize = common_inventory::function_9cd65c8312048802();
      var_6ecc64ede36ab68 = common_inventory_groups::function_9cfb83fd532b7894(itembundle, var_4375d83555c8dd6f, backpacksize, lootid);
    }

    count = function_974a788b833e282b(item, itembundle);
    var_779f4b1579342dbe = common_inventory::inventory_canitemfitinbackpack(itembundle, count, undefined, item, lootid, itemtype, var_6ecc64ede36ab68);

    if(!autouse && !var_779f4b1579342dbe) {
      var_581a844b7da409d2 = common_inventory::function_87aa67ee2b065517(itembundlename, itembundle, item, var_8ec9bd311c662237, var_8e2a9de76678811f);

      if(var_581a844b7da409d2 > 0) {
        return var_581a844b7da409d2;
      }

      if(!var_94970c7bddc5ce4c) {
        common_inventory::function_b374bcc6d7c43b31(item, lootid, itembundlename, 1);
      } else if(!var_8ec9bd311c662237) {
        function_eddf962212836a3e(itembundle, 0);
      }

      return 0;
    }

    itemdata = function_a48ae6cbf7e8c2d5(item, lootid);
    remainder = common_inventory::function_1a85f583119d9740(itembundlename, itembundle, item, autouse, lootid, itemtype, var_6ecc64ede36ab68, var_779f4b1579342dbe, count);
    quantitystowed = item.count - remainder;
    function_6b392f3e5fc53c0d(item, itembundle, remainder);

    if(quantitystowed > 0) {
      if(!item.var_fbb504183990fc9f && (!itembundle.var_330a7ff3d586684e || itembundle.var_330a7ff3d586684e && quantitystowed == itemdata.count)) {
        function_2e0436a8625e3515(itembundle, quantitystowed, itemdata, 1, var_8ec9bd311c662237, var_8e2a9de76678811f, autouse);
      }

      return quantitystowed;
    }

    if(!autouse && !var_8ec9bd311c662237) {
      function_eddf962212836a3e(itembundle, 0);
    }
  } else if(canuse) {
    quantityequipped = function_2b5e2ff57d5f392(item, autouse, undefined, itembundlename);

    if(quantityequipped) {
      return quantityequipped;
    }
  }

  return 0;
}

function function_2b5e2ff57d5f392(item, autouse = 0, var_8ec9bd311c662237, newitembundlename = function_33a2c00e46263d99(item), newitembundle, itemtype, var_8e2a9de76678811f) {
  if(!isDefined(newitembundlename)) {
    return 0;
  }

  assert(newitembundlename == function_33a2c00e46263d99(item), "<dev string:x17e>" + newitembundlename + "<dev string:x1aa>" + function_33a2c00e46263d99(item) + "<dev string:x1d0>");

  if(function_57c30da0e62947f0(newitembundlename)) {
    return 0;
  }

  if(!isDefined(newitembundle)) {
    newitembundle = getscriptbundle(newitembundlename);
  }

  if(!isDefined(itemtype)) {
    itemtype = function_16e8c106491eeaca(newitembundle);
  }

  assert(itemtype == function_16e8c106491eeaca(newitembundle), "<dev string:x1ec>");
  callbacks = function_9f00d6361edd38ce(itemtype, 0);

  if(!isDefined(callbacks)) {
    assertmsg("<dev string:x143>" + itemtype + "<dev string:x17c>");
    return 0;
  }

  var_459ea739d7f959cc = 0;

  if(common_inventory_groups::function_406c484eeb9cca87() && item.fromgroup != 1) {
    [loadoutgroup, _] = common_inventory_groups::function_896ed3217a875f7d();
    slotindex = common_inventory_groups::function_76928b4f093ca1ad(2, newitembundle, 1, item);
    [row, column] = common_inventory_groups::function_12ee5af12df204b4(loadoutgroup, slotindex);
    buttondefinition = common_inventory_groups::function_62e8f7d021e6a61e(loadoutgroup, row, column);

    if(buttondefinition.var_ace7479a34165c59) {
      newlootid = function_779887309ec71dfe(newitembundle);
      var_459ea739d7f959cc = common_inventory::function_383caa18a4383073(newlootid);
    }
  }

  if(autouse) {
    var_c2243f35e77648b2 = 1;

    if(isDefined(callbacks.funcs[#"hash_7e229a719d57bfe1"])) {
      var_c2243f35e77648b2 = self[[callbacks.funcs[#"hash_7e229a719d57bfe1"]]](newitembundle, item, autouse, 0);
    }

    var_c2243f35e77648b2 = var_c2243f35e77648b2 && !var_459ea739d7f959cc;

    if(var_c2243f35e77648b2) {
      if(isDefined(callbacks.funcs[#"hash_81f5492dbb4688f"])) {
        var_c2243f35e77648b2 = self[[callbacks.funcs[#"hash_81f5492dbb4688f"]]]({
          #item: item, #itembundle: newitembundle
        }) ?? 0;
      } else {
        var_c2243f35e77648b2 = self function_a35b39392c23339f({
          #weaponobj: item.weaponobj, #itembundlename: newitembundlename
        });
      }
    }

    if(var_c2243f35e77648b2) {
      itemdata = function_a48ae6cbf7e8c2d5(item);
      quantityused = function_44134924205e3002(item, newitembundlename, newitembundle, autouse);
      var_540c7f7899866ae5 = function_44eacd480abb5b94(quantityused);

      if(var_540c7f7899866ae5 > 0) {
        if(!item.var_fbb504183990fc9f && (!newitembundle.var_330a7ff3d586684e || newitembundle.var_330a7ff3d586684e && var_540c7f7899866ae5 == itemdata.count)) {
          function_2e0436a8625e3515(newitembundle, var_540c7f7899866ae5, itemdata, 1, var_8ec9bd311c662237, var_8e2a9de76678811f, autouse);
        }

        return quantityused;
      }
    }
  } else {
    canuse = 1;

    if(isDefined(callbacks.funcs[#"hash_9e49dfaa7c147654"])) {
      canuse = self[[callbacks.funcs[#"hash_9e49dfaa7c147654"]]](newitembundle, item, autouse, 0) ?? 1;
    }

    canuse = canuse && !var_459ea739d7f959cc;

    if(canuse) {
      if(isDefined(callbacks.funcs[#"hash_81f5492dbb4688f"])) {
        canuse = self[[callbacks.funcs[#"hash_81f5492dbb4688f"]]]({
          #itembundlename: newitembundlename, #item: item, #itembundle: newitembundle
        }) ?? 1;
      } else {
        canuse = self function_a35b39392c23339f({
          #weaponobj: item.weaponobj, #itembundlename: newitembundlename
        });
      }
    }

    if(canuse) {
      var_10c287547af80258 = undefined;
      var_ab17ccc9ce12ba75 = 0;

      if(isDefined(callbacks.funcs[#"hash_3b20384273982dc8"])) {
        var_8fb8e1fb220cca48 = self[[callbacks.funcs[#"hash_3b20384273982dc8"]]]();

        if(isDefined(var_8fb8e1fb220cca48)) {
          var_10c287547af80258 = getscriptbundle(var_8fb8e1fb220cca48.name);
          var_ab17ccc9ce12ba75 = var_8fb8e1fb220cca48.count;
        }
      }

      if(isDefined(var_10c287547af80258) && var_ab17ccc9ce12ba75) {
        groupindex = undefined;
        slotindex = undefined;

        if(common_inventory_groups::function_406c484eeb9cca87()) {
          groupindex = 2;
          slotindex = common_inventory_groups::function_76928b4f093ca1ad(groupindex, var_10c287547af80258, 1, item);
        }

        if(function_2cc71c2e2239ce64(var_10c287547af80258, newitembundle, var_ab17ccc9ce12ba75, itemtype)) {
          currentitem = function_77600f92048df72d(var_8fb8e1fb220cca48.name, var_ab17ccc9ce12ba75, undefined, groupindex, slotindex);
          spawnoptions = function_b5f9898fe07a29f9(self);
          spawnoptions.additionaldata = currentitem.additionaldata;
          function_df311537e0426654(itemtype, var_10c287547af80258, spawnoptions, newitembundle.ref);
        } else {
          if(var_8fb8e1fb220cca48.name != newitembundlename && common_inventory_groups::function_406c484eeb9cca87() && isDefined(callbacks.funcs[#"hash_3a8f206ff8490fd2"])) {
            var_7afdbb999f9f1b6b = var_8fb8e1fb220cca48;
            var_8fb8e1fb220cca48 = self[[callbacks.funcs[#"hash_3a8f206ff8490fd2"]]]({
              #beingreplaced: 1, #count: var_ab17ccc9ce12ba75
            });

            if(!isDefined(var_8fb8e1fb220cca48)) {
              var_10c287547af80258 = undefined;
              var_ab17ccc9ce12ba75 = 0;
            } else {
              var_ab17ccc9ce12ba75 = var_8fb8e1fb220cca48.count;

              if(var_7afdbb999f9f1b6b.name != var_8fb8e1fb220cca48.name) {
                var_10c287547af80258 = function_6b8ff3d5f2688336(var_8fb8e1fb220cca48.name);
              }
            }
          }

          if(isDefined(var_10c287547af80258) && var_ab17ccc9ce12ba75 && function_c4df947cec8e3d23(var_8fb8e1fb220cca48, newitembundle, newitembundlename, item)) {
            currentitem = function_77600f92048df72d(var_8fb8e1fb220cca48.name, var_ab17ccc9ce12ba75, undefined, groupindex, slotindex);
            remainder = common_inventory::function_1a85f583119d9740(var_8fb8e1fb220cca48.name, var_10c287547af80258, currentitem);

            if(remainder > 0) {
              var_923139babd466a23 = function_77600f92048df72d(var_8fb8e1fb220cca48.name, remainder, undefined, groupindex, slotindex);
              var_581a844b7da409d2 = common_inventory::function_87aa67ee2b065517(var_8fb8e1fb220cca48.name, var_10c287547af80258, var_923139babd466a23, 1, 1);
              remainder -= var_581a844b7da409d2;

              if(remainder > 0) {
                spawnoptions = function_b5f9898fe07a29f9(self);
                function_61c2c0251e742ffd(var_8fb8e1fb220cca48.name, var_ab17ccc9ce12ba75, spawnoptions);
                self[[callbacks.funcs[#"hash_3a8f206ff8490fd2"]]]({
                  #beingreplaced: 1, #count: var_ab17ccc9ce12ba75
                });
              }
            }
          }
        }
      }

      itemdata = function_a48ae6cbf7e8c2d5(item);
      quantityused = function_44134924205e3002(item, newitembundlename, newitembundle, autouse);
      var_540c7f7899866ae5 = function_44eacd480abb5b94(quantityused);

      if(var_540c7f7899866ae5 > 0 || itemtype == "weapon" || itemtype == "currency") {
        if(!item.var_fbb504183990fc9f && (!newitembundle.var_330a7ff3d586684e || newitembundle.var_330a7ff3d586684e && var_540c7f7899866ae5 == itemdata.count)) {
          function_2e0436a8625e3515(newitembundle, var_540c7f7899866ae5, itemdata, 1, var_8ec9bd311c662237, var_8e2a9de76678811f, autouse);
        }

        return quantityused;
      }
    }

    if(!var_8ec9bd311c662237) {
      function_eddf962212836a3e(newitembundle, 0);
    }
  }

  return 0;
}

function function_41751a7f86839f01(item, autouse = 0, var_94970c7bddc5ce4c, var_8ec9bd311c662237, var_8e2a9de76678811f, spawnoptions) {
  itembundle = function_6b8ff3d5f2688336(item);
  var_a294063d121aa264 = item.count;
  var_643aef51f57f1f5e = function_96119bed8ab4c5d9(item, autouse, var_94970c7bddc5ce4c, var_8ec9bd311c662237, var_8e2a9de76678811f);

  if(var_643aef51f57f1f5e >= var_a294063d121aa264) {
    return var_643aef51f57f1f5e;
  }

  var_5deeb11d000d2696 = var_a294063d121aa264 - var_643aef51f57f1f5e;
  var_b3062827c2eddcbd = function_77600f92048df72d(itembundle, var_5deeb11d000d2696);
  var_49b7646389d4a3c2 = function_96119bed8ab4c5d9(var_b3062827c2eddcbd, autouse, var_94970c7bddc5ce4c, var_8ec9bd311c662237, var_8e2a9de76678811f);

  if(var_49b7646389d4a3c2 >= var_5deeb11d000d2696) {
    return (var_643aef51f57f1f5e + var_49b7646389d4a3c2);
  }

  if(!isDefined(spawnoptions)) {
    spawnoptions = function_b5f9898fe07a29f9(self);
  }

  function_325e28c0fb65c36a(itembundle.ref, var_5deeb11d000d2696 - var_49b7646389d4a3c2, spawnoptions);
  return var_a294063d121aa264;
}

function private function_2cc71c2e2239ce64(var_10c287547af80258, newitembundle, var_ab17ccc9ce12ba75, itemtype) {
  if(!isstruct(var_10c287547af80258) || !isDefined(var_10c287547af80258.ref)) {
    return false;
  }

  if(var_10c287547af80258.ref == newitembundle.ref && function_bfd517bdc8850ea6(itemtype, var_10c287547af80258)) {
    return false;
  }

  if(var_ab17ccc9ce12ba75 <= 0) {
    return false;
  }

  if(function_3195adf8b9d5b2c6(var_10c287547af80258) == "Pooled") {
    return false;
  }

  if(common_inventory::function_5a70e09721a21568()) {
    return false;
  }

  return true;
}

function private function_c4df947cec8e3d23(var_8fb8e1fb220cca48, newitembundle, newitembundlename, item) {
  if(!common_inventory::function_5a70e09721a21568()) {
    return false;
  }

  if(var_8fb8e1fb220cca48.name === newitembundlename && !newitembundle.var_1aee3705c814b51f) {
    return false;
  }

  if(common_inventory_groups::function_406c484eeb9cca87() && !item.fromground) {
    return false;
  }

  if(!function_5cf4e552f9e871f1(newitembundle)) {
    return false;
  }

  if(newitembundle.var_a407b59600c40e6) {
    return false;
  }

  return true;
}

function function_bfd517bdc8850ea6(itemtype, itembundle) {
  var_969df8d85485c024 = function_c6f3ef3dcb4c55c0(itemtype, #"hash_f6ad22d767ebd714");

  if(var_969df8d85485c024) {
    return [[var_969df8d85485c024]](itembundle);
  }

  return !itembundle.disablestacking;
}

function function_d4e57b6b48d088b1(itemtype, params) {
  func = function_c6f3ef3dcb4c55c0(itemtype, #"hash_bbbee9a6b48de857");

  if(func) {
    callbacks = function_9f00d6361edd38ce(itemtype);
    currentitem = self[[callbacks.funcs[#"hash_3b20384273982dc8"]]]();
    return [[func]](params, currentitem);
  }

  return params.count;
}

function function_df311537e0426654(itemtype, itembundle, spawnoptions, var_eb659d64b0476d5c, count) {
  callbacks = function_9f00d6361edd38ce(itemtype);

  if(!isDefined(callbacks.funcs[#"hash_3b20384273982dc8"])) {
    return;
  }

  if(!isDefined(itembundle)) {
    currentitem = self[[callbacks.funcs[#"hash_3b20384273982dc8"]]]();

    if(isDefined(currentitem)) {
      itembundle = function_90c3e0c1fd55d6b6(currentitem.name);
    }
  }

  if(!isDefined(itembundle)) {
    return;
  }

  var_3a8b7ec4deea4ec2 = [];
  var_39359cced2413b15 = count ?? currentitem.count;
  dropquantity = function_d4e57b6b48d088b1(itemtype, {
    #var_4e2d6551ff3cbe43: 1, #var_eb659d64b0476d5c: var_eb659d64b0476d5c, #beingreplaced: isDefined(var_eb659d64b0476d5c), #count: var_39359cced2413b15
  });
  var_5b1acdc055c31105 = dropquantity > 1 && itembundle.nonstackable;
  isweapon = itemtype == "weapon";

  if(var_5b1acdc055c31105) {
    spawnoptions.var_44d5025c8cfbd48e = dropquantity;

    for(index = 0; index < dropquantity; index++) {
      spawnnum = 1;

      if(index > 0) {
        currentitem = self[[callbacks.funcs[#"hash_3b20384273982dc8"]]]();
      }

      if(itembundle.var_2b0a27d4be7d298b) {
        spawnnum = currentitem.durability ?? spawnnum;
      } else if(itembundle.useCountAsKillstreakAmmo) {
        spawnnum = currentitem.count ?? spawnnum;
      }

      var_6038a3e533879e2d = self[[callbacks.funcs[#"hash_3a8f206ff8490fd2"]]]({
        #var_4e2d6551ff3cbe43: 1, #var_eb659d64b0476d5c: var_eb659d64b0476d5c, #beingreplaced: isDefined(var_eb659d64b0476d5c), #count: spawnnum
      });

      if(!var_6038a3e533879e2d) {
        break;
      }

      if(itembundle.var_2b0a27d4be7d298b) {
        spawnnum = var_6038a3e533879e2d.durability;
      } else {
        spawnnum = !isweapon ? var_6038a3e533879e2d.count : 1;
      }

      if(spawnnum > 0) {
        itemsdropped = isweapon ? var_6038a3e533879e2d : function_61c2c0251e742ffd(itembundle, spawnnum, spawnoptions);

        if(itemsdropped) {
          if(isarray(itemsdropped)) {
            var_3a8b7ec4deea4ec2 = arraycombine(var_3a8b7ec4deea4ec2, itemsdropped);
            continue;
          }

          var_3a8b7ec4deea4ec2[var_3a8b7ec4deea4ec2.size] = itemsdropped;
        }
      }
    }
  } else {
    var_6038a3e533879e2d = self[[callbacks.funcs[#"hash_3a8f206ff8490fd2"]]]({
      #var_4e2d6551ff3cbe43: 1, #var_eb659d64b0476d5c: var_eb659d64b0476d5c, #beingreplaced: isDefined(var_eb659d64b0476d5c), #count: var_39359cced2413b15
    });

    if(var_6038a3e533879e2d) {
      if(itembundle.var_2b0a27d4be7d298b) {
        spawnnum = var_6038a3e533879e2d.durability;
      } else {
        spawnnum = !isweapon ? var_6038a3e533879e2d.count : 1;
      }

      if(spawnnum > 0) {
        itemsdropped = isweapon ? var_6038a3e533879e2d : function_61c2c0251e742ffd(itembundle, spawnnum, spawnoptions);

        if(isarray(itemsdropped)) {
          if(isDefined(var_6038a3e533879e2d.var_245b79f81d8bea18)) {
            foreach(item in itemsdropped) {
              item.var_245b79f81d8bea18 = var_6038a3e533879e2d.var_245b79f81d8bea18;
            }
          }

          var_3a8b7ec4deea4ec2 = arraycombine(var_3a8b7ec4deea4ec2, itemsdropped);
        } else {
          if(isDefined(var_6038a3e533879e2d.var_245b79f81d8bea18)) {
            itemsdropped.var_245b79f81d8bea18 = var_6038a3e533879e2d.var_245b79f81d8bea18;
          }

          var_3a8b7ec4deea4ec2[var_3a8b7ec4deea4ec2.size] = itemsdropped;
        }
      }
    }
  }

  return var_3a8b7ec4deea4ec2;
}

function function_360e96e0447f17f9(itembundle, packedcount) {
  return function_3f39e7be347cf7e1(itembundle, {
    #count: packedcount, #type: itembundle.scriptable
  });
}

function function_3f39e7be347cf7e1(itembundle, item, var_981c264073bf1154, autouse) {
  itemtype = function_16e8c106491eeaca(itembundle);
  callbacks = function_9f00d6361edd38ce(itemtype);
  assert(isDefined(callbacks), "<dev string:x143>" + itemtype + "<dev string:x17c>");
  assert(isDefined(callbacks.funcs[#"use"]), "<dev string:x242>" + itemtype + "<dev string:x17c>");
  callback::callback(#"player_used_item", {
    #itemtype: itemtype, #itembundle: itembundle, #item: item
  });
  var_981c264073bf1154 = item.var_f7d425332dfd14bc ?? var_981c264073bf1154 ?? function_b5f9898fe07a29f9(self);
  var_981c264073bf1154.var_7a3bb21eb7f88248 = 1;
  return self[[callbacks.funcs[#"use"]]](itembundle, item, autouse, var_981c264073bf1154);
}

function function_77600f92048df72d(itembundle, count = 1, weaponobj, groupindex, slotindex, currentitem, weapondata) {
  if(isxhashasset(itembundle)) {
    itembundle = getscriptbundlefieldvalues(itembundle, [#"scriptable"]);
  }

  item = {
    #count: count, #weaponobj: weaponobj, #type: itembundle.scriptable
  };

  if(weaponobj && !weapondata) {
    weapondata = item_weapon::function_fdc74b9be99fda2f(weaponobj);
  }

  if(!weapondata && itembundle.ref && itembundle.baseweapon && function_16e8c106491eeaca(itembundle) == "weapon") {
    weapondata = item_weapon::function_e3101668a21a4237(itembundle);
  }

  if(weapondata) {
    item.var_6828becb300b1c44 = {
      #weaponobj: weapondata.weaponobj, #camo: weapondata.camo, #variantid: weapondata.variantid, #ammomod: weapondata.ammomod, #paplv: weapondata.paplv, #rarity: weapondata.rarity ?? itembundle.rarity, #attachmentslots: weapondata.attachmentslots ?? itembundle.var_ef872c5384bdd7ce, #attachments: weapondata.attachments, #baseweapon: weapondata.baseweapon, #itembundlename: weapondata.itembundlename ?? function_e044c3e813daec3a(itembundle)
    };
    item.var_951c89546ec50477 = weapondata.paplv;
    item.ammomod_name = weapondata.ammomod;
  }

  if(function_16e8c106491eeaca(itembundle) == "perk") {
    item.ref = itembundle.ref;
  }

  if(!currentitem.additionaldata && common_inventory_groups::function_406c484eeb9cca87()) {
    item.additionaldata = common_inventory_groups::function_af51bdd9c1c5acd3(groupindex, slotindex);
  } else {
    item.additionaldata = currentitem.additionaldata;
  }

  return item;
}

function function_a48ae6cbf7e8c2d5(item, lootid) {
  itemdata = spawnStruct();
  itemdata.var_6828becb300b1c44 = item.var_6828becb300b1c44;
  itemdata.fromcache = item.fromcache;
  itemdata.fromriftreward = item.fromriftreward;
  itemdata.fromgroup = item.fromgroup;
  itemdata.lootid = lootid ?? function_6d301ac91c3cd13d(item);
  itemdata.origin = item.origin;
  itemdata.type = item.type;
  itemdata.critical = item.critical;
  itemdata.staged = item.staged;
  itemdata.var_22cae40c41e63f97 = item.var_22cae40c41e63f97;
  itemdata.additionaldata = item.additionaldata;
  itemdata.count = item.count;
  itemdata.objidnum = item.objidnum;
  itemdata.owner = item.owner;
  itemdata.var_245b79f81d8bea18 = item.var_245b79f81d8bea18;
  itemdata.var_6907b0f7d628ff8f = item.var_6907b0f7d628ff8f;
  assert(itemdata.lootid === function_6d301ac91c3cd13d(item), "<dev string:x27c>" + (itemdata.lootid ?? "<dev string:x29d>") + "<dev string:x2a7>");
  return itemdata;
}

function function_7e9d780108e351ec(targetlootid) {
  var_65d6f580838d6439 = getlootscriptablearrayinradius(undefined, undefined, self.origin, 100);

  if(var_65d6f580838d6439.size < 1) {
    return;
  }

  var_9c413067219bc8b1 = targetlootid == item_weapon::function_e11b7333d211c17e();
  items = [];

  foreach(scriptable in var_65d6f580838d6439) {
    itembundlename = function_33a2c00e46263d99(scriptable);

    if(!isDefined(itembundlename)) {
      continue;
    }

    itembundle = getscriptbundlefieldvalues(itembundlename, [#"ref", #"scriptable"]);

    if(!isDefined(itembundle.ref)) {
      continue;
    }

    lootid = function_779887309ec71dfe(itembundle);
    typeref = function_9deb822f286163b1(lootid);

    if(isDefined(lootid) && (targetlootid == lootid || typeref == "weapon" && var_9c413067219bc8b1)) {
      items[items.size] = scriptable;
    }
  }

  if(items.size == 1) {
    return items[0];
  }

  var_c52d514178cc918f = undefined;
  largestdot = 0;
  playerforward = anglesToForward(self getplayerangles());

  foreach(scriptable in items) {
    directionvec = vectorNormalize(scriptable.origin - self.origin);
    dot = vectordot(playerforward, directionvec);

    if(dot > largestdot) {
      largestdot = dot;
      var_c52d514178cc918f = scriptable;
    }
  }

  return var_c52d514178cc918f;
}

function function_8a80eb5cf2c4100d(item) {
  if(!isDefined(item.origin)) {
    return false;
  }

  var_f7e22249aace636e = (self getEye()[2] + item.origin[2]) / 2;
  var_551ef831afa55db4 = (item.origin[0], item.origin[1], var_f7e22249aace636e);
  directiontoitem = vectorNormalize(var_551ef831afa55db4 - self getEye());
  playerangles = self getplayerangles();
  playerforward = anglesToForward(playerangles);
  return vectordot(directiontoitem, playerforward) > level.var_b596da802bc4f04e;
}

function function_8d9d36a5c7542cab(value) {
  self.var_62f907f38a53e046 = value;
}

function private function_ef9f3fbdd98fcdf8() {
  return !self.var_62f907f38a53e046;
}

function function_dba5cd48d3cd08cb() {
  self setclientomnvar("ui_loot_splash_item_quantity", 0);
  self setclientomnvar("ui_loot_splash_item_id", 0);
  self setclientomnvar("ui_loot_splash_item_item_bundle", 0);
  self.var_99b332896ef6acc1 = gettime();
}

function function_29cda7adf128f6fb(itembundle, itemcount, itemdata) {
  self notify(#"hash_92ee10be2566118d");
  self endon(#"disconnect");

  if(!function_ef9f3fbdd98fcdf8()) {
    return;
  }

  if(common_inventory_groups::function_406c484eeb9cca87() && isDefined(itemdata.fromgroup)) {
    switch (itemdata.fromgroup) {
      case 1:
      case 2:
      case 4:
      case 5:
      case 7:
        return;
    }
  }

  if(self.var_99b332896ef6acc1) {
    while(self.var_99b332896ef6acc1 + level.frameduration * 3 > gettime()) {
      waitframe();
    }
  } else {
    waitframe();
  }

  if(!isDefined(self)) {
    return;
  }

  quantity = 0;
  itemtype = function_16e8c106491eeaca(itembundle);
  shouldshowquantity = (itembundle.maxcount > 0 || itemtype == "currency") && !itembundle.var_6a53527f8469a346 && !itembundle.var_2b0a27d4be7d298b && !itembundle.useCountAsKillstreakAmmo;

  if(shouldshowquantity && isDefined(itemcount)) {
    quantity = itemcount;
  }

  lootid = itemdata.lootid ?? function_779887309ec71dfe(itembundle);

  if(isDefined(lootid)) {
    var_9ffea708a12df7c3 = undefined;

    if(itemtype == "weapon") {
      itembundlename = common_item_database::function_ca9ca606e66b5911(itembundle.scriptable);

      if(isDefined(itembundlename)) {
        var_9ffea708a12df7c3 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", itembundlename);
      }
    }

    if(!function_269312c5169813e5("ui_loot_splash_item_quantity", quantity)) {
      itembundlename = common_item_database::function_ca9ca606e66b5911(itembundle.scriptable);
      assertmsg("<dev string:x2e4>" + "<dev string:x36f>" + quantity + "<dev string:x37e>" + getxhashsourcename(itembundlename) + "<dev string:x390>");
      quantity = 0;
    }

    self setclientomnvar("ui_loot_splash_item_quantity", quantity);
    self setclientomnvar("ui_loot_splash_item_id", lootid);
    self setclientomnvar("ui_loot_splash_item_item_bundle", var_9ffea708a12df7c3 ?? 0);
    self.var_99b332896ef6acc1 = gettime();
  } else {
    itembundlename = common_item_database::function_ca9ca606e66b5911(itembundle.scriptable);

    if(isDefined(itembundlename)) {
      assertmsg("<dev string:x43c>" + getxhashsourcename(itembundlename));
    }
  }

  self endon(#"hash_92ee10be2566118d");
  waitframe();
  function_dba5cd48d3cd08cb();
}

function function_c63738c9201561aa(player, var_4c48fad50fa1fc28) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  count = 0;

  foreach(item in var_4c48fad50fa1fc28) {
    count++;

    if(!isDefined(item.count) || item.count <= 0) {
      continue;
    }

    if(!isDefined(item.ref) || item.ref == "") {
      continue;
    }

    lootid = items_getlootidfromref(item.ref);
    itembundle = function_b202b16941992cca(lootid);

    if(!isDefined(itembundle.ref)) {
      continue;
    }

    player function_29cda7adf128f6fb(itembundle, item.count);
    wait count % 3 == 0 ? 1.5 : 0.1;
  }
}

function function_f852430ffb889f14(origin, var_e099cccf5dd2152a) {
  if(utility::issharedfuncdefined(#"game", #"hash_9067d157d8b692fd")) {
    bundle = utility::callsharedfunc(#"game", #"hash_9067d157d8b692fd", origin);

    if(isDefined(var_e099cccf5dd2152a)) {
      var_16d763e03ef0bbc = getscriptbundlefieldvalues(bundle, var_e099cccf5dd2152a);
      return var_16d763e03ef0bbc;
    }

    var_6f1fab09e4a30dcb = getscriptbundle(bundle);
    return var_6f1fab09e4a30dcb;
  }
}

function function_ea3b3088d82fd357(itembundle, var_3b8f1509495546fd) {
  if(itembundle.spawncount > 0) {
    count = itembundle.spawncount;
  } else {
    itemtype = function_16e8c106491eeaca(itembundle);
    var_c5d456c5d3291e6b = function_c6f3ef3dcb4c55c0(itemtype, #"getspawncount");

    if(isDefined(var_c5d456c5d3291e6b)) {
      count = [[var_c5d456c5d3291e6b]](itembundle, var_3b8f1509495546fd);
    }
  }

  return count ?? 1;
}

function function_8c20f7b0f2737794(itembundle, player) {
  var_a7424ebc74e7ce62 = istrue(itembundle.autopickupenabled);
  itemtype = function_16e8c106491eeaca(itembundle);
  var_e0b11e9f92c09c98 = function_c6f3ef3dcb4c55c0(itemtype, #"hash_a58b880686dd682c");

  if(isDefined(var_e0b11e9f92c09c98)) {
    var_a7424ebc74e7ce62 = [[var_e0b11e9f92c09c98]](itembundle, player);
  }

  return istrue(var_a7424ebc74e7ce62);
}

function function_3a06b3786d98047e(itemtype, itemindex) {
  if(isDefined(level.var_2783dd05c7f71d73)) {
    return self[[level.var_2783dd05c7f71d73]](itemtype, itemindex);
  }
}

function function_db61e190f60b2349(dropstruct, itembundle, itemindex) {
  if(!isDefined(dropstruct)) {
    assertmsg("<dev string:x476>");
    return;
  }

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x4c0>");
    return;
  }

  dropstruct.var_814f92cbd4ba7a8d = function_3a06b3786d98047e(itembundle.type, itemindex);
}

function function_6b392f3e5fc53c0d(item, itembundle, remainder, nopop) {
  if(!isDefined(item) || item.count == remainder && item.count > 0) {
    return remainder;
  }

  var_97033347293dacce = !isstruct(item) && item isscriptableinstance();

  if(remainder > 0) {
    item.count = remainder;
    itemcount = remainder;

    if(var_97033347293dacce && !nopop && !level.gametypebundle.var_300975d7cc63afd0) {
      newitem = function_9d4ae27b4634d928(item, itembundle, 1);

      if(newitem && isPlayer(self)) {
        items_additemautopickupcooldownforplayer(self, newitem, 5);
      }
    }
  } else {
    item.count = 0;
    itemcount = 0;

    if(var_97033347293dacce) {
      function_869d7676e359a627(item);
    }
  }

  return itemcount;
}

function function_9d4ae27b4634d928(item, itembundle, height) {
  if(item.var_7a65426f252841e7 || itembundle.disablepopup) {
    return;
  }

  iscritical = item.critical;
  var_22cae40c41e63f97 = item.var_22cae40c41e63f97;
  var_7da3d62d2db56e16 = item.var_fd47e835523b473f;
  itemcount = item.count;
  var_f3441fa93d95027a = item.var_f3441fa93d95027a;
  origin = isDefined(var_f3441fa93d95027a) ? var_f3441fa93d95027a.finalorigin : level.var_608f2b17211c7ff4 ? item.origin : getgroundposition(item.origin, 1);
  angles = isDefined(var_f3441fa93d95027a) ? var_f3441fa93d95027a.finalangles : item.angles;
  groundentity = isDefined(var_f3441fa93d95027a) ? var_f3441fa93d95027a.groundentity : undefined;

  if(level.var_608f2b17211c7ff4 > 2 && itembundle.var_259a7b10279f7c55) {
    angles = (itembundle.var_259a7b10279f7c55.x ?? angles[0] ?? 0, itembundle.var_259a7b10279f7c55.y ?? angles[1] ?? 0, itembundle.var_259a7b10279f7c55.z ?? angles[2] ?? 0);
  }

  function_869d7676e359a627(item);
  baseorigin = level.var_608f2b17211c7ff4 ? origin : getgroundposition(origin, 1);
  payload = calcscriptablepayloadgravityarc(baseorigin + (0, 0, height), baseorigin);
  positioningresults = function_b4bee4333994e45a(baseorigin, angles, payload, groundentity);
  spawnoptions = {
    #var_fd47e835523b473f: var_7da3d62d2db56e16, #critical: iscritical
  };
  newitem = function_2352d25db9e97696(itembundle, itemcount, positioningresults, spawnoptions);
  newitem.critical = iscritical;
  newitem.var_22cae40c41e63f97 = var_22cae40c41e63f97;
  newitem.var_f3441fa93d95027a = var_f3441fa93d95027a;

  if(isPlayer(self)) {
    newitem.originalowner = self;
    newitem.var_86e1dfe484f8411a = self.team;
  }

  return newitem;
}

function function_5f81801cb8c86ac2(itembundlename, itembundle, item, autouse = 0, itemtype = function_16e8c106491eeaca(itembundle)) {
  assert(itemtype == function_16e8c106491eeaca(itembundle), "<dev string:x50a>");
  callbacks = function_9f00d6361edd38ce(itemtype);
  canuse = 1;

  if(autouse) {
    if(isDefined(callbacks.funcs[#"hash_7e229a719d57bfe1"])) {
      canuse = self[[callbacks.funcs[#"hash_7e229a719d57bfe1"]]](itembundle, item, autouse, 0);

      if(!canuse) {
        return 0;
      }
    }

    if(isDefined(callbacks.funcs[#"hash_81f5492dbb4688f"])) {
      canuse = self[[callbacks.funcs[#"hash_81f5492dbb4688f"]]]({
        #item: item, #itembundle: itembundle
      }) ?? 0;
    } else {
      canuse = self function_a35b39392c23339f({
        #weaponobj: item.weaponobj, #itembundlename: itembundlename
      });
    }
  } else {
    if(isDefined(callbacks.funcs[#"hash_9e49dfaa7c147654"])) {
      canuse = self[[callbacks.funcs[#"hash_9e49dfaa7c147654"]]](itembundle, item, autouse, 0);

      if(!canuse) {
        return 0;
      }
    }

    if(isDefined(callbacks.funcs[#"hash_81f5492dbb4688f"])) {
      canuse = self[[callbacks.funcs[#"hash_81f5492dbb4688f"]]]({
        #item: item, #itembundle: itembundle
      }) ?? 0;
    } else {
      canuse = self function_a35b39392c23339f({
        #weaponobj: item.weaponobj, #itembundlename: itembundlename
      });
    }
  }

  return canuse;
}

function function_974a788b833e282b(item, itembundle) {
  if(!isDefined(item)) {
    return 0;
  }

  if(!isDefined(itembundle)) {
    itembundle = function_6b8ff3d5f2688336(item);
  }

  assert(!isDefined(itembundle) || itembundle.ref == function_6b8ff3d5f2688336(item).ref, "<dev string:x582>");

  if(itembundle.var_2b0a27d4be7d298b || itembundle.useCountAsKillstreakAmmo) {
    return item.count;
  }

  return function_44eacd480abb5b94(item.count);
}

function function_b4807b3f2255f9fa(lootid, quantity) {
  if(!lootid || !quantity) {
    return 0;
  }

  if(!isDefined(itembundle)) {
    itembundle = function_b202b16941992cca(lootid, [#"hash_35a6ff448ffc0318", #"useCountAsKillstreakAmmo"]);
  }

  if(itembundle.var_2b0a27d4be7d298b || itembundle.useCountAsKillstreakAmmo) {
    return quantity;
  }

  return function_44eacd480abb5b94(quantity);
}

function function_44eacd480abb5b94(packedcount) {
  if(!isDefined(packedcount)) {
    return 0;
  }

  return int(packedcount) >> 0 & 2047;
}

function function_5c3ce1ec7db94488(packedcount) {
  if(!isDefined(packedcount)) {
    return 0;
  }

  return int(packedcount) >> 11 & 2047;
}

function function_3b2613fcafd07797(packedcount) {
  if(!isDefined(packedcount)) {
    return 0;
  }

  return int(packedcount) >> 22 & 127;
}

function function_970735d3001edb67(packedcount) {
  if(!isDefined(packedcount)) {
    return 0;
  }

  return int(packedcount) >> 29 & 7;
}

function function_598dd39282efb544(itemcount, itemcountlefthand, itemcountalt, itemcountrarity) {
  count = 0;

  if(isDefined(itemcount)) {
    itemcount = int(itemcount);

    if(itemcount < 2048) {
      count |= (itemcount & 2047) << 0;
    } else {
      assertmsg("<dev string:x5ec>" + itemcount + "<dev string:x622>" + 2048 + "<dev string:x17c>");
    }
  }

  if(isDefined(itemcountlefthand)) {
    itemcountlefthand = int(itemcountlefthand);

    if(itemcountlefthand < 2048) {
      count |= (itemcountlefthand & 2047) << 11;
    } else {
      assertmsg("<dev string:x64f>" + itemcountlefthand + "<dev string:x622>" + 2048 + "<dev string:x17c>");
    }
  }

  if(isDefined(itemcountalt)) {
    itemcountalt = int(itemcountalt);

    if(itemcountalt < 128) {
      count |= (itemcountalt & 127) << 22;
    } else {
      assertmsg("<dev string:x68d>" + itemcountalt + "<dev string:x622>" + 128 + "<dev string:x17c>");
    }
  }

  if(isDefined(itemcountrarity)) {
    itemcountrarity = int(itemcountrarity);

    if(itemcountrarity < 8) {
      count |= (itemcountrarity & 7) << 29;
    } else {
      assertmsg("<dev string:x6c6>" + itemcountrarity + "<dev string:x622>" + 8 + "<dev string:x17c>");
    }
  }

  return count;
}

function items_setitemcount(item, itemcount, itemcountlefthand, itemcountalt, itemcountrarity) {
  count = 0;
  assert(isDefined(item));
  assert(itemcount < 2048);
  count += (itemcount & 2047) << 0;

  if(isDefined(itemcountlefthand)) {
    assert(itemcountlefthand < 2048);
    count += (itemcountlefthand & 2047) << 11;
  }

  if(isDefined(itemcountalt)) {
    assert(itemcountalt < 128);
    count += (itemcountalt & 127) << 22;
  }

  if(isDefined(itemcountrarity)) {
    assert(itemcountrarity < 8);
    count += (itemcountrarity & 7) << 29;
  }

  item.count = count;
}

function function_38cde6a6acb68ea6(listbundlename, count, spawnoptions, overridecount, var_4b8fce1b774973c0) {
  var_8b5270de14dff72e = function_e36125b8d87d8baf(listbundlename, count, undefined, var_4b8fce1b774973c0);

  if(!var_8b5270de14dff72e) {
    assertmsg("<dev string:x702>" + getxhashsourcename(listbundlename) + "<dev string:x17c>");
    return [];
  }

  var_7b7356588f3234fa = [];

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];

    if(!var_c46478ea26ca5613) {
      continue;
    }

    itembundle = getscriptbundle(var_c46478ea26ca5613);

    if(!itembundle) {
      assertmsg("<dev string:x73f>" + getxhashsourcename(var_c46478ea26ca5613) + "<dev string:x772>" + getxhashsourcename(listbundlename) + "<dev string:x17c>");
      continue;
    }

    if(!namespace_9d8e359c3b1041e5::function_a7918caa4f9819eb(itembundle.scriptable)) {
      continue;
    }

    spawneditems = function_61c2c0251e742ffd(itembundle, overridecount, spawnoptions);

    if(spawneditems) {
      if(isarray(spawneditems)) {
        var_7b7356588f3234fa = arraycombine(var_7b7356588f3234fa, spawneditems);
        continue;
      }

      var_7b7356588f3234fa[var_7b7356588f3234fa.size] = spawneditems;
    }
  }

  return var_7b7356588f3234fa;
}

function function_577fe3f000fcb275(var_8a8dba0d511b9ce5, count, listbundlename, spawnoptions, overridecount, var_4b8fce1b774973c0, var_992f9f33d5f33910) {
  if(!var_992f9f33d5f33910) {
    level thread function_5af1f003a0bc6f55(var_8a8dba0d511b9ce5, count, listbundlename, spawnoptions, overridecount, var_4b8fce1b774973c0);
    return;
  }

  return function_5af1f003a0bc6f55(var_8a8dba0d511b9ce5, count, listbundlename, spawnoptions, overridecount, var_4b8fce1b774973c0);
}

function function_e36125b8d87d8baf(listbundlename, count, seed, var_4b8fce1b774973c0) {
  if(!listbundlename) {
    assertmsg("<dev string:x785>");
    return;
  }

  if(isstring(listbundlename)) {
    listbundlename = "itemspawnlist:" + listbundlename;
  }

  return function_c11af7a197679429(listbundlename, count, seed, var_4b8fce1b774973c0);
}

function private function_5af1f003a0bc6f55(var_8a8dba0d511b9ce5, count, listbundlename, spawnoptions, overridecount, var_4b8fce1b774973c0) {
  level endon(#"game_ended");
  var_8b5270de14dff72e = function_e36125b8d87d8baf(listbundlename, count, undefined, var_4b8fce1b774973c0);

  if(!var_8b5270de14dff72e) {
    assertmsg("<dev string:x702>" + getxhashsourcename(listbundlename) + "<dev string:x17c>");
    return;
  }

  var_7b7356588f3234fa = [];

  for(i = 0; i < var_8b5270de14dff72e.size; i++) {
    var_c46478ea26ca5613 = var_8b5270de14dff72e[i];

    if(!var_c46478ea26ca5613) {
      continue;
    }

    itembundle = getscriptbundle(var_c46478ea26ca5613);

    if(!itembundle) {
      assertmsg("<dev string:x73f>" + getxhashsourcename(var_c46478ea26ca5613) + "<dev string:x772>" + getxhashsourcename(listbundlename) + "<dev string:x17c>");
      continue;
    }

    if(!namespace_9d8e359c3b1041e5::function_a7918caa4f9819eb(itembundle.scriptable)) {
      continue;
    }

    spawneditems = function_61c2c0251e742ffd(itembundle, overridecount, spawnoptions);

    if(spawneditems) {
      if(isarray(spawneditems)) {
        var_7b7356588f3234fa = arraycombine(var_7b7356588f3234fa, spawneditems);
      } else {
        var_7b7356588f3234fa[var_7b7356588f3234fa.size] = spawneditems;
      }
    }

    wait var_8a8dba0d511b9ce5;
  }

  level notify(#"hash_19c9a695e7ebc5cc", var_7b7356588f3234fa);
  return var_7b7356588f3234fa;
}

function function_47324f290423b2d1(itembundle, itemorigin, itemlanding, overridecount, nocleanup, var_3b8f1509495546fd) {
  if(!isstruct(itembundle) && !isxhashasset(itembundle)) {
    assertmsg("<dev string:x7c8>");
    return;
  }

  spawnoptions = var_3b8f1509495546fd ?? function_f5dfaa3bbdf99a33(itemlanding, itemorigin);
  spawnoptions.critical = nocleanup;
  spawnoptions.var_fd47e835523b473f = nocleanup;
  item = function_61c2c0251e742ffd(itembundle, overridecount, spawnoptions);
  return item;
}

function function_a87dc047f584d2c7(itembundle, itemorigin, itemangles = (0, 0, 0), overridecount, critical, payload) {
  if(!isstruct(itembundle) && !isxhashasset(itembundle)) {
    assertmsg("<dev string:x7c8>");
    return;
  }

  if(isxhashasset(itembundle)) {
    itembundle = getscriptbundle(itembundle);
  }

  count = overridecount ?? function_ea3b3088d82fd357(itembundle);
  positioningdata = function_b4bee4333994e45a(itemorigin, itemangles, payload);
  spawnoptions = function_bc5ff2958b71a708(itemorigin, itemangles);
  spawnoptions.critical = critical;
  spawnoptions.payload = payload;
  spawneditems = function_2352d25db9e97696(itembundle, count, positioningdata, spawnoptions);
  return isarray(spawneditems) ? spawneditems[0] : spawneditems;
}

function items_spawnnewitemfromscriptable(scriptablename, itemorigin, itemangles, overridecount, critical, payload) {
  if(!isDefined(scriptablename) || !common_item_database::function_9eeb5b816d2c20c0(scriptablename)) {
    if(!isDefined(scriptablename)) {
      assertmsg("<dev string:x812>");
      return;
    }

    if(isstring(scriptablename)) {
      assertmsg("<dev string:x868>" + scriptablename + "<dev string:x8b3>");
      return;
    }

    if(isxhashasset(scriptablename)) {
      assertmsg("<dev string:x868>" + getxhashsourcename(scriptablename) + "<dev string:x8b3>");
      return;
    }

    assertmsg("<dev string:x8b6>");

    return;
  }

  itembundlename = common_item_database::function_ca9ca606e66b5911(scriptablename);

  if(!isDefined(itembundlename)) {
    assertmsg("<dev string:x938>" + scriptablename + "<dev string:x978>");
    return;
  }

  itembundle = getscriptbundle(itembundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x99f>" + getxhashsourcename(itembundlename) + "<dev string:x978>");
    return;
  }

  return function_a87dc047f584d2c7(itembundle, itemorigin, itemangles, overridecount, critical, payload);
}

function items_additemautopickupcooldownforplayer(player, item, time) {
  item notify(#"hash_c644bd109f432f0");
  item endon(#"hash_c644bd109f432f0");
  item endon(#"death");
  level endon(#"game_ended");

  if(!isent(player) || !isPlayer(player)) {
    return;
  }

  name = common_item_database::function_ca9ca606e66b5911(item.type);

  if(isDefined(name)) {
    itemtype = function_3cba34a99d02cd9(name);

    if(isDefined(itemtype)) {
      var_e9db8baa87fbef43 = function_c6f3ef3dcb4c55c0(itemtype, #"hash_6705e43822cdd8da");

      if(isDefined(var_e9db8baa87fbef43)) {
        [var_8773a5cd2bb737fc, newtime] = [[var_e9db8baa87fbef43]](item, player, time);

        if(!var_8773a5cd2bb737fc) {
          return;
        }

        time = newtime;
      }
    }
  }

  if(!isDefined(item.var_856a1dbbb3cb703a)) {
    item.var_856a1dbbb3cb703a = [];
  }

  playernum = player.clientid;
  endtime = gettime() + time * 1000;

  if(item.var_856a1dbbb3cb703a[playernum] > endtime) {
    return;
  }

  item.var_856a1dbbb3cb703a[playernum] = endtime;
}

function function_55a1e92020db856a(item) {
  if(!isDefined(item.var_86e1dfe484f8411a)) {
    return;
  }

  foreach(key in getarraykeys(item.var_856a1dbbb3cb703a)) {
    playerteam = level.players[key].team;

    if(isDefined(playerteam) && playerteam != item.var_86e1dfe484f8411a) {
      item.var_856a1dbbb3cb703a[key] = undefined;
    }
  }
}

function private items_cleanupdropcache(ent) {
  var_41a9723c32c56d1a = 120;
  ent notify(#"hash_1aaa51134fee6859");
  ent endon(#"hash_1aaa51134fee6859");
  ent endon(#"death");
  level endon(#"game_ended");
  wait var_41a9723c32c56d1a;
  ent.dropcache = undefined;
  ent.var_e2025b3857123cc8 = undefined;
  ent.var_cb1849bfbe476505 = undefined;
  ent.var_eb8827f5c495b85e = undefined;
}

function private function_7bd14a3bd0d32183(ent, item, bundlename, itemtype, positioningresults) {
  if(!isDefined(ent)) {
    return;
  }

  if(!isDefined(ent.dropcache)) {
    ent.dropcache = [];
  }

  if(!isDefined(ent.var_e2025b3857123cc8)) {
    ent.var_e2025b3857123cc8 = [];
  }

  if(isDefined(positioningresults)) {
    item.var_f3441fa93d95027a = positioningresults;
  }

  ent.dropcache[bundlename] = item;
  ent.var_e2025b3857123cc8[itemtype] = item;

  if(positioningresults.finalorigin) {
    if(!isDefined(ent.var_eb8827f5c495b85e)) {
      ent.var_eb8827f5c495b85e = 0;
    }

    if(!isDefined(ent.var_cb1849bfbe476505)) {
      ent.var_cb1849bfbe476505 = [];
    }

    ent.var_cb1849bfbe476505[ent.var_eb8827f5c495b85e] = positioningresults.finalorigin;
    ent.var_eb8827f5c495b85e++;
    ent.var_eb8827f5c495b85e %= 3;
  }

  thread items_cleanupdropcache(ent);
}

function private function_c43e193e8e860dbb(ent, itembundle, itemtype, count) {
  if(!(isDefined(ent) && isDefined(itembundle) && isDefined(count))) {
    return;
  }

  itembundlename = function_e044c3e813daec3a(itembundle);

  if(!(isDefined(itembundlename) && isDefined(ent.dropcache))) {
    return;
  }

  if(!function_7e69acc1ffc5adc0(itembundlename)) {
    return;
  }

  if(function_651cfd00ce6c6838(itembundlename)) {
    cacheditem = ent.var_e2025b3857123cc8[itemtype];
  } else {
    cacheditem = ent.dropcache[itembundlename];
  }

  if(!cacheditem) {
    return;
  }

  if(distancesquared(cacheditem.origin, ent.origin) > 20000) {
    return;
  }

  newitemcount = function_44eacd480abb5b94(count);
  var_1e505ba4a5a920c6 = function_5c3ce1ec7db94488(count);
  var_3bff3aaa8a5ad0a1 = function_3b2613fcafd07797(count);
  currentcount = function_974a788b833e282b(cacheditem);
  var_ce572b9cbdfe3192 = function_5c3ce1ec7db94488(cacheditem.count);
  var_9fbd0e1c0c5f1e21 = function_3b2613fcafd07797(cacheditem.count);
  count = currentcount + newitemcount;
  countlefthand = var_ce572b9cbdfe3192 + var_1e505ba4a5a920c6;
  countalt = var_9fbd0e1c0c5f1e21 + var_3bff3aaa8a5ad0a1;

  if(count >= 2048 || countlefthand >= 2048 || countalt >= 2048) {
    return;
  }

  newcount = function_598dd39282efb544(count, countlefthand, countalt);
  var_d1cad7349c1a16c = function_c6f3ef3dcb4c55c0(itemtype, #"hash_5fe1ba8c30bcba11");

  if(var_d1cad7349c1a16c) {
    itembundle = function_90c3e0c1fd55d6b6([[var_d1cad7349c1a16c]](itembundle.subtype, newcount));
  }

  cacheditem.count = newcount;
  return function_9d4ae27b4634d928(cacheditem, itembundle, 12);
}

function private function_38f74ee40c2999b9(itembundle, count, spawnoptions) {
  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x9e2>");
    return;
  }

  if(!function_81b3ee2ff16cc3f0(spawnoptions)) {
    assertmsg("<dev string:xa14>" + function_7a9533425bd9a67f(itembundle) + "<dev string:xa6e>");
    return;
  }

  if(!isDefined(count)) {
    count = function_ea3b3088d82fd357(itembundle, spawnoptions) ?? 1;
  }

  itembundlename = function_aa1699f78ccb3f3d(itembundle);
  spawneditems = undefined;
  spawningentity = spawnoptions.spawningentity;
  spawnoptions.var_d515ff001fe9ed9c = undefined;

  if(isDefined(itembundlename)) {
    spawnoptions.var_8273777205d313ef = getscriptbundlefieldvalue(itembundlename, #"size");
  } else {
    var_ffef3f1941ee7bc4 = function_ba684cbdb7194241(itembundle);
    assertmsg("<dev string:xa76>" + var_ffef3f1941ee7bc4 + "<dev string:xad5>" + (spawnoptions.weapon.basename ?? "<dev string:xae9>") + "<dev string:xaf3>");
  }

  typestring = function_16e8c106491eeaca(itembundle);

  if(spawnoptions.var_fd76732c1cbd4b05 || !spawnoptions.var_90cdc5dbcd319e5d && !function_14876f2cf8d634b8(itembundle, spawnoptions)) {
    spawneditems = function_c43e193e8e860dbb(spawningentity, itembundle, typestring, count);
  }

  if(!isDefined(spawneditems)) {
    if(isent(spawningentity) && isPlayer(spawningentity) && spawnoptions.var_cce4312374b1b531) {
      spawnoptions.spawnpositionindex = function_d121c2c924c18e19(spawningentity);
    }

    spawnoptions.var_a8cf639dcda6a7e5 = itembundle.var_18608bd8660b3a19;
    spawnoptions.var_a8b08eb03152fd48 = itembundle.var_259a7b10279f7c55;
    positioningresults = function_d94b7cedcd3ae9d0(spawnoptions);
    spawneditems = function_2352d25db9e97696(itembundle, count, positioningresults, spawnoptions);
  }

  if(isDefined(spawneditems) && !isarray(spawneditems) && !function_14876f2cf8d634b8(itembundle, spawnoptions)) {
    function_7bd14a3bd0d32183(spawningentity, spawneditems, itembundlename, typestring, positioningresults);

    if(isent(spawningentity) && isPlayer(spawningentity)) {
      if(!spawnoptions.isdeathevent && !spawnoptions.var_8a5a7905ab5aaf83) {
        items_additemautopickupcooldownforplayer(spawningentity, spawneditems, 300);
      }

      params = {
        #weaponobj: spawnoptions.weapon, #itembundlename: itembundlename, #item: spawneditems
      };
      spawningentity callback::callback(#"player_item_drop", params);

      if(isDefined(itembundle.ref)) {
        lootid = function_779887309ec71dfe(itembundle);
        spawningentity function_bcf1c4a4473d9e79(lootid, undefined, undefined, undefined, undefined, typestring, undefined, undefined, spawneditems.type, spawneditems.origin, count, undefined, undefined, spawneditems.originalowner, undefined, spawneditems.var_6907b0f7d628ff8f);
      }
    }
  }

  return spawneditems;
}

function function_61c2c0251e742ffd(itembundle, count, spawnoptions) {
  if(!isDefined(itembundle)) {
    assertmsg("<dev string:xb40>");
    return;
  }

  itembundlename = itembundle;

  if(!isxhashasset(itembundlename)) {
    itembundlename = function_aa1699f78ccb3f3d(itembundlename);
  }

  if(function_57c30da0e62947f0(itembundlename, itembundle)) {
    assertmsg("<dev string:xb70>" + function_7a9533425bd9a67f(itembundle) + "<dev string:xb9d>");
    return;
  }

  if(!level.var_97db93a6b414090d) {
    var_6400ce73760d266a = function_b617404fdc090121(itembundlename);

    if(var_6400ce73760d266a.var_1d1583780b2c6606) {
      if(isDefined(var_6400ce73760d266a.var_1e3e1bca444e9636)) {
        itembundle = getscriptbundle(var_6400ce73760d266a.var_1e3e1bca444e9636);
      } else {
        return;
      }
    }

    if(function_a7a6e939a31e46b4(itembundlename)) {
      var_f3652c0598f1c7d7 = function_7a9d74e5e45d2d10(itembundlename);

      if(var_f3652c0598f1c7d7 == % "none") {
        return;
      }

      itembundle = var_f3652c0598f1c7d7;
      itembundlename = var_f3652c0598f1c7d7;
    }
  }

  params = {
    #spawnoptions: spawnoptions, #count: count, #itembundle: itembundle
  };
  callback::callback(#"hash_c6570893b1c63e14", params);
  itembundle = params.itembundle;
  count = params.count;
  spawnoptions = params.spawnoptions;

  if(isxhashasset(itembundle)) {
    itembundle = getscriptbundle(itembundle);
  }

  result = callback::response(1, #"hash_b62f76b2e0896805", {
    #itembundle: itembundle
  });

  if(result) {
    return;
  }

  if(!function_81b3ee2ff16cc3f0(spawnoptions)) {
    assertmsg("<dev string:xa14>" + function_7a9533425bd9a67f(itembundle) + "<dev string:xa6e>");
    return;
  }

  spawneditems = undefined;

  if(!spawnoptions.var_d515ff001fe9ed9c) {
    itemtype = function_16e8c106491eeaca(itembundle);
    callbacks = function_9f00d6361edd38ce(itemtype);

    if(isDefined(callbacks.funcs[#"hash_d2edc28305c6e147"])) {
      spawneditems = self[[callbacks.funcs[#"hash_d2edc28305c6e147"]]](itembundle, count, spawnoptions);
    }
  }

  if(!isDefined(spawneditems)) {
    spawneditems = function_38f74ee40c2999b9(itembundle, count, spawnoptions);
  }

  return spawneditems;
}

function function_57b88e025e5fb03e(bundlename, count, spawnoptions) {
  if(!isDefined(bundlename)) {
    assertmsg("<dev string:xbc8>" + getxhashsourcename(bundlename));
    return;
  }

  if(!function_81b3ee2ff16cc3f0(spawnoptions)) {
    assertmsg("<dev string:xbf6>" + getxhashsourcename(bundlename) + "<dev string:xc5d>");
    return;
  }

  itembundle = function_90c3e0c1fd55d6b6(bundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:xc64>" + bundlename);
    return;
  }

  return function_61c2c0251e742ffd(itembundle, count, spawnoptions);
}

function function_325e28c0fb65c36a(ref, count, spawnoptions) {
  if(!isDefined(ref)) {
    assertmsg("<dev string:xcb2>");
    return;
  }

  if(!function_81b3ee2ff16cc3f0(spawnoptions)) {
    assertmsg("<dev string:xbf6>" + ref + "<dev string:xc5d>");
    return;
  }

  itembundle = function_cf68ad18114498b2(ref);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:xc64>" + ref);
    return;
  }

  return function_61c2c0251e742ffd(itembundle, count, spawnoptions);
}

function items_spawnitemfromscriptable(scriptablename, count, spawnoptions) {
  if(!isDefined(scriptablename) || !common_item_database::function_9eeb5b816d2c20c0(scriptablename)) {
    if(!isDefined(scriptablename)) {
      assertmsg("<dev string:x812>");
      return;
    }

    if(isstring(scriptablename)) {
      assertmsg("<dev string:x868>" + scriptablename + "<dev string:x8b3>");
      return;
    }

    if(isxhashasset(scriptablename)) {
      assertmsg("<dev string:x868>" + getxhashsourcename(scriptablename) + "<dev string:x8b3>");
      return;
    }

    assertmsg("<dev string:x8b6>");

    return;
  }

  if(!function_81b3ee2ff16cc3f0(spawnoptions)) {
    assertmsg("<dev string:xbf6>" + (isxhashasset(scriptablename) ? getxhashsourcename(scriptablename) : scriptablename) + "<dev string:xce3>");
    return;
  }

  itembundlename = common_item_database::function_ca9ca606e66b5911(scriptablename);

  if(!isDefined(itembundlename)) {
    assertmsg("<dev string:x938>" + scriptablename + "<dev string:x978>");
    return;
  }

  itembundle = getscriptbundle(itembundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x99f>" + getxhashsourcename(itembundlename) + "<dev string:x978>");
    return;
  }

  return function_61c2c0251e742ffd(itembundle, count, spawnoptions);
}

function function_2352d25db9e97696(itembundle, count, positioningresults, spawnoptions) {
  var_5f3469f2a088fed5 = function_cd91a1f24bde432d(itembundle, spawnoptions);
  var_e257e56509f994bc = function_7bcc0dcd4d7ee24f();

  if(var_5f3469f2a088fed5 > var_e257e56509f994bc) {
    assertmsg("<dev string:xcf1>" + itembundle.ref + "<dev string:xd25>" + "<dev string:xd57>" + var_e257e56509f994bc + "<dev string:xd7c>" + var_5f3469f2a088fed5);
    return;
  }

  itembundlename = function_aa1699f78ccb3f3d(itembundle);

  if(function_57c30da0e62947f0(itembundlename, itembundle)) {
    assertmsg("<dev string:xda7>" + function_7a9533425bd9a67f(itembundle) + "<dev string:xb9d>");
    return;
  }

  droporigin = positioningresults.finalorigin;
  dropangles = positioningresults.finalangles;
  payload = positioningresults.payload;
  itemtype = function_16e8c106491eeaca(itembundle);
  callbacks = function_9f00d6361edd38ce(itemtype);
  spawneditems = [];

  if(isDefined(callbacks.funcs[#"spawnscriptable"])) {
    if(!isDefined(itembundle.scriptable)) {
      assertmsg("<dev string:xcf1>" + itembundle.ref + "<dev string:xdd5>");
      return;
    }

    assert(isscriptabledefined(itembundle.scriptable), "<dev string:xcf1>" + itembundle.ref + "<dev string:xe02>" + getxhashsourcename(itembundle.scriptable) + "<dev string:xe26>");
    spawneditems[spawneditems.size] = [[callbacks.funcs[#"spawnscriptable"]]](itembundle.scriptable, count, positioningresults, spawnoptions);
  } else {
    if(!isDefined(droporigin)) {
      assertmsg("<dev string:xe40>" + function_7a9533425bd9a67f(itembundle) + "<dev string:xe7f>");
      return;
    }

    if(isDefined(spawnoptions.var_7ab33df13f7d7e5e)) {
      var_268159224d6b20c3 = [#"hash_3fa904770c46e1ee", spawnoptions.var_7ab33df13f7d7e5e];
    }

    if(function_14876f2cf8d634b8(itembundle, spawnoptions) && (!isDefined(spawnoptions.payload) || spawnoptions.payload[0] != #"teamselect")) {
      if(isDefined(spawnoptions.var_4a4b419f66681601) && spawnoptions.var_4a4b419f66681601.size > 0) {
        players = spawnoptions.var_4a4b419f66681601;
      } else {
        players = level.players;
      }

      foreach(owningplayer in players) {
        if(!isDefined(owningplayer)) {
          continue;
        }

        if(level.commonitem.var_50bc13577ee45475) {
          n_offset = owningplayer getentitynumber() * 0.25;
          droporigin = (droporigin[0] + n_offset, droporigin[1], droporigin[2]);
        }

        var_7c170ceae0649b57 = [#"teamselect", owningplayer getentitynumber()];
        newitem = spawnscriptable(itembundle.perplayerscriptable, droporigin, dropangles, undefined, var_7c170ceae0649b57, payload, spawnoptions.payload, var_268159224d6b20c3);

        if(!isDefined(newitem)) {
          continue;
        }

        newitem function_7653c765b6c7b815();
        newitem enablescriptableplayeruse(owningplayer);
        newitem.var_7a65426f252841e7 = 1;
        newitem.owningplayer = owningplayer;
        spawneditems[spawneditems.size] = newitem;
      }
    } else {
      if(!isDefined(itembundle.scriptable)) {
        assertmsg("<dev string:xcf1>" + itembundle.ref + "<dev string:xdd5>");
        return;
      }

      assert(isscriptabledefined(itembundle.scriptable), "<dev string:xcf1>" + itembundle.ref + "<dev string:xe02>" + getxhashsourcename(itembundle.scriptable) + "<dev string:xe26>");
      spawneditems[spawneditems.size] = spawnscriptable(itembundle.scriptable, droporigin, dropangles, undefined, payload, spawnoptions.payload, var_268159224d6b20c3);
    }
  }

  foreach(item in spawneditems) {
    function_2e30c2536aeaae5(item, itembundle, count, spawnoptions, positioningresults);

    if(!spawnoptions.var_ec88f3792aec956a) {
      var_3dd170af86f07ade = isDefined(positioningresults.groundentity);
      function_7d863a723c43aa51(item, spawnoptions.weapon, positioningresults.finalorigin, positioningresults.finalangles, count, var_3dd170af86f07ade, level.commonitem.var_914563511f4d6f78, itembundlename);
    }
  }

  function_ac422ddbc7b48183(itembundle, positioningresults.finalorigin);

  if(spawneditems.size > 1) {
    return spawneditems;
  }

  if(spawneditems.size == 1) {
    return spawneditems[0];
  }
}

function function_bb26c604ef9bac9f(itembundlename, itemtype, spawnoptions, count, weaponobj) {
  if(!itembundlename) {
    assertmsg("<dev string:xbc8>" + getxhashsourcename(itembundlename));
    return;
  }

  if(!function_81b3ee2ff16cc3f0(spawnoptions)) {
    assertmsg("<dev string:xbf6>" + getxhashsourcename(itembundlename) + "<dev string:xc5d>");
    return;
  }

  itembundle = function_90c3e0c1fd55d6b6(itembundlename);

  if(!itembundle) {
    assertmsg("<dev string:xc64>" + itembundlename);
    return;
  }

  if(itemtype == #"weapon") {
    spawnoptions.weapon = weaponobj;
    spawnoptions.overridecount = count;
    spawnoptions.var_d515ff001fe9ed9c = 1;
    spawnoptions.var_90cdc5dbcd319e5d = 1;
  }

  spawnoptions.var_ec88f3792aec956a = 1;
  return function_61c2c0251e742ffd(itembundle, count, spawnoptions);
}

function function_48276d359493f0d4(item, var_2e80bd8758e422d9) {
  function_869d7676e359a627(item, var_2e80bd8758e422d9);
}

function private function_cd91a1f24bde432d(itembundle, spawnoptions) {
  var_5f3469f2a088fed5 = 1;

  if(function_14876f2cf8d634b8(itembundle, spawnoptions)) {
    if(isDefined(spawnoptions.var_4a4b419f66681601)) {
      var_5f3469f2a088fed5 = spawnoptions.var_4a4b419f66681601.size;
    } else {
      var_5f3469f2a088fed5 = level.players.size;
    }
  }

  return var_5f3469f2a088fed5;
}

function private function_57c30da0e62947f0(itembundlename, itembundle) {
  if(!isDefined(itembundlename)) {
    if(getdvarint(@ "hash_2d01773eb030f9f", 0)) {
      var_ffef3f1941ee7bc4 = function_ba684cbdb7194241(itembundle);
      script::function_789a02669a1a12e9(@ "hash_2d01773eb030f9f", "CommonItemERROR: A valid itemBundleName was not retrieved when spawning the item bundle containing [" + var_ffef3f1941ee7bc4 + " ]." + " This may be caused by a missing or incompletely set up consumable asset.");
    }

    return 1;
  }

  return function_99a3c189718cdd9e(itembundlename);
}

function private function_14876f2cf8d634b8(itembundle, spawnoptions) {
  return spawnoptions.var_c580c0e8b49f1fcc && (isDefined(spawnoptions.perplayerscriptable) || isDefined(itembundle.perplayerscriptable));
}

function private function_2e30c2536aeaae5(item, dropbundle, count, spawnoptions, positioningresults) {
  if(!isDefined(spawnoptions.var_f35b5b18b029c493) || spawnoptions.var_f35b5b18b029c493) {
    var_885e7724f049d850 = !spawnoptions.var_8d4f327170228364;

    if(isDefined(spawnoptions.var_885e7724f049d850)) {
      var_885e7724f049d850 = istrue(spawnoptions.var_885e7724f049d850);
    }

    item function_725abd79805e767e(var_885e7724f049d850, positioningresults.finalangles, positioningresults, spawnoptions.var_50e31f8c119ef961);
  }

  if(spawnoptions.var_9161cf0784b6951d && spawnoptions.var_8d4f327170228364) {
    if(item getscriptableparthasstate(item.type, #"visible_original_position")) {
      item setscriptablepartstate(item.type, #"visible_original_position");
    }
  } else if(!spawnoptions.var_8d4f327170228364) {
    if(level.var_4e991a74374e63c6) {
      debug::sphere(item.origin, 8, (0, 0, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
    }

    function_e2d70d809cb4e673(item, dropbundle, spawnoptions);

    if(level.var_4e991a74374e63c6) {
      debug::sphere(item.origin, 8, (1, 1, 1), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
    }
  }

  item.var_fd47e835523b473f = spawnoptions.var_fd47e835523b473f;

  if(!spawnoptions.var_fd47e835523b473f && !function_cc3e3f110bb67a46()) {
    var_80b1f8c4c54e54d7 = dropbundle.lifetime ?? 90;

    if(isDefined(spawnoptions.overridelifetime)) {
      var_80b1f8c4c54e54d7 = spawnoptions.overridelifetime;
      spawnoptions.overridelifetime = undefined;
    }

    item thread items_scriptable_waitandcleanup(var_80b1f8c4c54e54d7);
  }

  if(isDefined(count)) {
    item.count = int(count);
  }

  item.var_22cae40c41e63f97 = dropbundle.var_22cae40c41e63f97;
  itemtype = function_16e8c106491eeaca(dropbundle);

  if(!spawnoptions.critical && !spawnoptions.additionaldata.critical && !dropbundle.critical) {
    switch (level.commonitem.var_d9665d85ee830b4c) {
      case 0:
        scriptable_group::function_c40c50e09efedb23("common_items", item);
        break;
      case 1:
      case 2:
        if(itemtype == "weapon") {
          namespace_ced282d18572587a::function_b7b6ffa8483b3c0b("common_items_weapons", item);
        } else {
          namespace_ced282d18572587a::function_b7b6ffa8483b3c0b("common_items_nonweapons", item);
        }

        break;
      case 3:
      case 4:
        namespace_ced282d18572587a::function_b7b6ffa8483b3c0b("common_items", item);
        break;
      default:
        break;
    }
  } else {
    item.critical = 1;
  }

  if(spawnoptions.var_8bb8a5f40b911466) {
    item.var_8bb8a5f40b911466 = 1;
  }

  item.var_86e1dfe484f8411a = spawnoptions.var_86e1dfe484f8411a;
  item.originalowner = spawnoptions.originalowner;
  item.staged = spawnoptions.staged;
  var_ccf139b18af9acea = {
    #spawnoptions: spawnoptions, #angles: positioningresults.finalangles, #origin: positioningresults.finalorigin, #itembundle: dropbundle, #item: item
  };
  function_5a3b3bc996e8d5a5(#"hash_6fa1b7a8cddbe208", dropbundle.ref, var_ccf139b18af9acea);
  function_5a3b3bc996e8d5a5(#"hash_f7e6c86eafa2eab3", dropbundle.subtype, var_ccf139b18af9acea);
  function_5a3b3bc996e8d5a5(#"hash_d2b6e74af5f0f2a8", dropbundle.scriptable, var_ccf139b18af9acea);
  function_5a3b3bc996e8d5a5(#"hash_8a0270c421b2093f", itemtype, var_ccf139b18af9acea);
  function_5a3b3bc996e8d5a5(#"hash_9d2a33362cc3f972", #"*", var_ccf139b18af9acea);
  item.additionaldata = spawnoptions.additionaldata;
  item.var_6907b0f7d628ff8f = spawnoptions.var_6907b0f7d628ff8f;

  if(spawnoptions.spawningentity.team) {
    item.team = spawnoptions.spawningentity.team;
  }

  if(spawnoptions.spawningentity) {
    item.owner = spawnoptions.spawningentity;
  }

  var_c1dbf54946b63d26 = function_c6f3ef3dcb4c55c0(itemtype, #"hash_e8583c899ddff7b");

  if(isDefined(var_c1dbf54946b63d26)) {
    [[var_c1dbf54946b63d26]](self, item, dropbundle, spawnoptions);
  }
}

function private function_ac422ddbc7b48183(itembundle, dropposition) {
  if(!isDefined(itembundle.dropsfx)) {
    return;
  }

  if(isDefined(dropposition)) {
    playsoundatpos(dropposition + (0, 0, 12), itembundle.dropsfx);
    return;
  }

  self playSound(itembundle.dropsfx);
}

function private function_c3f293f2b1d70037(instance, note, param, var_64ffacba090c91be) {
  if(isDefined(instance)) {
    instance function_7653c765b6c7b815();

    if(isPlayer(instance.owningplayer)) {
      instance enablescriptableplayeruse(instance.owningplayer);
    }
  }
}

function function_53e85a5b17c16888(scriptablename) {
  if(isstring(scriptablename)) {
    scriptablename = getxhashasset(scriptablename);
  }

  return isDefined(level.commonitem.var_1a1b8354fa1e275c[scriptablename]);
}

function function_5cf4e552f9e871f1(itembundle) {
  if(function_3195adf8b9d5b2c6(itembundle) != "none") {
    return true;
  }

  if(isDefined(itembundle.inventoryslot) && itembundle.inventoryslot != "none") {
    return true;
  }

  return false;
}

function function_33a2c00e46263d99(item) {
  var_7237854e3be197ca = item.bundlename;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  name = common_item_database::function_ca9ca606e66b5911(item.type);

  if(isDefined(name)) {
    itemtype = function_3cba34a99d02cd9(name);

    if(isDefined(itemtype)) {
      var_13167f75caf12e04 = function_c6f3ef3dcb4c55c0(itemtype, #"bundlenamefromitem");

      if(isDefined(var_13167f75caf12e04)) {
        return [[var_13167f75caf12e04]](item, name);
      }
    }
  } else if(isDefined(item.var_6828becb300b1c44.itembundlename)) {
    name = item.var_6828becb300b1c44.itembundlename;
  }

  return name;
}

function function_6b8ff3d5f2688336(scriptable) {
  itembundlename = function_33a2c00e46263d99(scriptable);

  if(isDefined(itembundlename)) {
    return getscriptbundle(itembundlename);
  }
}

function function_80af1e9daffacc7d(scriptablename) {
  itembundlename = common_item_database::function_ca9ca606e66b5911(scriptablename);

  if(isDefined(itembundlename)) {
    return getscriptbundle(itembundlename);
  }
}

function function_e044c3e813daec3a(itembundle) {
  if(!isDefined(itembundle.ref)) {
    return common_item_database::function_ca9ca606e66b5911(itembundle.scriptable);
  }

  return common_item_database::function_a4f0a21951180013(itembundle.ref);
}

function function_aa1699f78ccb3f3d(itembundle) {
  typeref = function_16e8c106491eeaca(itembundle);
  callbacks = function_9f00d6361edd38ce(typeref);

  if(isDefined(callbacks.funcs[#"hash_88b286fbc68ce7b"])) {
    itembundlename = [[callbacks.funcs[#"hash_88b286fbc68ce7b"]]](itembundle);
  }

  if(!isDefined(itembundlename)) {
    itembundlename = function_e044c3e813daec3a(itembundle);
  }

  return itembundlename;
}

function function_7a9533425bd9a67f(itembundle) {
  return getxhashsourcename(function_e044c3e813daec3a(itembundle));

  return getxhashhexname(function_e044c3e813daec3a(itembundle));
}

function function_d43f27b1302f1c44(lootid) {
  return getxhashsourcename(common_item_database::function_db2360bc1c33f6f9(lootid));

  return getxhashhexname(common_item_database::function_db2360bc1c33f6f9(lootid));
}

function function_5fde8a32af74e598(scriptablename) {
  return getxhashsourcename(common_item_database::function_ca9ca606e66b5911(scriptablename));

  return getxhashhexname(common_item_database::function_ca9ca606e66b5911(scriptablename));
}

function function_1cb2d422222358b8(ref) {
  return getxhashsourcename(common_item_database::function_a4f0a21951180013(ref));

  return getxhashhexname(common_item_database::function_a4f0a21951180013(ref));
}

function function_ba684cbdb7194241(itembundle) {
  if(!isDefined(itembundle)) {
    return "(itemBundle is not defined)";
  }

  if(isDefined(itembundle.ref)) {
    var_ff046a143f84baa9 = getxhashhexname(getxhashasset(itembundle.ref));

    var_ff046a143f84baa9 = getxhashsourcename(itembundle.ref);
  }

  if(isDefined(itembundle.scriptable)) {
    var_24024da6a90a9fb = getxhashhexname(itembundle.scriptable);

    var_24024da6a90a9fb = getxhashsourcename(itembundle.scriptable);
  }

  if(isDefined(itembundle.lootitemtype)) {
    var_b43cb1e6501dd395 = getxhashhexname(itembundle.lootitemtype);

    var_b43cb1e6501dd395 = getxhashsourcename(itembundle.lootitemtype);
  }

  if(isDefined(itembundle.subtype)) {
    var_aa97512eafb8aa66 = getxhashhexname(getxhashasset(itembundle.subtype));

    var_aa97512eafb8aa66 = getxhashsourcename(itembundle.subtype);
  }

  if(isDefined(itembundle.titlestring)) {
    var_53a34f9a7097a31b = getxhashhexname(itembundle.titlestring);

    var_53a34f9a7097a31b = getxhashsourcename(itembundle.titlestring);
  }

  return " ref: " + (var_ff046a143f84baa9 ?? "UNDEFINED") + ", scriptable: " + (var_24024da6a90a9fb ?? "UNDEFINED") + ", lootItemType: " + (var_b43cb1e6501dd395 ?? "UNDEFINED") + ", subtype: " + (var_aa97512eafb8aa66 ?? "UNDEFINED") + ", titlestring: " + (var_53a34f9a7097a31b ?? "UNDEFINED");
}

function items_getscriptablefromlootid(lootid) {
  itemdef = function_922f9c424b5c2410(lootid);

  if(!isDefined(itemdef)) {
    assertmsg("<dev string:xea6>" + lootid);
    return;
  }

  return itemdef.var_7a19c7ed80811f90;
}

function function_105527001e21028d(lootid) {
  if(!isDefined(lootid) || lootid == 0) {
    return;
  }

  lootinfo = getlootiteminfofromid(lootid);
  return lootinfo.itemref;
}

function function_b202b16941992cca(lootid, var_780e89e1a687c6) {
  if(lootid == 0) {
    return;
  }

  if(!isint(lootid)) {
    assertmsg("<dev string:xee1>" + (lootid ?? "<dev string:x29d>") + "<dev string:xf11>");
    return;
  }

  itembundlename = common_item_database::function_db2360bc1c33f6f9(lootid);

  if(!isDefined(itembundlename)) {
    lootinfo = getlootiteminfofromid(lootid);

    if(isDefined(lootinfo.itemref)) {
      assertmsg("<dev string:xf3c>" + lootid + "<dev string:xf86>" + "<dev string:xf9b>" + lootinfo.itemref + "<dev string:x17c>" + "<dev string:xfcf>" + "<dev string:x103f>");
      return;
    }

    assertmsg("<dev string:x1080>" + lootid + "<dev string:x8b3>");

    return;
  }

  if(var_780e89e1a687c6 && var_780e89e1a687c6.size) {
    itembundle = getscriptbundlefieldvalues(itembundlename, var_780e89e1a687c6);
  } else {
    itembundle = getscriptbundle(itembundlename);
  }

  if(!itembundle) {
    assertmsg("<dev string:x10d0>" + getxhashsourcename(itembundlename) + "<dev string:x17c>");
    return;
  }

  return itembundle;
}

function function_f107d23d5275a951(scriptablename, itemtype) {
  if(!isDefined(scriptablename) || !isDefined(itemtype) || !common_item_database::function_9eeb5b816d2c20c0(scriptablename)) {
    return false;
  }

  var_5ea0dae7fd8d9dd5 = function_9621774ab5ce6f82(scriptablename);
  return var_5ea0dae7fd8d9dd5 == itemtype;
}

function function_f8d1af7ca2a38061(itembundle) {
  typeref = function_16e8c106491eeaca(itembundle);
  callbacks = function_9f00d6361edd38ce(typeref);

  if(isDefined(callbacks.funcs[#"hash_3459376aa4403b66"])) {
    var_7237854e3be197ca = [[callbacks.funcs[#"hash_3459376aa4403b66"]]](itembundle);

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  return itembundle.maxcount ?? 0;
}

function function_b4f0ead21220e631(typeref, itemref) {
  return self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[itemref] ?? self.var_e2c0a1247ab3f471.var_9f469e8d2bc259d[typeref] ?? 0;
}

function function_38334193bd9b5956(itembundle) {
  typeref = function_16e8c106491eeaca(itembundle);
  callbacks = function_9f00d6361edd38ce(typeref);

  if(isDefined(callbacks.funcs[#"hash_3459376aa4403b66"])) {
    var_7237854e3be197ca = [[callbacks.funcs[#"hash_3459376aa4403b66"]]](itembundle);

    if(isDefined(var_7237854e3be197ca)) {
      return var_7237854e3be197ca;
    }
  }

  if(itembundle.var_2b0a27d4be7d298b) {
    return 4294967295;
  }

  additionalmaxcount = function_b4f0ead21220e631(typeref, itembundle.ref);

  if(itembundle.var_4c378a31417eaf3d) {
    return (itembundle.var_2d4a8aa1a1c36b31 + additionalmaxcount);
  }

  return itembundle.maxcount + additionalmaxcount;
}

function function_5f3f8e423378acd6(itembundle, typeref = function_16e8c106491eeaca(itembundle)) {
  callbacks = function_9f00d6361edd38ce(typeref);
  additionalmaxcount = function_b4f0ead21220e631(typeref, itembundle.ref);

  if(isDefined(callbacks.funcs[#"hash_3459376aa4403b66"])) {
    maxcount = [[callbacks.funcs[#"hash_3459376aa4403b66"]]](itembundle);

    if(isDefined(maxcount)) {
      return (maxcount + additionalmaxcount);
    }
  }

  if(itembundle.var_4c378a31417eaf3d) {
    if(isDefined(self.perks["specialty_extraoffhandammo"]) && (typeref == "lethal" || typeref == "tactical")) {
      return (itembundle.var_f96b9b6aff0b335f + additionalmaxcount);
    }

    return (itembundle.var_b7386e49348ae6a3 + additionalmaxcount);
  }

  return itembundle.maxcount + additionalmaxcount;
}

function function_cb980b90c836804e(scriptablename) {
  if(!isDefined(scriptablename)) {
    return;
  }

  itemdef = function_526c97ebc6cff445(scriptablename);

  if(!isDefined(itemdef) || !isDefined(itemdef.lootid)) {
    assertmsg("<dev string:x110e>" + scriptablename);
    return;
  }

  return itemdef.lootid;
}

function function_cf68ad18114498b2(ref) {
  itembundlename = common_item_database::function_a4f0a21951180013(ref);

  if(!isDefined(itembundlename)) {
    return;
  }

  return getscriptbundle(itembundlename);
}

function function_90c3e0c1fd55d6b6(name) {
  return getscriptbundle(name);
}

function function_70d4affb770e8103(ref) {
  itembundle = function_cf68ad18114498b2(ref);
  return itembundle.scriptable;
}

function function_b141c38a6a6342d6(name) {
  return getscriptbundlefieldvalue(name, #"scriptable");
}

function function_7e69acc1ffc5adc0(bundlename) {
  return !getscriptbundlefieldvalue(bundlename, #"nonstackable");
}

function function_651cfd00ce6c6838(bundlename) {
  return getscriptbundlefieldvalue(bundlename, #"hash_5e9f77826fd5c3aa");
}

function function_3a717102e34c1748(item) {
  return function_7e69acc1ffc5adc0(common_item_database::function_ca9ca606e66b5911(item));
}

function function_526c97ebc6cff445(scriptablename) {
  if(!isDefined(scriptablename)) {
    return;
  }

  if(isstring(scriptablename)) {
    scriptablename = getxhashasset(scriptablename);
  }

  return function_e541406a40e5a1df(scriptablename);
}

function function_9deb822f286163b1(lootid) {
  if(!lootid) {
    return "generic";
  }

  bundle = function_b202b16941992cca(lootid, [#"lootitemtype"]);
  return function_16e8c106491eeaca(bundle);
}

function function_16e8c106491eeaca(itembundle) {
  if(!isDefined(itembundle.lootitemtype)) {
    return "generic";
  }

  return getscriptbundlefieldvalue(itembundle.lootitemtype, "typeRef") ?? "generic";
}

function function_3cba34a99d02cd9(itembundlename) {
  return function_16e8c106491eeaca(getscriptbundlefieldvalues(itembundlename, [#"lootitemtype"]));
}

function function_9621774ab5ce6f82(scriptablename) {
  itemdef = function_526c97ebc6cff445(scriptablename);
  return itemdef.type ?? "generic";
}

function function_c973dc1cb0ad3375(itembundle) {
  if(!isDefined(itembundle.lootitemtype)) {
    return;
  }

  return getscriptbundlefieldvalue(itembundle.lootitemtype, "lootIDtype");
}

function function_3195adf8b9d5b2c6(itembundle) {
  return itembundle.inventorytype ?? "none";
}

function function_5cfa00ddd006df3(listref, index) {
  if(!isDefined(level.gametypebundle.itemspawnlistrefs) || level.gametypebundle.itemspawnlistrefs.size == 0) {
    return;
  }

  foreach(entry in level.gametypebundle.itemspawnlistrefs) {
    if(entry.ref == listref) {
      itemlist = getscriptbundlefieldvalues(entry.list, [#"itementries"]);
      return itemlist.itementries[index];
    }
  }
}

function function_62da977131eeed4a(listref) {
  if(!isDefined(level.gametypebundle.itemspawnlistrefs) || level.gametypebundle.itemspawnlistrefs.size == 0) {
    return;
  }

  foreach(entry in level.gametypebundle.itemspawnlistrefs) {
    if(entry.ref == listref) {
      return getscriptbundle(entry.list);
    }
  }
}

function function_3c24841536dc783e(listref) {
  if(!isDefined(level.gametypebundle.itemspawnlistrefs) || level.gametypebundle.itemspawnlistrefs.size == 0) {
    return;
  }

  foreach(entry in level.gametypebundle.itemspawnlistrefs) {
    if(entry.ref == listref) {
      return entry.list;
    }
  }
}

function function_4af7d245e50939e7(listref, itembundle) {
  if(!isDefined(level.gametypebundle.itemspawnlistrefs) || level.gametypebundle.itemspawnlistrefs.size == 0) {
    return;
  }

  foreach(entry in level.gametypebundle.itemspawnlistrefs) {
    if(entry.ref == listref) {
      itemlist = getscriptbundlefieldvalues(entry.list, [#"itementries"]);

      foreach(index, entry in itemlist.itementries) {
        itembundlename = getxhashasset(entry.itemspawnentry);
        var_1d6041e14aeb1bd9 = getscriptbundlefieldvalues(itembundlename, [#"lootitemtype", #"ref"]);

        if(var_1d6041e14aeb1bd9.ref === itembundle.ref) {
          return index;
        }
      }
    }
  }
}

function function_b297a2bfcaccc713(var_a88c7cb6266e7633) {
  return level.commonitem.var_1df326001ae22d9f[var_a88c7cb6266e7633];
}

function function_b7eae989f62fad46(itembundle, quantity) {
  if(!isDefined(level.commonitem.raritydefs)) {
    return;
  }

  itemrarity = itembundle.rarity ?? 0;
  typeref = function_16e8c106491eeaca(itembundle);

  if(typeref == "weapon" && isDefined(quantity)) {
    itemrarity = function_970735d3001edb67(quantity);
  }

  return level.commonitem.raritydefs[itemrarity];
}

function function_8fb8bfe0d9780c2e(bundlename) {
  return getscriptbundlefieldvalue(bundlename, #"subtype");
}

function function_e70f64f8d4664b9e(player, item, count, tobackpack, itembundle, itembundlename, autouse) {
  if(item.fromground || isDefined(item.fromgroup) && !common_inventory_groups::function_bdd40ff62071d8a0(item.fromgroup)) {
    params = spawnStruct();
    params.item = item;
    params.player = player;
    params.fromground = item.fromground;
    params.cache = item.cache;
    params.fromgroup = item.fromgroup;
    params.quantity = count;

    if(!isDefined(itembundlename)) {
      itembundlename = function_33a2c00e46263d99(item);
    }

    if(!isDefined(itembundle)) {
      itembundle = getscriptbundle(itembundlename);
    }

    params.itembundlename = itembundlename;
    params.itembundle = itembundle;
    params.tobackpack = tobackpack;
    params.autouse = autouse;
    player callback::callback(#"player_item_pickup", params);

    if(!isDefined(itembundle) && level.commonitem.var_b19011d4f497fae7) {
      itemtype = isxhash(item.type) ? getxhashhexname(item.type) : isxhashasset(item.type) ? "xhash asset item type" : item.type ?? "none";
      script::function_2e2007575f92910d("undefined itemBundle. itemType: " + itemtype + ". count: " + (count ?? -1) + ". Player: " + (player getplayerunoid() ?? "") + ". toBackpack: " + (tobackpack ?? -1));
    }
  }
}

function function_269312c5169813e5(omnvarname, value) {
  var_fe110b0e190ead5a = getomnvarrange(omnvarname);

  if(var_fe110b0e190ead5a) {
    return (value >= var_fe110b0e190ead5a[0] && value <= var_fe110b0e190ead5a[1]);
  }

  return true;
}

function function_82b75f5bfa85d5b(item, player) {
  var_8206812b0ae6e37 = 0;
  newitembundlename = function_33a2c00e46263d99(item);

  if(!isDefined(newitembundlename)) {
    return var_8206812b0ae6e37;
  }

  newitembundle = getscriptbundle(newitembundlename);
  itemtype = function_16e8c106491eeaca(newitembundle);
  callbacks = function_9f00d6361edd38ce(itemtype, 0);

  if(!isDefined(callbacks) || !isDefined(callbacks.funcs) || !isDefined(callbacks.funcs[#"hash_7e229a719d57bfe1"])) {
    return var_8206812b0ae6e37;
  }

  var_c6a3e4c65520b714 = player[[callbacks.funcs[#"hash_7e229a719d57bfe1"]]](newitembundle, item, 1, 1);

  if(var_c6a3e4c65520b714) {
    var_8206812b0ae6e37 = 1;
  }

  return var_8206812b0ae6e37;
}

function function_f77c7eedea4fc99f(var_5d98b35d3208c27f, var_28f3b0478555038f) {
  level.commonitem.var_60b382bc384e5620[var_5d98b35d3208c27f] = var_28f3b0478555038f;
}

function function_6de05583881c7e60(var_5d98b35d3208c27f) {
  level.commonitem.var_60b382bc384e5620[var_5d98b35d3208c27f] = undefined;
}

function private function_a7a6e939a31e46b4(var_5d98b35d3208c27f) {
  return isDefined(level.commonitem.var_60b382bc384e5620[var_5d98b35d3208c27f]);
}

function private function_7a9d74e5e45d2d10(var_5d98b35d3208c27f) {
  var_7237854e3be197ca = level.commonitem.var_60b382bc384e5620[var_5d98b35d3208c27f];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  return var_5d98b35d3208c27f;
}

function function_d4c3b44cc8cb33d1(player, item, itembundle, itemtype, autouse = 0) {
  return level callback::response(2, #"hash_4239cc94bed9cb5c", {
    #autouse: autouse, #itemtype: itemtype, #itembundle: itembundle, #item: item, #player: player
  });
}

function function_38df6d1d823e03b3(item, part, state, player, autouse) {
  itembundlename = undefined;
  itembundle = undefined;
  itemtype = undefined;

  if(!isDefined(item.type) || !common_item_database::function_9eeb5b816d2c20c0(item.type) || item.disable) {
    return [0, itembundlename, itembundle, itemtype];
  }

  itembundlename = function_33a2c00e46263d99(item);

  if(!isDefined(itembundlename)) {
    assertmsg("<dev string:x115b>" + getxhashsourcename(item.type) + "<dev string:x117e>");
    return [0, itembundlename, itembundle, itemtype];
  }

  itembundle = getscriptbundle(itembundlename);

  if(!isDefined(itembundle)) {
    assertmsg("<dev string:x11b1>" + getxhashsourcename(itembundlename) + "<dev string:x11d9>" + getxhashsourcename(item.type) + "<dev string:x17c>");
    return [0, itembundlename, itembundle, itemtype];
  }

  itemtype = function_16e8c106491eeaca(itembundle);

  if(!function_498ad287e390e8bc(itemtype) || !function_ed1cb2c7c4fe57cc(itemtype)) {
    if(function_ed1cb2c7c4fe57cc(itemtype)) {
      assertmsg("<dev string:x1205>" + getxhashsourcename(itembundlename) + "<dev string:x121d>" + itemtype + "<dev string:x17c>");
    }

    return [0, itembundlename, itembundle, itemtype];
  }

  if(autouse) {
    if(item.var_35de80c7b58c9a95 || !function_8c20f7b0f2737794(itembundle, player)) {
      return [0, itembundlename, itembundle, itemtype];
    }

    time = gettime();

    if(player.var_c587348832866568 > time) {
      return [0, itembundlename, itembundle, itemtype];
    }

    playernum = player.clientid;

    if(isDefined(item.var_856a1dbbb3cb703a) && item.var_856a1dbbb3cb703a[playernum] > time) {
      return [0, itembundlename, itembundle, itemtype];
    }
  }

  if(player::isinlaststand(player) && !itembundle.canpickupinlaststand) {
    return [0, itembundlename, itembundle, itemtype];
  }

  if(!function_d4c3b44cc8cb33d1(player, item, itembundle, itemtype, autouse)) {
    return [0, itembundlename, itembundle, itemtype];
  }

  callbacks = function_9f00d6361edd38ce(itemtype);

  if(isDefined(callbacks.funcs[#"hash_81f5492dbb4688f"])) {
    caninteract = player[[callbacks.funcs[#"hash_81f5492dbb4688f"]]]({
      #itembundlename: itembundlename, #item: item, #itembundle: itembundle
    });
  } else {
    caninteract = player function_a35b39392c23339f({
      #weaponobj: item.weaponobj, #itembundlename: itembundlename
    });
  }

  if(!caninteract || !player val::get("item_pickup")) {
    if(!autouse || !player val::get("item_pickup")) {
      return [0, itembundlename, itembundle, itemtype];
    }
  }

  return [1, itembundlename, itembundle, itemtype];
}

function function_366a8b5ccb4106f1(item, part, state, player) {
  if(!item getscriptableisloot()) {
    return true;
  }

  [var_b9afd546643c3860, itembundlename, itembundle, itemtype] = function_38df6d1d823e03b3(item, part, state, player, 0);
  return var_b9afd546643c3860 || isDefined(itemtype) && !function_498ad287e390e8bc(itemtype);
}

function function_22b9c8f7c5be4264(item, part, state, player, autouse, usestring) {
  [var_b9afd546643c3860, itembundlename, itembundle, itemtype] = function_38df6d1d823e03b3(item, part, state, player, autouse);

  if(!var_b9afd546643c3860) {
    if(!autouse) {
      player function_eddf962212836a3e(itembundle, 0);
    }

    return 0;
  }

  item.fromground = 1;
  var_395fa3a95ec9b995 = undefined;

  if(level.gametypebundle.var_56e485b1fa6b8ea4) {
    var_b6938e1e3d520d7f = player function_96119bed8ab4c5d9(item, autouse, level.gametypebundle.var_5f1b2834ae905122);
    var_395fa3a95ec9b995 = var_b6938e1e3d520d7f > 0;
  } else {
    if(player function_e00e74d334622919()) {
      var_3cd869bfbe085078 = player[[player.var_a9e7731cb5155812]](item);
    } else {
      var_3cd869bfbe085078 = player function_2b5e2ff57d5f392(item, autouse, 1);
    }

    var_6e2e2e14f5e04d91 = 0;

    if(!var_3cd869bfbe085078 && (!autouse || itembundle.var_b30083978786aac7) && itemtype != "weapon") {
      var_6e2e2e14f5e04d91 = player common_inventory::function_7995ab7f567ba9d3(item, autouse, 1, level.gametypebundle.var_5f1b2834ae905122);
    }

    var_395fa3a95ec9b995 = var_3cd869bfbe085078 || var_6e2e2e14f5e04d91;

    switch (itemtype ?? "") {
      case #"hash_2acb6b11468fd311":
      case #"hash_5ed0b523d5733ef9":
      case #"hash_dc0a55772fe305c5":
      case #"hash_fb54a7157b952658":
        break;
      default:
        if(var_395fa3a95ec9b995) {
          player function_eddf962212836a3e(itembundle, 1);
        } else if(!autouse && (!isDefined(player.var_50f741a14f09a6) || !player.var_50f741a14f09a6.var_6e5229c10873d74a)) {
          player function_eddf962212836a3e(itembundle, 0);
        }

        break;
    }
  }

  if(var_395fa3a95ec9b995) {
    player.var_c587348832866568 = int(gettime() + utility::function_4b74c15943231980(0.05));
  }

  if(!autouse && var_395fa3a95ec9b995) {
    thread function_e8dfe5e68a7a03b4(player, itembundle);
  }

  return var_395fa3a95ec9b995;
}

function private function_44134924205e3002(item, itembundlename, itembundle, autouse) {
  usedquantity = undefined;
  var_6bbe1e5bccb9d7dd = function_3f39e7be347cf7e1(itembundle, item, undefined, autouse);
  itemtype = function_16e8c106491eeaca(itembundle);
  callbacks = function_9f00d6361edd38ce(itemtype);
  assert(isDefined(var_6bbe1e5bccb9d7dd), "<dev string:x124d>" + getxhashsourcename(itembundlename) + "<dev string:x17c>");
  remainderquantity = var_6bbe1e5bccb9d7dd;

  if(isarray(remainderquantity) && isint(remainderquantity[0])) {
    if(remainderquantity.size > 1 && isint(remainderquantity[1])) {
      usedquantity = remainderquantity[1];
    }

    remainderquantity = remainderquantity[0];
  }

  if(!isDefined(remainderquantity)) {
    remainderquantity = 0;

    var_82d30fc34f032b9e = isDefined(itembundlename) ? getxhashsourcename(itembundlename) : undefined;
    var_d7506bf997c73ff5 = getxhashsourcename(item.type);

    var_b59d0aaec172cab5 = "";

    if(itemtype == "weapon") {
      var_b59d0aaec172cab5 = "\nThe weapon item details are:" + "\nbasename [" + (isDefined(item.weaponobj) ? item.weaponobj.basename : "weaponobj UNDEFINED") + "] " + "\ncustomweaponname [" + (item.customweaponname ?? "weaponobj UNDEFINED") + "] " + "\nnum attachments [" + (isDefined(item.weaponobj) ? item.weaponobj.var_f6f9f66e9b50d71c.size : "weaponobj UNDEFINED") + "] " + "\nPAP level [" + (item.var_951c89546ec50477 ?? "UNDEFINED") + "] " + "\nRarity index [" + (isDefined(item.var_6828becb300b1c44) && isDefined(item.var_6828becb300b1c44.rarity) ? item.var_6828becb300b1c44.rarity : "UNDEFINED") + "] ";
    }

    if(isDefined(var_82d30fc34f032b9e) || isDefined(var_d7506bf997c73ff5) || isstring(item.type) || var_b59d0aaec172cab5 != "") {
      script::demoforcesre("[Items_UseItemScriptable] undefined remainderQuantity for item [" + (var_82d30fc34f032b9e ?? "UNDEFINED") + "] when using item scriptable " + (var_d7506bf997c73ff5 ?? (isstring(item.type) ? item.type : "UNDEFINED")) + var_b59d0aaec172cab5);
    }
  }

  if(!isDefined(usedquantity) && isDefined(item.count)) {
    usedquantity = item.count - remainderquantity;
  }

  var_d1fb70b91b28fd8d = function_44eacd480abb5b94(usedquantity);

  if(var_d1fb70b91b28fd8d > 0 || isDefined(callbacks.funcs[#"hash_57438abc2841dfec"]) && self[[callbacks.funcs[#"hash_57438abc2841dfec"]]](item, var_6bbe1e5bccb9d7dd)) {
    function_e70f64f8d4664b9e(self, item, var_d1fb70b91b28fd8d, 0, itembundle, itembundlename, autouse);

    if(itembundle.deleteremainder) {
      remainderquantity = 0;
    }
  }

  if(!remainderquantity && isDefined(item.type)) {
    self notify(#"self_pickedupitem", getxhashasset(item.type));
    item.pickedup = 1;
    item.var_b937cae682170532 = self;
  }

  var_966520f2acbff500 = var_d1fb70b91b28fd8d <= 0;
  function_6b392f3e5fc53c0d(item, itembundle, remainderquantity, var_966520f2acbff500);
  return usedquantity;
}

function private function_34b10e179e59aabd(lifetime) {
  if(!getdvarint(@ "hash_691b5207342d5801", 0)) {
    return;
  }

  self endon(#"death");
  remain = lifetime;

  while(remain > 0) {
    color = (1, 1, 1);
    alpha = 1;
    scale = 0.4;
    duration = 1;
    debug::print3d(self, string(remain), color, duration, "<dev string:x1283>", "<dev string:x1283>", alpha, scale, 20);
    wait duration;
    remain -= duration;
  }
}

function items_scriptable_waitandcleanup(waitseconds) {
  self notify(#"hash_3ae3c300e1469d62");
  self endon(#"hash_3ae3c300e1469d62");
  self endon(#"death");

  overridelifetime = getdvarint(@ "hash_4fa90c2ce3766d92", 0);

  if(overridelifetime < 0) {
    return;
  }

  if(overridelifetime) {
    waitseconds = overridelifetime;
  }

  thread function_34b10e179e59aabd(waitseconds);

  wait waitseconds;
  thread function_869d7676e359a627(self, 1);
}

function function_869d7676e359a627(item, var_2e80bd8758e422d9) {
  if(!isDefined(item)) {
    return;
  }

  if(item.fromcache) {
    item.count = 0;
    return;
  }

  if(item.var_8bb8a5f40b911466) {
    return;
  }

  function_76f4f6a7c9d8694e(item);

  if(isDefined(item.var_ab2694e44d39e483)) {
    switch (level.commonitem.var_d9665d85ee830b4c) {
      case 0:
      case 3:
      case 4:
        scriptable_group::function_3359d6f82b103a4e("common_items", item);
        break;
      case 1:
      case 2:
        itemtype = function_9621774ab5ce6f82(item.type);

        if(itemtype == "weapon") {
          scriptable_group::function_3359d6f82b103a4e("common_items_weapons", item);
        } else {
          scriptable_group::function_3359d6f82b103a4e("common_items_nonweapons", item);
        }

        break;
      default:
        break;
    }
  }

  if(isstruct(item)) {
    item notify(#"death");
    return;
  }

  if(isent(item)) {
    item delete();
    return;
  }

  item calloutmarkerping::function_608710c894185549();
  item notify(#"death");
  params = spawnStruct();
  params.item = item;
  params.var_2e80bd8758e422d9 = var_2e80bd8758e422d9;
  level callback::callback("on_item_cleanup", params);

  if(item getscriptableisreserved() && !item.entity) {
    item freescriptable();
    return;
  }

  if(item getscriptableparthasstate(item.type, "hidden")) {
    item setscriptablepartstate(item.type, "hidden");
  }
}

function function_e2d70d809cb4e673(item, itembundle, spawnoptions) {
  if(!(isDefined(item) && isDefined(itembundle) && isDefined(spawnoptions))) {
    return;
  }

  droppedstate = #"dropped";

  if(isDefined(level.commonitem.raritydefs) && !spawnoptions.var_7a3bb21eb7f88248) {
    rarity = spawnoptions.rarity ?? itembundle.rarity ?? 0;
    raritydef = level.commonitem.raritydefs[rarity];

    if(isDefined(raritydef.var_dfcca2c5d029effe)) {
      droppedstate = raritydef.var_dfcca2c5d029effe;
    }
  }

  if(isDefined(spawnoptions.var_cf4938fb18f3fb7d)) {
    droppedstate = spawnoptions.var_cf4938fb18f3fb7d;
  }

  if(!item getscriptableparthasstate(item.type, droppedstate)) {
    println("<dev string:x1289>" + getxhashsourcename(item.type) + "<dev string:x12bb>" + getxhashsourcename(droppedstate));
    droppedstate = #"dropped";
  }

  item setscriptablepartstate(item.type, droppedstate);
}

function function_45c338c4003d5f13(scriptable, itemsdropped) {
  scriptable.itemsdropped = itemsdropped;

  if(bots_util::function_deef484b5b3a3977() && (scriptable isscriptable() || scriptable isscriptableinstance())) {
    function_4184f06d14069672(scriptable, isDefined(itemsdropped));
  }
}

function function_85051688452b7927(scriptable, inuse) {
  scriptable.inuse = inuse;

  if(bots_util::function_deef484b5b3a3977()) {
    function_db5395dadc9479f3(scriptable, istrue(inuse));
  }
}

function cleanup_all_items() {
  items = scriptable_group::function_dbae202082772159("common_items");

  foreach(item in items) {
    if(isDefined(item)) {
      throttle::function_793863e476bf1524(level.commonitem.var_a70b53f4c21b292f);
      level thread function_869d7676e359a627(item);
    }
  }
}

function function_725abd79805e767e(var_885e7724f049d850, dropangles, positioningresults, var_9afac63c9177fa45) {
  if(!isDefined(self) || self.var_60f0069bbde03d4a) {
    return;
  }

  if(!isDefined(self.origin)) {
    assertmsg("<dev string:x12db>" + (self.type ?? "<dev string:xae9>") + "<dev string:x1342>");
    return;
  }

  groundent = positioningresults.groundentity;
  worldorigin = self.origin;

  if(!groundent) {
    contents = trace::create_contents(0, 1, 0, 0, 0, 1, 1, 0, 0);
    ignorelist = [];
    caststart = self.origin + (0, 0, 50);
    castend = caststart + (0, 0, -200);
    traceresult = trace::ray_trace(caststart, castend, ignorelist, contents);
    groundent = traceresult["entity"];
    worldorigin = traceresult["position"];
  }

  if(groundent) {
    if(groundent vehicle::is_vehicle() && vehicle::has_data(groundent vehicle::get_ref())) {
      var_bce6fcd80a1059db = utility::callsharedfunc(#"vehicle", #"hash_66a6ed24403ac03c", groundent vehicle::get_ref());

      if(!var_bce6fcd80a1059db && level.var_eca35f80c78570e0 && !utility::function_c88d082fda96f51b(groundent)) {
        return;
      }

      if(var_9afac63c9177fa45 && !function_19e5b92df49a461d(groundent)) {
        println("<dev string:x1359>");
        return;
      }

      data = vehicle::get_data(groundent vehicle::get_ref());

      if(data.interact.var_2ddf21ea17462be4 || data.interact.var_decd8eab2bb412) {
        println("<dev string:x1359>");
        return;
      }
    }

    if(groundent ismovingplatform()) {
      localorigin = rotatevectorinverted(worldorigin - groundent.origin, groundent.angles);
      localangles = combineangles(invertangles(groundent.angles), var_885e7724f049d850 ? dropangles : (0, self.angles[1], 0));

      if(isDefined(self.linkedparent)) {
        self.linkedparent linkTo(groundent, "", localorigin, localangles);
        return;
      }

      utility::scriptable_setparententity(groundent, localorigin, localangles);
    }
  }
}

function function_e8dfe5e68a7a03b4(player, itembundle) {
  player notify(#"hash_cffd9fae9275cf5f");
  player endon(#"hash_cffd9fae9275cf5f");
  player endon(#"death");
  player endon(#"disconnect");

  if(!isDefined(player) || function_b8dd45a987a4325e(itembundle) || !function_9af4a186249f7df1(player)) {
    return;
  }

  function_ca1fd5f697b3b46(player, level.gametypebundle.pickupgestureweapon, level.gametypebundle.var_10688c489d4665d8);
  function_526207a10c8237ab(player, level.gametypebundle.pickupgestureweapon, level.gametypebundle.var_10688c489d4665d8);
}

function function_b8dd45a987a4325e(itembundle) {
  if(!(isDefined(level.gametypebundle.pickupgestureweapon) && isDefined(level.gametypebundle.var_10688c489d4665d8))) {
    return 1;
  }

  return itembundle.var_c71ca41268e0a28b;
}

function function_9af4a186249f7df1(player) {
  heldoffhand = player weapon::getgrenadeinpullback();

  if(isDefined(heldoffhand) && !isnullweapon(heldoffhand)) {
    return false;
  }

  if(player isswitchingweapon() || player isreloading() || player ismantling() || player isthrowinggrenade() || player israisingweapon() || player ismeleeing() || player isthrowingbackgrenade() || player player::isplayerads() || player.insertingarmorplate) {
    return false;
  }

  return !isnullweapon(player getcurrentweapon());
}

function function_ca1fd5f697b3b46(player, weaponref, animref) {
  weapobj = makeweapon(weaponref);

  if(player hasweapon(weapobj)) {
    if(player isgestureplaying(animref)) {
      player stopgestureviewmodel(animref, 0, 1);
    }

    player takeweapon(weapobj);
    waitframe();
  }
}

function function_526207a10c8237ab(player, weaponref, animref) {
  player endon(#"death_or_disconnect");
  weapobj = makeweapon(weaponref);
  result = player weapon_utility::giveandfireoffhandreliable(weapobj);

  if(result) {
    wait player getgestureanimlength(animref);
  }

  if(player hasweapon(weapobj)) {
    player takeweapon(weapobj);
  }
}

function function_2e0436a8625e3515(itembundle, itemcount, itemdata, stow = 0, var_8ec9bd311c662237, var_8e2a9de76678811f, autouse) {
  lootid = itemdata.lootid ?? function_779887309ec71dfe(itembundle);
  var_c10d8005002fb98d = 0;
  var_c7d9f66778e8e363 = 0;
  var_9318a6a0e3d714aa = 0;
  var_524c6222c8ac5f8c = 0;
  var_326df368f9f4a9d5 = 0;
  typestring = function_16e8c106491eeaca(itembundle);
  fromcache = istrue(itemdata.fromcache);
  fromriftreward = istrue(itemdata.fromriftreward);
  critical = istrue(itemdata.critical);

  if(stow) {
    var_c7d9f66778e8e363 = lootid;
  } else {
    var_9318a6a0e3d714aa = lootid;
  }

  function_bcf1c4a4473d9e79(var_c10d8005002fb98d, var_c7d9f66778e8e363, var_9318a6a0e3d714aa, var_524c6222c8ac5f8c, var_326df368f9f4a9d5, typestring, fromcache, fromriftreward, itemdata.type, itemdata.origin, itemcount, undefined, critical, itemdata.owner, itemdata.staged, itemdata.var_6907b0f7d628ff8f);

  if(!var_8ec9bd311c662237) {
    function_eddf962212836a3e(itembundle, 1);
  }

  if(!itembundle.var_fbb504183990fc9f && !var_8e2a9de76678811f && !(itembundle.var_b872d29a8cf979c7 && autouse) && !itemdata.var_fbb504183990fc9f) {
    thread function_29cda7adf128f6fb(itembundle, itemcount, itemdata);
  }

  if(isDefined(itembundle.scoreevent)) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(itembundle.scoreevent);
  }

  if(itembundle.subtype == "quest") {
    var_424a26fb1dedfefc = function_c6f3ef3dcb4c55c0(itembundle.subtype, #"hash_f2486ea3c2669567");

    if(isDefined(var_424a26fb1dedfefc)) {
      self[[var_424a26fb1dedfefc]](itembundle, lootid);
    }
  }
}

function private function_8425760df24db4d9(params) {
  if(!(isDefined(params.player) && isDefined(params.pingindex) && isDefined(params.obj.type))) {
    return;
  }

  if(params.obj isscriptableinstance() && common_item_database::function_9eeb5b816d2c20c0(params.obj.type)) {
    if(params.obj.var_7a65426f252841e7) {
      params.player calloutmarkerping_hide(params.pingindex);
      params.player calloutmarkerping_show(params.pingindex, params.player);
    }
  }
}

function function_bcf1c4a4473d9e79(var_c10d8005002fb98d, var_c7d9f66778e8e363, var_9318a6a0e3d714aa, var_524c6222c8ac5f8c, var_326df368f9f4a9d5, typestring, fromcache, fromriftreward, itemname, itemorigin, itemcount, itemcost, critical, owner, staged, source) {
  if(!isDefined(itemorigin)) {
    return;
  }

  player = self;

  if(var_c10d8005002fb98d > 0 && !isDefined(owner)) {
    owner = player;
  }

  var_5ac0ed4708b2b186 = isPlayer(owner) ? owner getplayerunoid() : "-1";

  if(function_97de808fe549b3b7()) {
    player function_ad05aed95a44741e(-7994121687702711924, [22: source ?? "", 21: staged ?? 0, 20: var_5ac0ed4708b2b186, 19: critical ?? 0, 18: itemcost ?? -1, 17: itemcount ?? -1, 16: isDefined(level.br_circle.circleindex) ? level.br_circle.circleindex : -1, 15: isxhashasset(itemname) ? itemname : getxhashasset(tolower(itemname) ?? ""), 14: itemorigin[2], 13: itemorigin[1], 12: itemorigin[0], fromriftreward ?? 0, 10: fromcache ?? 0, 9: isxhashasset(typestring) ? typestring : getxhashasset(tolower(typestring) ?? ""), 8: var_326df368f9f4a9d5 ?? 0, 7: var_524c6222c8ac5f8c ?? 0, 6: var_9318a6a0e3d714aa ?? 0, 5: var_c7d9f66778e8e363 ?? 0, 4: var_c10d8005002fb98d ?? 0]);
    return;
  }

  player dlog_recordplayerevent("dlog_event_player_common_item", ["dropped", var_c10d8005002fb98d ?? 0, "stowed", var_c7d9f66778e8e363 ?? 0, "equipped", var_9318a6a0e3d714aa ?? 0, "bought", var_524c6222c8ac5f8c ?? 0, "sold", var_326df368f9f4a9d5 ?? 0, "type", isxhashasset(typestring) ? typestring : getxhashasset(tolower(typestring) ?? ""), "from_cache", fromcache ?? 0, "from_rift_reward", fromriftreward ?? 0, "item_x", itemorigin[0], "item_y", itemorigin[1], "item_z", itemorigin[2], "item_name", isxhashasset(itemname) ? itemname : getxhashasset(tolower(itemname) ?? ""), "circle_index", level.br_circle.circleindex ?? -1, "count", itemcount ?? -1, "cost", itemcost ?? -1, "critical", critical ?? 0, "owner", var_5ac0ed4708b2b186, "staged", staged ?? 0, "source", source ?? ""]);
}

function function_eddf962212836a3e(itembundle, issuccessful) {
  if(!isDefined(itembundle)) {
    return;
  }

  if(!player::isreallyalive(self)) {
    return;
  }

  if(self.var_e6ac0a1f19668b8e) {
    return;
  }

  if(issuccessful) {
    raritybundle = function_b7eae989f62fad46(itembundle);

    if(raritybundle.pickupsfx) {
      self playlocalsound(raritybundle.pickupsfx);
    }

    if(itembundle.pickupsfx) {
      if(utility::callsharedfunc(#"hash_6afc80ccdb9827e7", #"hash_47ead78e8a40d1c0", itembundle.baseweapon, itembundle.rarity)) {
        self playlocalsound("br_legendary_2_loot_pickup_warzone_build");
      } else if(itembundle.pickupsfx == getxhash("fly_br_legendary_loot_pickup") || itembundle.pickupsfx == getxhash("uin_dmz_valuable_loot_pickup")) {
        self playlocalsound(itembundle.pickupsfx);
      } else {
        soundtoplay = itembundle.pickupsfx;
      }
    }

    self playsoundonmovingent(soundtoplay ?? "fly_pickup_gen");
    return;
  }

  if(isPlayer(self)) {
    self playsoundtoplayer(itembundle.denialsfx ?? "fly_pickup_deny", self);
  }

  if(isDefined(itembundle.var_9a1139fe42bbb0b4) && utility::issharedfuncdefined(#"hud", #"showerrormessage")) {
    self[[utility::getsharedfunc(#"hud", #"showerrormessage")]](itembundle.var_9a1139fe42bbb0b4);
  }
}

function function_bc5ff2958b71a708(spawnorigin, spawnangles) {
  spawnoptions = {
    #var_18608bd8660b3a19: 0, #dropradiusscale: 1, #var_8d4f327170228364: 1, #var_23d3495c57d61bdf: 1, #var_90cdc5dbcd319e5d: 1, #var_9161cf0784b6951d: 1, #baseangles: spawnangles, #baseorigin: spawnorigin, #spawnpositionindex: 0
  };
  return spawnoptions;
}

function function_65c7b093a7001815(fromorigin, fromangles) {
  spawnoptions = {
    #dropradiusscale: 1, #baseangles: fromangles, #baseorigin: fromorigin, #spawnpositionindex: 0
  };
  return spawnoptions;
}

function function_b5f9898fe07a29f9(spawningentity) {
  assert(isDefined(spawningentity), "<dev string:x1378>");
  spawnoptions = {
    #var_cce4312374b1b531: level.gametypebundle.var_cce4312374b1b531, #spawningentity: spawningentity, #dropradiusscale: 1, #baseangles: spawningentity.angles, #baseorigin: spawningentity.origin, #spawnpositionindex: 0
  };
  return spawnoptions;
}

function function_c5093ef57497e721(var_528aa583a22934cc) {
  assert(isDefined(var_528aa583a22934cc), "<dev string:x138e>");
  spawnoptions = {
    #var_cce4312374b1b531: level.gametypebundle.var_cce4312374b1b531, #spawningentity: var_528aa583a22934cc, #dropradiusscale: 1, #baseangles: var_528aa583a22934cc.angles, #baseorigin: var_528aa583a22934cc.origin, #spawnpositionindex: 0
  };
  return spawnoptions;
}

function function_f5dfaa3bbdf99a33(toorigin, fromorigin, toangles) {
  spawnoptions = {
    #dropradiusscale: 1, #var_789c456dda9c8572: fromorigin, #var_9161cf0784b6951d: 1, #baseangles: toangles, #baseorigin: toorigin, #spawnpositionindex: 0
  };
  return spawnoptions;
}

function function_b94327aa4c1b718b(toorigin, spawningentity, toangles) {
  spawnoptions = {
    #spawningentity: spawningentity, #baseangles: toangles, #baseorigin: toorigin, #spawnpositionindex: 0
  };
  return spawnoptions;
}

function function_d94b7cedcd3ae9d0(spawnoptions) {
  if(!function_81b3ee2ff16cc3f0(spawnoptions)) {
    assertmsg("<dev string:x13a8>");
    return;
  }

  workingdata = {
    #groundentity: undefined, #payload: 0, #noground: 0
  };
  workingdata.baseorigin = spawnoptions.baseorigin;
  workingdata.baseangles = spawnoptions.baseangles ?? (0, 0, 0);

  if(!isDefined(workingdata.baseorigin) && isDefined(spawnoptions.spawningentity) && isDefined(spawnoptions.spawningentity.origin)) {
    workingdata.baseorigin = spawnoptions.spawningentity.origin;
    workingdata.baseangles = spawnoptions.spawningentity.angles ?? (0, 0, 0);
  }

  if(!isDefined(workingdata.baseorigin)) {
    println("<dev string:x140e>");
    return;
  }

  var_9161cf0784b6951d = istrue(spawnoptions.var_9161cf0784b6951d);
  var_8d4f327170228364 = istrue(spawnoptions.var_8d4f327170228364);
  var_b8402e625c429a31 = istrue(spawnoptions.var_b8402e625c429a31);
  var_23d3495c57d61bdf = istrue(spawnoptions.var_23d3495c57d61bdf);

  var_6ef9ac212d465db2 = level.var_b0ace4a89629a502;
  level notify(#"common_item_debug_positioning_drawing_reset");

  groundfloat = spawnoptions.var_18608bd8660b3a19 ?? spawnoptions.var_a8cf639dcda6a7e5 ?? level.var_608f2b17211c7ff4;

  if(!var_9161cf0784b6951d) {
    ring_quantity = spawnoptions.var_aec43e9d95b191f9 > 0 ? spawnoptions.var_aec43e9d95b191f9 : 3;
    var_df5bf71af4716f35 = spawnoptions.var_12d76a8b35ac875d > 0 ? spawnoptions.var_12d76a8b35ac875d : 7;
    slot_yaw = 360 / var_df5bf71af4716f35;
    var_f1b093a413fc702f = spawnoptions.var_8934e0ace9b7d996 ?? -5;
    var_f18d81a413d600e1 = spawnoptions.var_8958d2ace9e03584 ?? 5;
    var_16fe993707176f4e = spawnoptions.var_d72f168a0f299753 ?? -10;
    var_16da8b3706eed5cc = spawnoptions.var_d7522c8a0f500f6d ?? 10;
    var_1c9915ddfa8490a1 = spawnoptions.spawnpositionindex;

    if(!spawnoptions.var_8f2dd74e9b3d807d && isDefined(spawnoptions.var_44d5025c8cfbd48e) && spawnoptions.var_44d5025c8cfbd48e > 0) {
      var_c52e93f2f7d7f128 = var_df5bf71af4716f35 * ring_quantity;

      if(var_c52e93f2f7d7f128 < spawnoptions.var_44d5025c8cfbd48e) {
        ring_quantity += int((spawnoptions.var_44d5025c8cfbd48e - var_c52e93f2f7d7f128) / var_df5bf71af4716f35) + 1;
        var_c52e93f2f7d7f128 = var_df5bf71af4716f35 * ring_quantity;
      }

      var_1d15d9738adc1c3d = int(var_c52e93f2f7d7f128 / spawnoptions.var_44d5025c8cfbd48e);
      var_29916b5e2957f7ce = spawnoptions.spawnpositionindex * var_1d15d9738adc1c3d;
      var_4c65cfed63f1491e = 0;

      if(var_1d15d9738adc1c3d > 1) {
        var_4c65cfed63f1491e = randomintrange(0, var_1d15d9738adc1c3d - 1);
      }

      var_1c9915ddfa8490a1 = var_29916b5e2957f7ce + var_4c65cfed63f1491e;
    }

    var_6b4eba0d0802f652 = spawnoptions.var_2321e933cbdf46d8 ?? 52;
    var_625ed844eeb42047 = spawnoptions.var_34444f0dda11f0d5 ?? 35;
    workingdata.ring = int(var_1c9915ddfa8490a1 / var_df5bf71af4716f35);
    workingdata.ringslot = var_1c9915ddfa8490a1 - workingdata.ring * var_df5bf71af4716f35;
    workingdata.yaw = workingdata.baseangles[1] + workingdata.ringslot * slot_yaw + workingdata.ring * 30 + randomfloatrange(var_f1b093a413fc702f, var_f18d81a413d600e1);
    workingdata.dist = var_6b4eba0d0802f652 + workingdata.ring * var_625ed844eeb42047 + randomfloatrange(var_16fe993707176f4e, var_16da8b3706eed5cc);
    workingdata.dist *= spawnoptions.dropradiusscale ?? 1;

    if(isDefined(spawnoptions.var_8e48a889d5a11dee)) {
      var_d4ee8c5c2799a383 = 0;

      if(spawnoptions.var_cb3b9e54c815a592) {
        var_d4ee8c5c2799a383 = workingdata.ringslot * randomfloatrange(var_f1b093a413fc702f, var_f18d81a413d600e1);
      }

      workingdata.yaw = workingdata.baseangles[1] + spawnoptions.var_8e48a889d5a11dee + var_d4ee8c5c2799a383;
    }

    workingdata.finalangles = (0, workingdata.yaw, 0);
    workingdata.dir = anglesToForward(workingdata.finalangles);
    workingdata.finalorigin = spawnoptions.var_5c41ec8e64770998 ?? workingdata.baseorigin + workingdata.dir * workingdata.dist;

    if(!var_23d3495c57d61bdf) {
      if(var_6ef9ac212d465db2) {
        println("<dev string:x147f>" + spawnoptions.spawnpositionindex + "<dev string:x148e>" + workingdata.baseorigin + "<dev string:x1496>" + workingdata.finalorigin + "<dev string:x149b>" + workingdata.dist);
      }

      ignoreents = [];

      if(isent(spawnoptions.spawningentity)) {
        ignoreents[ignoreents.size] = spawnoptions.spawningentity;
      }

      ignorescriptables = [];

      if(spawnoptions.spawningentity && !isent(spawnoptions.spawningentity) && spawnoptions.spawningentity isscriptableinstance()) {
        ignorescriptables[ignorescriptables.size] = spawnoptions.spawningentity;
      }

      tracecontents = spawnoptions.tracecontents ?? trace::create_contents(0, 1, 1, 1, 1, 1, 1, 0, 1, 1, 0, 0, 1);
      traceresults = function_b2e4806b57b40ea5(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, var_6ef9ac212d465db2);
      var_62e67e2955fa3c80 = level.var_79d3cd44bf5dc96e;
      var_bdf5d609e9953448 = traceresults["fraction"] < var_62e67e2955fa3c80;
      var_dab71209dc2ac45a = level.var_cb1501e12a8d7d58;

      if(isDefined(traceresults) && var_dab71209dc2ac45a > 0 && !isDefined(spawnoptions.var_8e48a889d5a11dee) && !isDefined(spawnoptions.optionaloverridedist) && !isDefined(spawnoptions.var_5c41ec8e64770998)) {
        var_e62521652d10ef58 = 0;

        if(!isDefined(spawnoptions.optionaloverridedist) && !isDefined(spawnoptions.var_5c41ec8e64770998) && !var_b8402e625c429a31) {
          var_e62521652d10ef58 = function_b78546b059633d8d(workingdata, spawnoptions, traceresults);
        }

        if(var_e62521652d10ef58 > 0 || var_bdf5d609e9953448) {
          function_638fcb7ed9faa26e(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, var_dab71209dc2ac45a, var_62e67e2955fa3c80, var_6ef9ac212d465db2, var_bdf5d609e9953448, var_e62521652d10ef58);
        }
      }

      function_cad8e52aa133d752(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, var_6ef9ac212d465db2);
      function_d67ddf38d79957e1(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, groundfloat, var_6ef9ac212d465db2);
    } else {
      workingdata.finalorigin += (0, 0, groundfloat);
    }

    if(level.var_4e991a74374e63c6) {
      debug::sphere(workingdata.baseorigin, 8, (0, 1, 1), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);

      for(ringindex = 0; ringindex < ring_quantity; ringindex++) {
        for(slotindex = 0; slotindex < var_df5bf71af4716f35; slotindex++) {
          debugyaw = workingdata.baseangles[1] + slotindex * slot_yaw + ringindex * 30;
          debugdirection = anglesToForward((0, debugyaw, 0));
          debugdistance = (var_6b4eba0d0802f652 + ringindex * var_625ed844eeb42047) * (spawnoptions.dropradiusscale ?? 1);
          slotposition = workingdata.baseorigin + debugdirection * debugdistance;
          debug::sphere(slotposition, 6, (0.5, 0, 1), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
        }
      }
    }
  } else {
    workingdata.finalorigin = workingdata.baseorigin;
    workingdata.finalangles = workingdata.baseangles;
  }

  if(!var_8d4f327170228364 && !workingdata.noground) {
    startorigin = workingdata.baseorigin;
    var_624678d2587320f5 = 0;

    if(isDefined(spawnoptions.var_789c456dda9c8572)) {
      startorigin = spawnoptions.var_789c456dda9c8572;
      var_624678d2587320f5 = 1;
    } else if(isDefined(spawnoptions.spawningentity) && isDefined(spawnoptions.spawningentity.origin)) {
      startorigin = spawnoptions.spawningentity.origin;
      var_624678d2587320f5 = 1;
    }

    if(!spawnoptions.var_eca4e7e2498e4c7b && !isDefined(spawnoptions.var_789c456dda9c8572)) {
      var_5ed1783f697f746b = spawnoptions.var_fda2f324ea7e833b ?? 40;

      if(!isDefined(spawnoptions.var_fda2f324ea7e833b) && isent(spawnoptions.spawningentity) && isPlayer(spawnoptions.spawningentity) && player::isreallyalive(spawnoptions.spawningentity)) {
        currentstance = spawnoptions.spawningentity getstance();

        if(currentstance == "crouch") {
          var_5ed1783f697f746b = 20;
        } else if(currentstance == "prone") {
          var_5ed1783f697f746b = 10;
        }
      }

      startorigin += (0, 0, var_5ed1783f697f746b);
    }

    if(level.var_4e991a74374e63c6) {
      debug::sphere(startorigin, 6, (0, 1, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
    }

    if(var_624678d2587320f5) {
      updatedyaw = vectortoyaw(workingdata.finalorigin - startorigin);
      workingdata.finalangles = (0, updatedyaw, 0);
    }

    if(spawnoptions.var_e85b32ed8f09c2db) {
      if(startorigin[2] < workingdata.finalorigin[2]) {
        offsetz = workingdata.finalorigin[2] - startorigin[2];
        startorigin += (0, 0, offsetz);
      }
    }

    workingdata.payload = calcscriptablepayloadgravityarc(startorigin, workingdata.finalorigin);
  }

  if(var_6ef9ac212d465db2) {
    println("<dev string:x147f>" + spawnoptions.spawnpositionindex + "<dev string:x14a5>" + workingdata.finalorigin + "<dev string:x14b5>" + workingdata.finalangles);
  }

  spawnoptions.spawnpositionindex++;

  if(isDefined(spawnoptions.var_10a99b46418cef2)) {
    spawnoptions.var_10a99b46418cef2[spawnoptions.var_10a99b46418cef2.size] = workingdata.finalorigin;
  }

  if(level.var_4e991a74374e63c6) {
    debug::sphere(workingdata.finalorigin, 6, (1, 0, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
  }

  if(groundfloat > 2 && isDefined(spawnoptions.var_a8b08eb03152fd48)) {
    angleoffset = (spawnoptions.var_a8b08eb03152fd48.x ?? 0, spawnoptions.var_a8b08eb03152fd48.y ?? 0, spawnoptions.var_a8b08eb03152fd48.z ?? 0);
    workingdata.finalangles += angleoffset;
  }

  return function_b4bee4333994e45a(workingdata.finalorigin, workingdata.finalangles, workingdata.payload, workingdata.groundentity);
}

function function_81b3ee2ff16cc3f0(spawnoptions) {
  if(!isstruct(spawnoptions)) {
    return false;
  }

  var_7c8d4a4cf9df7966 = isDefined(spawnoptions.spawnpositionindex);
  var_78922a28d6c8706f = isDefined(spawnoptions.baseorigin) || isDefined(spawnoptions.spawningent) && isDefined(spawnoptions.spawningent.origin);
  return var_7c8d4a4cf9df7966 && var_78922a28d6c8706f;
}

function private function_655dca79b82ddaf0(origin, radius) {
  var_deb180b177fe5b43 = [];

  if(isDefined(level.cratedata.crates)) {
    var_6dcee38c2f9efde5 = function_6a293b884c444a20(level.cratedata.crates, origin, radius);
    var_deb180b177fe5b43 = arraycombine(var_deb180b177fe5b43, var_6dcee38c2f9efde5);
  }

  if(isDefined(level.uavtowers)) {
    var_6dcee38c2f9efde5 = function_6a293b884c444a20(level.uavtowers, origin, radius);
    var_deb180b177fe5b43 = arraycombine(var_deb180b177fe5b43, var_6dcee38c2f9efde5);
  }

  if(isDefined(level.ammorestocklocs)) {
    var_6dcee38c2f9efde5 = function_6a293b884c444a20(level.ammorestocklocs, origin, radius);
    var_deb180b177fe5b43 = arraycombine(var_deb180b177fe5b43, var_6dcee38c2f9efde5);
  }

  if(isDefined(level.var_4ace53e164079136.instances)) {
    var_6dcee38c2f9efde5 = function_6a293b884c444a20(level.var_4ace53e164079136.instances, origin, radius);
    var_deb180b177fe5b43 = arraycombine(var_deb180b177fe5b43, var_6dcee38c2f9efde5);
  }

  if(isDefined(level.br_armory_trader.scriptables)) {
    var_6dcee38c2f9efde5 = function_6a293b884c444a20(level.br_armory_trader.scriptables, origin, radius);
    var_deb180b177fe5b43 = arraycombine(var_deb180b177fe5b43, var_6dcee38c2f9efde5);
  }

  if(isDefined(level.var_64e0d23b779b74bd.var_6634648543763933)) {
    var_6dcee38c2f9efde5 = function_6a293b884c444a20(level.var_64e0d23b779b74bd.var_6634648543763933, origin, radius);
    var_deb180b177fe5b43 = arraycombine(var_deb180b177fe5b43, var_6dcee38c2f9efde5);
  }

  return var_deb180b177fe5b43;
}

function private function_b78546b059633d8d(workingdata, spawnoptions, traceresults) {
  var_b11dd31fe1385910 = level.var_f285d458084b8d58 * level.var_f285d458084b8d58;

  if(isDefined(spawnoptions.var_10a99b46418cef2)) {
    foreach(var_407b4e1a1075f027 in spawnoptions.var_10a99b46418cef2) {
      if(distance2dsquared(traceresults["position"], var_407b4e1a1075f027) < var_b11dd31fe1385910) {
        return 1;
      }
    }
  }

  foreach(pos in spawnoptions.spawningentity.var_cb1849bfbe476505) {
    if(distance2dsquared(traceresults["position"], pos) < var_b11dd31fe1385910) {
      return 1;
    }
  }

  var_ab77385fc096c11a = workingdata.dist + level.var_f285d458084b8d58 + 8;
  var_a53fc67171bb8662 = getlootscriptablearrayinradius(undefined, undefined, traceresults["position"], var_ab77385fc096c11a);
  var_7acda65ab0c25c0c = function_655dca79b82ddaf0(traceresults["position"], var_ab77385fc096c11a);
  var_a53fc67171bb8662 = arraycombine(var_a53fc67171bb8662, var_7acda65ab0c25c0c);
  value = 0;

  if(isDefined(var_a53fc67171bb8662) && var_a53fc67171bb8662.size > 0) {
    value = function_fa77d84c0f1fee5f(var_a53fc67171bb8662, spawnoptions, workingdata, traceresults);
  }

  var_dd35e6d52f24dab2 = getentitiesinradiusfrompartitiongrid(traceresults["position"], var_ab77385fc096c11a, createentitytypemask(["etype_scriptmover"]));

  if(isDefined(var_dd35e6d52f24dab2) && var_dd35e6d52f24dab2.size > 0) {
    value = function_fa77d84c0f1fee5f(var_dd35e6d52f24dab2, spawnoptions, workingdata, traceresults);
  }

  return value;
}

function private function_fa77d84c0f1fee5f(var_79fa2716e007810f, spawnoptions, workingdata, traceresults) {
  if(!isDefined(var_79fa2716e007810f) || var_79fa2716e007810f.size == 0) {
    return 0;
  }

  var_8e768f40cb96ff87 = ["ks_airdrop_marker_t10_mp"];
  var_eb7ad776c23ae51d = ["br_plunder_box", "br_loot_cache", "br_reusable_loot_cache", "br_loot_cache_lege", "br_loot_cache_personal_supply", "ammo_restock", "military_ammo_restock_noent", "airdrop_loadout", "scriptable_uav_tower"];

  foreach(element in var_79fa2716e007810f) {
    if(!isDefined(element.origin) || isDefined(spawnoptions.ignoreents) && arraycontains(spawnoptions.ignoreents, element) || isDefined(element.type) && arraycontains(var_8e768f40cb96ff87, element.type)) {
      continue;
    }

    if(isDefined(element.cratetype) || isDefined(element.type) && arraycontains(var_eb7ad776c23ae51d, element.type)) {
      if(level.var_b0ace4a89629a502) {
        println("<dev string:x147f>" + spawnoptions.spawnpositionindex + "<dev string:x14b7>");
        debug::sphere(workingdata.finalorigin, level.var_f285d458084b8d58 + 8, (1, 0, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
      }

      return 2;
    }

    if(distance2d(traceresults["position"], element.origin) < level.var_f285d458084b8d58) {
      if(level.var_b0ace4a89629a502) {
        println("<dev string:x147f>" + spawnoptions.spawnpositionindex + "<dev string:x14e6>");
        debug::sphere(workingdata.finalorigin, level.var_f285d458084b8d58, (1, 0, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
      }

      return 1;
    }
  }

  return 0;
}

function private function_b2e4806b57b40ea5(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, var_6ef9ac212d465db2) {
  var_2ad016f2492a629d = spawnoptions.var_fc803688fa7c976c ?? level.var_9fa769fe9c8b2a15;
  tracestart = workingdata.baseorigin + (0, 0, var_2ad016f2492a629d);
  wallgrace = workingdata.dir * 18;
  traceend = workingdata.finalorigin + wallgrace + (0, 0, var_2ad016f2492a629d);

  if(!spawnoptions.var_67c68639f233f902) {
    traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents, undefined, undefined, 1, ignorescriptables);
  } else {
    traceresults = trace::ray_trace_detail(tracestart, traceend, ignoreents, tracecontents);
  }

  if(var_6ef9ac212d465db2) {
    function_6a8f88ee03bb2123(spawnoptions.spawnpositionindex, "<dev string:x150f>", tracestart, traceend, traceresults);
  }

  if(traceresults["fraction"] < 1) {
    workingdata.finalorigin = traceresults["position"];
  } else {
    workingdata.finalorigin = traceend;
  }

  workingdata.finalorigin -= wallgrace;
  heightchecks = level.var_79d23cbd8d065edc;

  for(check = 0; check < heightchecks; check++) {
    tracestart += (0, 0, 10 * check);
    hightraceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents);

    if(hightraceresults["fraction"] < traceresults["fraction"]) {
      traceresults["fraction"] = -1;
    }
  }

  return traceresults;
}

function private function_638fcb7ed9faa26e(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, retries, var_62e67e2955fa3c80, var_6ef9ac212d465db2, var_bdf5d609e9953448, var_e62521652d10ef58) {
  var_df5bf71af4716f35 = spawnoptions.var_12d76a8b35ac875d ?? 7;
  slot_yaw = function_89fa4a425cf1013f(spawnoptions, var_e62521652d10ef58, var_bdf5d609e9953448, var_df5bf71af4716f35);
  var_f1b093a413fc702f = spawnoptions.var_8934e0ace9b7d996 ?? -5;
  var_f18d81a413d600e1 = spawnoptions.var_8958d2ace9e03584 ?? 5;
  var_6b4eba0d0802f652 = spawnoptions.var_2321e933cbdf46d8 ?? 52;
  var_625ed844eeb42047 = spawnoptions.var_34444f0dda11f0d5 ?? 35;
  var_16fe993707176f4e = spawnoptions.var_d72f168a0f299753 ?? -10;
  var_16da8b3706eed5cc = spawnoptions.var_d7522c8a0f500f6d ?? 10;

  for(attempts = 0; attempts < retries; attempts++) {
    spawnoptions.spawnpositionindex++;
    workingdata.ring = int(spawnoptions.spawnpositionindex / var_df5bf71af4716f35);
    workingdata.ringslot = spawnoptions.spawnpositionindex - workingdata.ring * var_df5bf71af4716f35;
    workingdata.yaw = workingdata.baseangles[1] + workingdata.ringslot * slot_yaw + workingdata.ring * 30 + randomfloatrange(var_f1b093a413fc702f, var_f18d81a413d600e1);
    workingdata.dist = var_6b4eba0d0802f652 + workingdata.ring * var_625ed844eeb42047 + randomfloatrange(var_16fe993707176f4e, var_16da8b3706eed5cc);
    workingdata.dist *= spawnoptions.dropradiusscale ?? 1;
    workingdata.finalangles = (0, workingdata.yaw, 0);
    workingdata.dir = anglesToForward(workingdata.finalangles);
    workingdata.finalorigin = workingdata.baseorigin + workingdata.dir * workingdata.dist;
    traceresults = function_b2e4806b57b40ea5(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, var_6ef9ac212d465db2);
    var_e62521652d10ef58 = function_b78546b059633d8d(workingdata, spawnoptions, traceresults);

    if(traceresults["fraction"] >= var_62e67e2955fa3c80 && var_e62521652d10ef58 == 0) {
      if(var_6ef9ac212d465db2) {
        debug::sphere(workingdata.finalorigin, level.var_f285d458084b8d58, (0, 1, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
        thread function_75a879c121de2d99(attempts);
      }

      return;
    }

    if(var_6ef9ac212d465db2) {
      debug::sphere(workingdata.finalorigin, 4, (1, 0, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
    }
  }

  spawnoptions.spawnpositionindex++;
  workingdata.ring = int(spawnoptions.spawnpositionindex / var_df5bf71af4716f35);
  workingdata.ringslot = spawnoptions.spawnpositionindex - workingdata.ring * var_df5bf71af4716f35;
  workingdata.yaw = workingdata.baseangles[1] + workingdata.ringslot * slot_yaw + workingdata.ring * 30 + randomfloatrange(var_f1b093a413fc702f, var_f18d81a413d600e1);
  workingdata.dist = var_6b4eba0d0802f652 + workingdata.ring * var_625ed844eeb42047 + randomfloatrange(var_16fe993707176f4e, var_16da8b3706eed5cc);
  workingdata.dist *= spawnoptions.dropradiusscale ?? 1;
  workingdata.finalangles = (0, workingdata.yaw, 0);
  workingdata.dir = anglesToForward(workingdata.finalangles);
  workingdata.finalorigin = workingdata.baseorigin + workingdata.dir * workingdata.dist;
  traceresults = function_b2e4806b57b40ea5(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, var_6ef9ac212d465db2);

  if(var_6ef9ac212d465db2) {
    debug::sphere(workingdata.finalorigin, 4, (157, 0, 255), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
    thread function_75a879c121de2d99(attempts);
  }
}

function private function_89fa4a425cf1013f(spawnoptions, var_e62521652d10ef58, var_bdf5d609e9953448, var_df5bf71af4716f35) {
  slot_yaw = 360 / var_df5bf71af4716f35;

  if(!var_bdf5d609e9953448 && var_e62521652d10ef58) {
    if(var_e62521652d10ef58 == 1) {
      slot_yaw = level.var_6ddf3426036ea4fe;
    } else if(var_e62521652d10ef58 == 2) {
      slot_yaw = 80;
    }

    if(isDefined(spawnoptions.var_8273777205d313ef)) {
      switch (spawnoptions.var_8273777205d313ef) {
        case #"hash_4bf33d595d8f4894":
          slot_yaw = 60;
          break;
        default:
          slot_yaw = level.var_6ddf3426036ea4fe;
          break;
      }
    }
  }

  return slot_yaw;
}

function private function_cad8e52aa133d752(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, var_6ef9ac212d465db2) {
  tracestart = workingdata.finalorigin;
  traceend = workingdata.finalorigin + (0, 0, 60);
  traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents, undefined, undefined, 1, ignorescriptables);

  if(var_6ef9ac212d465db2) {
    function_6a8f88ee03bb2123(spawnoptions.spawnpositionindex, "<dev string:x1512>", tracestart + (0, 1, 0), traceend + (0, 1, 0), traceresults);
  }

  if(traceresults["fraction"] < 1) {
    workingdata.finalorigin = traceresults["position"] + (0, 0, -6);
  } else {
    workingdata.finalorigin = traceend;
  }

  return traceresults;
}

function private function_d67ddf38d79957e1(spawnoptions, workingdata, ignoreents, ignorescriptables, tracecontents, groundfloat, var_6ef9ac212d465db2) {
  if(level.var_eca35f80c78570e0 && isent(self)) {
    platform = utility::function_7c45b71b8e0d3cff();

    if(isDefined(platform.groundent) && platform.groundent vehicle::is_vehicle() && !utility::function_c88d082fda96f51b(platform.groundent)) {
      ignoreents[ignoreents.size] = platform.groundent;
    }
  }

  tracestart = workingdata.finalorigin;
  traceheight = spawnoptions.var_712a4caf7acec5ca ?? level.var_b0878a4f306c03a8;
  var_fbaf852c9cb6dff8 = -1 * traceheight;
  traceend = workingdata.finalorigin + (0, 0, var_fbaf852c9cb6dff8);
  var_6ac7c6de381d6296 = 0;

  if(!isDefined(ignorescriptables)) {
    ignorescriptables = [];
  }

  while(var_6ac7c6de381d6296 < 8) {
    traceresults = trace::ray_trace(tracestart, traceend, ignoreents, tracecontents, undefined, undefined, 1, ignorescriptables);

    if(traceresults["scriptable"] && traceresults["scriptable"] function_9c6277f3d28901d5(#"hash_4ea86d7f6719f6f1")) {
      ignorescriptables = arraycombineunique(ignorescriptables, [traceresults["scriptable"]]);
      var_6ac7c6de381d6296++;
      continue;
    }

    break;
  }

  if(var_6ef9ac212d465db2) {
    function_6a8f88ee03bb2123(spawnoptions.spawnpositionindex, "<dev string:x1515>", tracestart, traceend, traceresults);
  }

  if(traceresults["fraction"] < 1) {
    workingdata.finalorigin = traceresults["position"] + (0, 0, groundfloat);
    workingdata.groundentity = traceresults["entity"];
    var_6c1a3e57357895a0 = workingdata.groundentity && workingdata.groundentity vehicle::is_vehicle();

    if(var_6c1a3e57357895a0 && (workingdata.groundentity.isdestroyed || workingdata.groundentity.burningdown || workingdata.groundentity vehicle::function_b4b334e3af2d4d0() || !function_19e5b92df49a461d(workingdata.groundentity) && spawnoptions.var_50e31f8c119ef961)) {
      if(isent(workingdata.groundentity)) {
        ignoreents[ignoreents.size] = workingdata.groundentity;
      }

      traceresults = trace::ray_trace(workingdata.finalorigin, traceend, ignoreents, tracecontents);

      if(var_6ef9ac212d465db2) {
        function_6a8f88ee03bb2123(spawnoptions.spawnpositionindex, "<dev string:x1518>", workingdata.finalorigin, traceend, traceresults);
      }

      if(traceresults["fraction"] < 1) {
        workingdata.finalorigin = traceresults["position"] + (0, 0, groundfloat);
        workingdata.groundentity = traceresults["entity"];
      } else {
        if(var_6ef9ac212d465db2) {
          println("<dev string:x147f>" + spawnoptions.spawnpositionindex + "<dev string:x151c>");
        }

        workingdata.finalorigin = (0, 0, 0);
        workingdata.noground = 1;
      }
    }
  } else {
    if(var_6ef9ac212d465db2) {
      println("<dev string:x147f>" + spawnoptions.spawnpositionindex + "<dev string:x151c>");
    }

    workingdata.finalorigin = spawnoptions.var_b4368cb7bde8ae79 ?? (0, 0, 0);
    workingdata.noground = 1;
  }

  return traceresults;
}

function function_b4bee4333994e45a(finalorigin, finalangles, payload, groundentity) {
  assert(isDefined(finalorigin));
  positioningresults = spawnStruct();
  positioningresults.finalorigin = finalorigin;
  positioningresults.finalangles = finalangles ?? (0, 0, 0);
  positioningresults.payload = payload ?? 0;
  positioningresults.groundentity = groundentity;
  return positioningresults;
}

function private function_d121c2c924c18e19(droppingent) {
  if(!isDefined(level.var_2ed4ce0707247c36)) {
    level.var_2ed4ce0707247c36 = [0, 6, 1, 5, 2, 7, 13, 8, 12, 14, 20, 15, 19];
  }

  if(!isDefined(droppingent.dropindex)) {
    droppingent.dropindex = 0;
    thread function_b08264dcc35431bf(droppingent);
  } else {
    droppingent.dropindex++;
  }

  return level.var_2ed4ce0707247c36[droppingent.dropindex % level.var_2ed4ce0707247c36.size];
}

function private function_b08264dcc35431bf(droppingent) {
  droppingent endon(#"disconnect");

  if(isent(droppingent) && !isPlayer(droppingent)) {
    droppingent endon(#"death");
  }

  if(!isDefined(droppingent.dropindex)) {
    return;
  }

  startorigin = droppingent.origin;
  startangles = droppingent.angles;

  while(isDefined(droppingent) && distancesquared(startorigin, droppingent.origin) < 100 && (!(isDefined(startangles) && isDefined(droppingent.angles)) || anglesdelta(startangles, droppingent.angles) < 10)) {
    wait 1;
  }

  if(isDefined(droppingent)) {
    droppingent.dropindex = undefined;
  }
}

function private function_cc3e3f110bb67a46() {
  if(!isDefined(level.var_262ff6e551405147)) {
    level.var_262ff6e551405147 = utility::function_edc4cc03e9e60b3e(@ "hash_96d8824bfb870e1f", 0, level.gametypebundle.var_262ff6e551405147);
  }

  return level.var_262ff6e551405147;
}

function items_getlootidfromref(ref) {
  if(!isDefined(level.var_c2ec1ee1716fa425)) {
    level.var_c2ec1ee1716fa425 = [];
  }

  var_7237854e3be197ca = level.var_c2ec1ee1716fa425[ref];

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  if(!isDefined(ref)) {
    return;
  }

  lootinfo = getlootiteminfofromref(ref);

  if(!isDefined(lootinfo.itemid)) {
    return;
  }

  lootid = lootinfo.itemid;

  if(lootid == 0) {
    return;
  }

  level.var_c2ec1ee1716fa425[ref] = lootid;
  return lootid;
}

function function_779887309ec71dfe(itembundle) {
  if(!isDefined(itembundle)) {
    return;
  }

  if(!isDefined(itembundle.ref)) {
    itembundlename = common_item_database::function_ca9ca606e66b5911(itembundle.scriptable);
    println("<dev string:x1528>" + getxhashsourcename(itembundlename) + "<dev string:x1568>");

    return;
  }

  return items_getlootidfromref(itembundle.ref);
}

function function_b01955b20c77371d(itembundlename) {
  ref = getscriptbundlefieldvalue(itembundlename, #"ref");

  if(!isDefined(ref)) {
    println("<dev string:x1587>" + getxhashsourcename(itembundlename) + "<dev string:x1568>");
    return;
  }

  return items_getlootidfromref(ref);
}

function function_6d301ac91c3cd13d(item) {
  itembundlename = common_item_database::function_ca9ca606e66b5911(item.type);

  if(isDefined(itembundlename)) {
    itemtype = function_3cba34a99d02cd9(itembundlename);
    var_b1f24b36e4b32a0c = function_c6f3ef3dcb4c55c0(itemtype, #"lootidfromitem");

    if(isDefined(var_b1f24b36e4b32a0c)) {
      lootid = [[var_b1f24b36e4b32a0c]](item);
    }

    return (lootid ?? function_b01955b20c77371d(itembundlename));
  }
}

function function_f3fdebbb09f39fb1(overridefunc) {
  self.var_a9e7731cb5155812 = overridefunc;
}

function function_e00e74d334622919() {
  return isDefined(self.var_a9e7731cb5155812);
}

function function_b03dfc0306cdc37() {
  self.var_a9e7731cb5155812 = undefined;
}

function function_88fc33fa5edff36e(index, itembundle, lootid, quantity, fromgroup) {
  self notify(#"hash_3426004a0254f8a0");
  self endon(#"hash_3426004a0254f8a0");
  level endon(#"game_ended");
  self endon(#"disconnect");

  if(!isDefined(itembundle.var_2e2202daddab56d2)) {
    return;
  }

  gestureweapon = makeweapon(itembundle.var_2e2202daddab56d2);
  result = weapon_utility::giveandfireoffhandreliable(gestureweapon);

  if(!result) {
    return;
  }

  if(common_inventory::inventory_isenabled()) {
    currentquantity = common_inventory::inventory_getquantityatbackpackindex(index);
    lootid = common_inventory::inventory_getlootidatbackpackindex(index);
    common_inventory::inventory_setbackpackitematindex(index, lootid, currentquantity - 1);
  }
}

function function_5ce7004ad09f0dce(statename) {
  self notify(#"hash_72e4fda260eace7d");
  self endon(#"hash_72e4fda260eace7d");
  level endon(#"game_ended");
  self endon(#"death");

  if(!isDefined(statename) || !self getscriptablehaspart(#"hash_c5dc8783d8b22b8d") || !self getscriptableparthasstate(#"hash_c5dc8783d8b22b8d", statename)) {
    return;
  }

  while(self getscriptablepartstate(self.type) != #"visible") {
    waitframe();
  }

  self setscriptablepartstate(#"hash_c5dc8783d8b22b8d", statename);
}

function private function_19e5b92df49a461d(vehicle) {
  if(!vehicle) {
    return 0;
  }

  if(!vehicle.vehiclename) {
    return 0;
  }

  return utility::callsharedfunc(#"game", #"hash_b6b5399db45fe301", vehicle.vehiclename);
}

function clean_name(itembundlename) {
  source_name = getxhashsourcename(itembundlename);
  tokens = strtok(source_name, "<dev string:x141>");

  if(isDefined(tokens) && tokens.size > 1) {
    return tokens[1];
  }

  return source_name;
}

function function_82b5c516ed0330ce(str) {
  if(!str) {
    return;
  }

  return utility::string_replace(str, "<dev string:x15c8>", "<dev string:x15ca>");
}

function function_7db24ae0f130ad0d(bundle) {
  if(bundle.titlestring) {
    return function_82b5c516ed0330ce(debugtranslatestring(bundle.titlestring));
  }
}

function function_b2ca5aa6d6bbce3e() {
  devgui::function_9082edeb5db93280("<dev string:x15cc>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15df>", "<dev string:x15f1>", &draw_items, 1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1609>", "<dev string:x1629>", &function_e22627b9ccb1d8d1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1649>", "<dev string:x165f>", &function_6e01e43dd291c8a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x167b>", "<dev string:x16a1>", &function_f898cd71cd3bac93);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x16cc>", "<dev string:x16f0>", &function_8f286097f5beabf7);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1715>", "<dev string:x1727>", &cleanup_all_items);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1746>", "<dev string:x1756>", &spawn_all_items);
  devgui::function_cd4e263c1f3018ae("<dev string:x1773>", "<dev string:x178d>", &function_59bc2a16783c8dc9);
  devgui::function_cd4e263c1f3018ae("<dev string:x17af>", "<dev string:x17ca>", &function_59bc2a16783c8dc9);
  devgui::function_77df7fe7dd273e10();
}

function function_d211b8a8f539dff2(item_bundle_name) {
  if(getdvarint(@ "debug_common_item", 1) == 0) {
    return;
  }

  item_bundle = getscriptbundlefieldvalues(item_bundle_name, [#"lootitemtype", #"subtype", #"scriptable", #"hash_4b82c186d47bf884"]);
  var_3245c0091dcf438b = "<dev string:x17ed>";

  if(isDefined(item_bundle.lootitemtype)) {
    typeref = getscriptbundlefieldvalue(item_bundle.lootitemtype, #"typeref");

    if(typeref != "<dev string:x17ed>") {
      var_3245c0091dcf438b = typeref + "<dev string:x15c8>";
    }
  }

  var_712ad2cffd40b565 = "<dev string:x17ed>";

  if(isDefined(item_bundle.subtype) && item_bundle.subtype != "<dev string:x17ed>") {
    var_712ad2cffd40b565 = item_bundle.subtype + "<dev string:x15c8>";
  }

  if(!isDefined(item_bundle.scriptable)) {
    return;
  }

  clean_name = clean_name(item_bundle_name);
  var_210acc0548b4017a = function_7db24ae0f130ad0d(item_bundle);
  devgui::function_cd4e263c1f3018ae("<dev string:x17ee>" + var_3245c0091dcf438b + var_712ad2cffd40b565 + (var_210acc0548b4017a ? clean_name + "<dev string:x1808>" + var_210acc0548b4017a + "<dev string:x180c>" : clean_name), "<dev string:x180f>" + clean_name, &function_dd0af5e64babbd1e, 0, 0);
}

function private draw_items() {
  while(true) {
    items = scriptable_group::function_dbae202082772159("<dev string:x181b>");

    if(isDefined(items)) {
      foreach(item in items) {
        sphere(item.origin, 10, (1, 0, 0), 1);
        line(item.origin, item.origin + (0, 0, 50), (1, 0, 0), 1, 1);
      }
    }

    waitframe();
  }
}

function private function_6e01e43dd291c8a() {
  level.var_a8f146b752a0b76a = !isDefined(level.var_a8f146b752a0b76a) ? 1 : undefined;
}

function private function_8f286097f5beabf7() {
  level.var_a336e76759a3ba47 = !level.var_a336e76759a3ba47;
  iprintlnbold("<dev string:x1828>" + int(level.var_a336e76759a3ba47));
}

function private function_e22627b9ccb1d8d1() {
  level.var_4e991a74374e63c6 = !level.var_4e991a74374e63c6;
  iprintlnbold(level.var_4e991a74374e63c6 ? "<dev string:x184b>" : "<dev string:x1869>");
}

function function_6a8f88ee03bb2123(index, name, start, end, traceresults) {
  if(traceresults["<dev string:x1888>"] < 1) {
    debug::line(start, traceresults["<dev string:x1891>"], (1, 0, 0), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);

    if(isDefined(traceresults["<dev string:x189a>"])) {
      selectedentity = traceresults["<dev string:x189a>"];
      println("<dev string:x147f>" + index + "<dev string:x18a1>" + name + "<dev string:x18a4>" + traceresults["<dev string:x1888>"] + "<dev string:x18aa>" + traceresults["<dev string:x1891>"] + "<dev string:x18af>" + (selectedentity.name ?? "<dev string:x29d>"));
    } else {
      println("<dev string:x147f>" + index + "<dev string:x18a1>" + name + "<dev string:x18a4>" + traceresults["<dev string:x1888>"] + "<dev string:x18aa>" + traceresults["<dev string:x1891>"]);
    }

    return;
  }

  println("<dev string:x147f>" + index + "<dev string:x18a1>" + name + "<dev string:x18b5>");
  debug::line(start, end, (1, 1, 1), level.var_635178f7bf48e21e, level.var_fc8c25326b291055);
}

function private function_acfb42dd003105e3(origin, radius, color, depthtest, duration, slot) {
  if(level.var_4e991a74374e63c6) {
    sphere(origin, radius, color, depthtest, duration);

    if(isDefined(slot)) {
      print3d(origin + (0, 0, 20), "<dev string:x18be>" + slot, color, undefined, undefined, duration);
    }
  }
}

function private function_b9ad45d0cd6cd08c(start, end, color, alpha, depthtest, duration) {
  if(level.var_4e991a74374e63c6) {
    line(start, end, color, alpha, depthtest, duration);
  }
}

function function_dd0af5e64babbd1e(params) {
  item_name = params[0];
  payload = params[1];
  itemcount = params[2];
  player = isbrgamemode() ? function_760d292229949f0() : undefined;

  if(item_name) {
    if(isDefined(payload)) {
      payload = [#"teamselect", int(payload)];
    }

    foreach(var_21e38c9eaea84163, var_f66f1dda10d88e2 in level.commonitem.var_4d60369c227dcd1e) {
      if(item_name == clean_name(var_f66f1dda10d88e2) || item_name == var_21e38c9eaea84163) {
        itembundle = getscriptbundle(var_f66f1dda10d88e2);
        drop_pos = function_4fec258c8e1ea99c();
        spawnoptions = player ? function_b5f9898fe07a29f9(player) : function_bc5ff2958b71a708(drop_pos);
        spawnoptions.payload = payload;
        spawnoptions.critical = level.var_a8f146b752a0b76a;
        spawnoptions.var_8a5a7905ab5aaf83 = 1;

        if(level.var_a336e76759a3ba47) {
          spawnoptions.var_8d4f327170228364 = 0;
        }

        item = function_61c2c0251e742ffd(itembundle, itemcount, spawnoptions);

        if(item_name == "<dev string:x18c5>") {
          item setscriptablepartstate(item.type, "<dev string:x18de>");
        }

        if(itembundle.lootitemtype == % "hash_64dc964ad1555df8") {
          if(!isDefined(level.var_988b2cd99f2c1233)) {
            level.var_988b2cd99f2c1233 = 0;
          }

          level.var_988b2cd99f2c1233 += 1;

          if(!isDefined(player)) {
            player = level.players[0];
          }

          if(!isDefined(item.additionaldata)) {
            item.additionaldata = {};
          }

          item.additionaldata.var_80a55ae41f929b49 = level.var_988b2cd99f2c1233;
          dmz_dog_tag::function_34d0a7ddfa21db1c({
            #origin: player.origin, #bountyScore: randomint(10), #guid: level.var_988b2cd99f2c1233
          }, player, "<dev string:x18e5>");
        }

        return;
      }
    }

    foreach(var_953e3174865a7521, var_f66f1dda10d88e2 in level.commonitem.var_1a1b8354fa1e275c) {
      if(item_name == clean_name(var_f66f1dda10d88e2) || item_name == var_953e3174865a7521) {
        itembundle = getscriptbundle(var_f66f1dda10d88e2);
        drop_pos = function_4fec258c8e1ea99c();
        spawnoptions = player ? function_b5f9898fe07a29f9(player) : function_bc5ff2958b71a708(drop_pos);
        spawnoptions.payload = payload;
        spawnoptions.critical = level.var_a8f146b752a0b76a;

        if(level.var_a336e76759a3ba47) {
          spawnoptions.var_8d4f327170228364 = 0;
        }

        item = function_61c2c0251e742ffd(itembundle, itemcount, spawnoptions);

        if(item_name == "<dev string:x18c5>") {
          item setscriptablepartstate(item.type, "<dev string:x18de>");
        }

        return;
      }
    }

    itembundle = getscriptbundle(hashcat(%"itemspawnentry:", item_name));

    if(isDefined(itembundle)) {
      drop_pos = function_4fec258c8e1ea99c();
      spawnoptions = player ? function_b5f9898fe07a29f9(player) : function_bc5ff2958b71a708(drop_pos);
      spawnoptions.payload = payload;
      spawnoptions.critical = level.var_a8f146b752a0b76a;

      if(level.var_a336e76759a3ba47) {
        spawnoptions.var_8d4f327170228364 = 0;
      }

      item = function_61c2c0251e742ffd(itembundle, itemcount, spawnoptions);

      if(item_name == "<dev string:x18c5>") {
        item setscriptablepartstate(item.type, "<dev string:x18de>");
      }

      return;
    }

    assertmsg("<dev string:x18f0>" + item_name + "<dev string:x1929>");
  }
}

function function_760d292229949f0() {
  if(level.players.size > 0) {
    foreach(player in level.players) {
      if(isDefined(player) && !isbot(player) && !player isplayerheadless()) {
        return player;
      }
    }
  }
}

function function_4fec258c8e1ea99c() {
  if(level.players.size > 0) {
    player = level.players[0];
    forward = anglesToForward(player getplayerangles());
    drop_pos = player.origin + forward * 100;
    drop_pos = utility::drop_to_ground(drop_pos, 100) + (0, 0, 8);
    return drop_pos;
  }

  return (0, 0, 0);
}

function function_59bc2a16783c8dc9(params) {
  enabled = params[0] == "<dev string:x197e>";

  if(level.players.size > 0) {
    player = level.players[0];
    player_forward = anglesToForward(player getplayerangles());
    result = trace::ray_trace(player getEye(), player getEye() + player_forward * 10000);

    if(isDefined(result["<dev string:x1891>"]) && result["<dev string:x1888>"] < 1) {
      cylinder(result["<dev string:x1891>"], result["<dev string:x1891>"] + (0, 0, 1), 32, (0, 1, 0), 0, 10);
      scriptables = getscriptablearrayinradius(undefined, undefined, result["<dev string:x1891>"], 32);
      scriptables = arraycombine(scriptables, getlootscriptablearrayinradius(undefined, undefined, result["<dev string:x1891>"], 32));

      if(scriptables.size == 0) {
        return;
      }

      foreach(scriptable in scriptables) {
        if(scriptable getscriptableisloot() && scriptable getscriptableisusableonanypart()) {
          if(enabled) {
            scriptable enablescriptableplayeruse(player);
            continue;
          }

          scriptable disablescriptableplayeruse(player);
        }
      }
    }
  }
}

function debugitem(command, args) {
  count = int(args[1] ?? 1);

  switch (command) {
    case #"hash_ee68f44ae144c886":
      function_dd0af5e64babbd1e(args);
      break;
    case #"hash_c48caaedbff169ab":
      spawn_all_items(args);
      break;
    case #"hash_f9442c17e42ea782":
      spawnoptions = function_b5f9898fe07a29f9(level.players[0]);
      function_325e28c0fb65c36a(args[0], count, spawnoptions);
      break;
    case #"hash_f29c95577d1afaaa":
      spawnoptions = function_b5f9898fe07a29f9(level.players[0]);
      items_spawnitemfromscriptable(args[0], count, spawnoptions);
      break;
    case #"hash_df829e381b6ffb95":
      spawnoptions = function_65c7b093a7001815(level.players[0].origin);
      function_38cde6a6acb68ea6(args[0], count, spawnoptions);
      break;
    case #"hash_795377ce62b9e0ca":
      if(!isDefined(level.equipment.table)) {
        break;
      }

      itemname = args[0];
      bundle = function_90c3e0c1fd55d6b6("<dev string:x19cb>" + itemname);

      foreach(player in level.players) {
        player thread function_d29367b5476e2a65(bundle);
      }

      break;
    case #"hash_3f6eb64783282c6e":
      itemname = args[0];
      bundle = function_90c3e0c1fd55d6b6("<dev string:x19cb>" + itemname);
      item = function_77600f92048df72d(bundle, count);

      foreach(player in level.players) {
        player function_96119bed8ab4c5d9(item, undefined, 1, 1);
      }

      break;
    case #"hash_334c896e25dc8345":
      level thread function_ee032be27f0182d4();
      break;
    default:
      break;
  }
}

function private function_ee032be27f0182d4() {
  level endon(#"game_ended");
  lastupdatetime = gettime();
  waitframe();
  var_1adbe5dea1baa940 = gettime() - lastupdatetime;
  iprintlnbold("<dev string:x19ec>" + var_1adbe5dea1baa940);
}

function function_d29367b5476e2a65(bundle) {
  level endon(#"game_end");
  self endon(#"disconnect");

  if(!player::isreallyalive(self) || self.inlaststand) {
    return;
  }

  equip = level.equipment.table[bundle.ref];

  if(!isDefined(equip)) {
    return;
  }

  weap = equip.objweapon;

  if(!isDefined(weap)) {
    return;
  }

  result = weapon_utility::giveandfireoffhandreliable(weap);

  if(result) {
    onfiredcallback = equipment_mp::getcallback(bundle.ref, "<dev string:x19f9>");

    if(isDefined(onfiredcallback)) {
      self thread[[onfiredcallback]](bundle.ref, undefined, weap);
    }
  }
}

function function_75a879c121de2d99(var_44f90c98596a814d) {
  level endon(#"game_end");
  self endon(#"disconnect");

  if(!isDefined(self.var_71e0bfe5850d032d)) {
    self.var_71e0bfe5850d032d = 0;
  }

  self.var_71e0bfe5850d032d += var_44f90c98596a814d;

  if(isPlayer(self)) {
    iprintlnbold("<dev string:x1a01>" + self getentitynumber() + "<dev string:x17c>");
  }

  iprintlnbold("<dev string:x1a04>" + self.var_71e0bfe5850d032d);
  wait 1;
  self.var_71e0bfe5850d032d = max((self.var_71e0bfe5850d032d ?? 0) - var_44f90c98596a814d, 0);

  if(isPlayer(self)) {
    iprintlnbold("<dev string:x1a01>" + self getentitynumber() + "<dev string:x17c>");
  }

  iprintlnbold("<dev string:x1a04>" + self.var_71e0bfe5850d032d);
}

function spawn_all_items(args) {
  baseorigin = level.players[0].origin;
  baseangles = level.players[0].angles;
  forward = anglesToForward(baseangles);
  right = anglestoright(baseangles);
  maxcolumns = 20;
  columncount = maxcolumns * 2;
  stepdist = 30;
  typefilter = args ?? [];

  foreach(var_f66f1dda10d88e2 in level.commonitem.var_1a1b8354fa1e275c) {
    itembundle = getscriptbundle(var_f66f1dda10d88e2);
    itemtype = function_16e8c106491eeaca(itembundle);

    if(itemtype != "<dev string:x1a1c>" && (arraycontains(typefilter, itemtype) || typefilter.size == 0)) {
      origin = baseorigin + forward * stepdist * floor(columncount / maxcolumns) + right * stepdist * columncount % maxcolumns;
      columncount++;
      function_a87dc047f584d2c7(itembundle, origin, undefined, undefined, 1);
    }
  }
}

function private function_f898cd71cd3bac93() {
  level.var_3327cc6ea7faa2ba = !level.var_3327cc6ea7faa2ba;
  iprintlnbold(level.var_3327cc6ea7faa2ba ? "<dev string:x1a22>" : "<dev string:x1a41>");
}

# /