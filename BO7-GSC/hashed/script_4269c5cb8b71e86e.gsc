/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4269c5cb8b71e86e.gsc
**********************************************/

#using script_49e4a4c208f44b76;

#namespace purchasemenu;

function init() {
  level.purchasemenu = [];
  purchasemenulist = level.gametypebundle.purchasemenulist ?? level.gamemodebundle.purchasemenulist;
  mapinfo = getactivemapinfobundle();

  if(mapinfo.var_d2bd519e7bd218b6 && game_utility::function_21211f3255f8ea58()) {
    var_4de76ec5a4d231c = mapinfo.var_d2bd519e7bd218b6;
  } else if(mapinfo.var_58e3fe167604f088) {
    var_4de76ec5a4d231c = mapinfo.var_58e3fe167604f088;
  }

  var_683bce87d658b588 = undefined;

  if(var_4de76ec5a4d231c && isxhashasset(var_4de76ec5a4d231c)) {
    var_683bce87d658b588 = getscriptbundle(var_4de76ec5a4d231c);
  }

  if(isDefined(purchasemenulist)) {
    var_7670200ae2711ca9 = getscriptbundle(purchasemenulist);

    if(isDefined(level.var_73019dea778c47e6)) {
      var_7670200ae2711ca9 = getscriptbundle(level.var_73019dea778c47e6);
    }

    if(isDefined(var_7670200ae2711ca9) && isDefined(var_7670200ae2711ca9.purchasemenus)) {
      foreach(i, menu in var_7670200ae2711ca9.purchasemenus) {
        if(isDefined(menu.menuref)) {
          level.purchasemenu[menu.menuref] = function_7b1d4491df5154b1(menu.purchasemenu, var_683bce87d658b588);

          if(isDefined(level.purchasemenu[menu.menuref])) {
            level.purchasemenu[menu.menuref].id = i + 1;
            level.purchasemenu[menu.menuref].ref = menu.menuref;
          }
        }
      }
    }
  }
}

function function_74c280dc86aa8570(menuref, itemindex) {
  if(!(isDefined(menuref) && isDefined(itemindex) && isDefined(level.purchasemenu[menuref]))) {
    return;
  }

  item = level.purchasemenu[menuref].items[itemindex];

  if(!isDefined(item)) {
    return;
  }

  item_bundle = getscriptbundle(item.asset);

  if(isDefined(item_bundle)) {
    var_30f37d57a23dc69f = spawnStruct();
    var_30f37d57a23dc69f.cost = item_bundle.cost;
    var_30f37d57a23dc69f.scriptable_name = item_bundle.scriptablename;
    var_30f37d57a23dc69f.tier = item_bundle.tier;
    var_30f37d57a23dc69f.itemref = item_bundle.itemref;
    var_30f37d57a23dc69f.itemid = item_bundle.itemid;
    var_30f37d57a23dc69f.itemamount = item_bundle.itemamount;
    var_30f37d57a23dc69f.var_87bb7cc888933731 = item_bundle.var_87bb7cc888933731;
    var_30f37d57a23dc69f.maxstack = item_bundle.maxstack;
    var_30f37d57a23dc69f.category = item.category;
    var_30f37d57a23dc69f.var_b487b5b7ae379493 = item.var_b487b5b7ae379493;
    var_30f37d57a23dc69f.var_f5fec69ffd2456b2 = item.var_f5fec69ffd2456b2;
    var_30f37d57a23dc69f.globalindex = item.globalindex;
    var_30f37d57a23dc69f.var_7e02ec01953711b4 = item_bundle.var_7e02ec01953711b4;
    var_30f37d57a23dc69f.purchaselimit = item_bundle.purchaselimit;
    var_30f37d57a23dc69f.var_fd31b7199454f3b6 = item_bundle.var_fd31b7199454f3b6;
    var_92fb604c4fd89663 = level.purchasemenu[menuref].var_256445803195385a[item_bundle.var_f5fec69ffd2456b2];
    var_30f37d57a23dc69f.var_9281c8f5b1f3b37a = var_92fb604c4fd89663.var_9084bbdf86f67435 ?? level.purchasemenu[menuref].var_9084bbdf86f67435;
    var_30f37d57a23dc69f.var_ac7c10eb14c9d6e0 = var_92fb604c4fd89663.var_c86efb1efa075fb7 ?? level.purchasemenu[menuref].var_c86efb1efa075fb7;

    if(isDefined(item_bundle.currency)) {
      var_cfadee1896fda9ba = getscriptbundle(item_bundle.currency);

      if(isDefined(var_cfadee1896fda9ba)) {
        var_30f37d57a23dc69f.currency = var_cfadee1896fda9ba.currencyname;
      }
    }

    return var_30f37d57a23dc69f;
  }
}

function function_ba29e0b5529c347d(itemstruct) {
  if(isDefined(itemstruct) && isDefined(itemstruct.purchaseitem)) {
    itembundle = getscriptbundlefieldvalues(itemstruct.purchaseitem, [#"hash_933481706d639bc7", #"hash_b32a46624ffc3379"]);

    if(isDefined(itembundle)) {
      var_4ea60bdbc9318237 = isDefined(itembundle.dvaritem) && (!getdvarint(itembundle.dvaritem, 0) ?? 0);
      return !(itembundle.hideinmenu || var_4ea60bdbc9318237);
    }
  }

  return false;
}

function function_7b1d4491df5154b1(var_3758daba4278fb56, var_683bce87d658b588) {
  if(!isDefined(var_3758daba4278fb56)) {
    return;
  }

  var_24729d845f9dc3fb = spawnStruct();
  var_24729d845f9dc3fb.var_256445803195385a = [];
  var_24729d845f9dc3fb.items = [];
  var_97b3e9cf58ddeff5 = getscriptbundle(var_3758daba4278fb56);
  var_24729d845f9dc3fb.var_912dc9ccec6a110c = var_97b3e9cf58ddeff5.var_47f08be5559f4c77;
  var_24729d845f9dc3fb.var_8a64e37068076a47 = var_97b3e9cf58ddeff5.var_77c74a9d8054eb0e;
  var_24729d845f9dc3fb.var_518864f924edcfb6 = var_97b3e9cf58ddeff5.var_518864f924edcfb6;
  var_24729d845f9dc3fb.soundopenmenu = var_97b3e9cf58ddeff5.soundopenmenu;
  var_24729d845f9dc3fb.soundclosemenu = var_97b3e9cf58ddeff5.soundclosemenu;
  var_24729d845f9dc3fb.var_9084bbdf86f67435 = var_97b3e9cf58ddeff5.var_9084bbdf86f67435;
  var_24729d845f9dc3fb.var_c86efb1efa075fb7 = var_97b3e9cf58ddeff5.var_c86efb1efa075fb7;
  var_b487b5b7ae379493 = 1;

  if(isDefined(var_97b3e9cf58ddeff5.var_6a003cae79cda7a6)) {
    var_f692950beb613dfa = getscriptbundle(var_97b3e9cf58ddeff5.var_6a003cae79cda7a6);
    globalindex = 1;

    if(isDefined(var_f692950beb613dfa) && isDefined(var_f692950beb613dfa.var_8d6107fd79dbbce0)) {
      foreach(tab in var_f692950beb613dfa.var_8d6107fd79dbbce0) {
        var_246a3da0cced05b6 = getscriptbundle(tab.var_6465f12debc12fd3);

        if(isDefined(var_246a3da0cced05b6)) {
          var_92fb604c4fd89663 = spawnStruct();
          var_92fb604c4fd89663.asset = tab.var_6465f12debc12fd3;
          var_92fb604c4fd89663.index = var_b487b5b7ae379493;
          var_92fb604c4fd89663.ref = var_246a3da0cced05b6.ref;
          var_92fb604c4fd89663.items = [];

          if(isDefined(var_246a3da0cced05b6.var_45d4e63a65fca9f9)) {
            var_c03c92022f916c5f = getscriptbundle(var_246a3da0cced05b6.var_45d4e63a65fca9f9);
            var_f5fec69ffd2456b2 = 1;

            foreach(index, item in var_c03c92022f916c5f.purchaseitems) {
              if(function_ba29e0b5529c347d(item) && !function_84e37b7a39ef6268(item, var_683bce87d658b588)) {
                var_30f37d57a23dc69f = spawnStruct();
                var_30f37d57a23dc69f.asset = item.purchaseitem;
                var_30f37d57a23dc69f.var_b487b5b7ae379493 = var_b487b5b7ae379493;
                var_30f37d57a23dc69f.var_f5fec69ffd2456b2 = var_f5fec69ffd2456b2;
                var_30f37d57a23dc69f.globalindex = globalindex;
                var_30f37d57a23dc69f.category = var_246a3da0cced05b6.tabcategory;
                var_24729d845f9dc3fb.items[globalindex] = var_30f37d57a23dc69f;
                var_92fb604c4fd89663.items[var_f5fec69ffd2456b2] = var_30f37d57a23dc69f;
                var_f5fec69ffd2456b2++;
                globalindex++;
              }
            }
          }

          var_24729d845f9dc3fb.var_256445803195385a[var_b487b5b7ae379493] = var_92fb604c4fd89663;
        }

        var_b487b5b7ae379493 += 1;
      }
    }
  } else if(isDefined(var_97b3e9cf58ddeff5.var_ed999f84dad64edb)) {
    var_246a3da0cced05b6 = getscriptbundle(var_97b3e9cf58ddeff5.var_ed999f84dad64edb);

    if(isDefined(var_246a3da0cced05b6)) {
      var_92fb604c4fd89663 = spawnStruct();
      var_92fb604c4fd89663.asset = tab.var_6465f12debc12fd3;
      var_92fb604c4fd89663.index = var_b487b5b7ae379493;
      var_92fb604c4fd89663.items = [];
      var_92fb604c4fd89663.var_a041636c049c4d29 = var_246a3da0cced05b6.var_f3131a694e17bdc6;
      var_92fb604c4fd89663.var_80196322a0ec4782 = [];

      foreach(index, item in var_246a3da0cced05b6.var_b01239e8bca7a4f5) {
        if(item.omnvar) {
          var_92fb604c4fd89663.var_80196322a0ec4782[var_92fb604c4fd89663.var_80196322a0ec4782.size] = item.omnvar;
        }
      }

      if(isDefined(var_246a3da0cced05b6.var_45d4e63a65fca9f9)) {
        var_c03c92022f916c5f = getscriptbundle(var_246a3da0cced05b6.var_45d4e63a65fca9f9);
        globalindex = 1;

        foreach(index, item in var_c03c92022f916c5f.purchaseitems) {
          if(function_ba29e0b5529c347d(item) && !function_84e37b7a39ef6268(item, var_683bce87d658b588)) {
            var_30f37d57a23dc69f = spawnStruct();
            var_30f37d57a23dc69f.asset = item.purchaseitem;
            var_30f37d57a23dc69f.var_b487b5b7ae379493 = var_b487b5b7ae379493;
            var_30f37d57a23dc69f.var_f5fec69ffd2456b2 = globalindex;
            var_30f37d57a23dc69f.globalindex = globalindex;
            var_30f37d57a23dc69f.category = var_246a3da0cced05b6.tabcategory;
            var_24729d845f9dc3fb.items[globalindex] = var_30f37d57a23dc69f;
            var_92fb604c4fd89663.items[globalindex] = var_30f37d57a23dc69f;
            globalindex++;
          }
        }
      }

      var_24729d845f9dc3fb.var_256445803195385a[var_b487b5b7ae379493] = var_92fb604c4fd89663;
    }
  }

  return var_24729d845f9dc3fb;
}

function function_84e37b7a39ef6268(item, var_683bce87d658b588) {
  if(!isDefined(var_683bce87d658b588)) {
    return false;
  }

  foreach(var_8bbd723483194e66 in var_683bce87d658b588.purchaseitems) {
    if(var_8bbd723483194e66.purchaseitem == item.purchaseitem) {
      return true;
    }
  }

  return false;
}

function function_1196b529b4f34317(ref) {
  if(isDefined(ref)) {
    return level.purchasemenu[ref];
  }
}

function function_d63661fdf50e9aa7(ref, index) {
  if(isDefined(ref) && isDefined(index) && isDefined(level.purchasemenu[ref]) && isDefined(level.purchasemenu[ref].var_256445803195385a[index])) {
    return level.purchasemenu[ref].var_256445803195385a[index];
  }
}

function function_f67020f7ae260787(ref, index) {
  if(isDefined(ref) && isDefined(index) && isDefined(level.purchasemenu[ref]) && isDefined(level.purchasemenu[ref].items[index])) {
    return level.purchasemenu[ref].items[index];
  }
}

function function_cc7a4eca046e03ee(ref) {
  if(isDefined(ref) && isDefined(level.purchasemenu[ref])) {
    return level.purchasemenu[ref].var_518864f924edcfb6;
  }
}

function function_bc886ba2b8da88c(menuref, channel) {
  if(isDefined(channel) && isDefined(level.purchasemenu[menuref])) {
    return (level.purchasemenu[menuref].var_8a64e37068076a47 == channel);
  }

  return false;
}

function function_335906af77baf44a(var_9c657aff3a2d52cf, var_ff3d40bd876ddf5d) {
  self endon(#"death");
  level endon(#"game_ended");
  self endon(var_9c657aff3a2d52cf.var_8a64e37068076a47);
  self waittill(#"luinotifyserver", channel, value);

  if(channel == var_9c657aff3a2d52cf.var_8a64e37068076a47) {
    if(isDefined(var_ff3d40bd876ddf5d)) {
      waitframe();
      [[var_ff3d40bd876ddf5d]](self);
    }
  }
}

function function_93f934ea2f1c06f8(response) {
  waitframe();

  if(isDefined(self)) {
    self setclientomnvar("ui_purchasemenu_purchase_response", response);
    self setclientomnvar("ui_purchasemenu_purchase_response_notify", gettime());
  }
}