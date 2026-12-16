/*************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\loot\common_kiosk_data.gsc
*************************************************/

#using scripts\mp\currency.gsc;
#using scripts\common\utility;

#namespace namespace_3908d01dc9541d94;

function function_9d041619b6fccf18(var_c34be33e996e31b7) {
  if(isDefined(var_c34be33e996e31b7)) {
    var_c34be33e996e31b7 = tolower(var_c34be33e996e31b7);

    foreach(currentindex, var_7a972ebbd8010f53 in self.var_ecf0a5a3c0076f5a.buystationlist) {
      if(var_7a972ebbd8010f53.buystation == var_c34be33e996e31b7) {
        return currentindex;
      }
    }
  }
}

function function_bc4c6e4a3e7d611a(var_f6a02e3742d09c9a) {
  return self.var_ecf0a5a3c0076f5a.buystationlist[var_f6a02e3742d09c9a].buystation;
}

function function_57fdad70d0f27d87(itemref) {
  itemref = tolower(itemref);
  var_6a73797eb0031ca3 = function_59522d5874f8422a(itemref);
  assert(isDefined(var_6a73797eb0031ca3), "<dev string:x24>" + itemref + "<dev string:x3c>");
  return var_6a73797eb0031ca3.cost;
}

function initialize() {
  self.var_cd084a943bd584cf = [];
  self.var_ef21d9e3b9a382c8 = [];
  self.var_8f73a23c82a20d72 = [];
  self.var_7a972ebbd8010f53 = undefined;
  self.var_1214e3cb12e122a = [];
  var_dc5b379faf4ea2a1 = getmatchrulesdata("commonOption", "buyStationList");
  assert(var_dc5b379faf4ea2a1, "<dev string:x49>");
  self.var_ecf0a5a3c0076f5a = getscriptbundle("buystationlist:" + var_dc5b379faf4ea2a1);
  assert(self.var_ecf0a5a3c0076f5a, "<dev string:x6e>" + var_dc5b379faf4ea2a1 + "<dev string:x94>");
  var_7e7d0317c62f22e2 = getmatchrulesdata("commonOption", "buyStationItemList");
  assert(var_7e7d0317c62f22e2, "<dev string:xa0>");
  self.var_3439d17c39f493c9 = getscriptbundle("buystationitemlist:" + var_7e7d0317c62f22e2);
  assert(self.var_3439d17c39f493c9, "<dev string:xc9>" + var_7e7d0317c62f22e2 + "<dev string:x94>");
}

function function_70af9883d65d43fb(var_c34be33e996e31b7) {
  assert(isDefined(var_c34be33e996e31b7) && var_c34be33e996e31b7 != "<dev string:xf7>");
  var_c34be33e996e31b7 = tolower(var_c34be33e996e31b7);

  if(!function_7b35de08edb8257e(var_c34be33e996e31b7)) {
    function_7b41071a148cdb79(var_c34be33e996e31b7);
  }

  self.var_7a972ebbd8010f53 = var_c34be33e996e31b7;
}

function function_7b41071a148cdb79(var_c34be33e996e31b7) {
  var_c34be33e996e31b7 = tolower(var_c34be33e996e31b7);

  if(!isDefined(self.var_cd084a943bd584cf[var_c34be33e996e31b7]) && !isDefined(self.var_ef21d9e3b9a382c8[var_c34be33e996e31b7])) {
    self.var_cd084a943bd584cf[var_c34be33e996e31b7] = function_9da9718af8a09bb5(var_c34be33e996e31b7);
    function_79103bed8c26a944(var_c34be33e996e31b7);
  }
}

function function_c3950de54d46edf() {
  return self.var_cd084a943bd584cf;
}

function function_bf67e32fb61fec07(var_f6a02e3742d09c9a) {
  var_c34be33e996e31b7 = function_bc4c6e4a3e7d611a(var_f6a02e3742d09c9a);

  if(isDefined(var_c34be33e996e31b7) && !isDefined(self.var_ef21d9e3b9a382c8[var_c34be33e996e31b7])) {
    self.var_ef21d9e3b9a382c8[var_c34be33e996e31b7] = function_9da9718af8a09bb5(var_c34be33e996e31b7);
    function_79103bed8c26a944(var_c34be33e996e31b7);
  }
}

function function_f848553e07fc98a7() {
  mincost = undefined;

  foreach(var_ff4576368d3b0e10 in self.var_cd084a943bd584cf) {
    foreach(item in var_ff4576368d3b0e10["items"]) {
      if(item["cost"] <= 0) {
        continue;
      }

      if(!isDefined(mincost) || item["cost"] < mincost) {
        mincost = item["cost"];
      }
    }
  }

  return mincost;
}

function function_c6883cb97d900a3b(var_317f3ab12fa62d40) {
  foreach(buystation in self.var_cd084a943bd584cf) {
    var_a5c448d707ffda75 = buystation["items"][var_317f3ab12fa62d40];

    if(isDefined(var_a5c448d707ffda75)) {
      return true;
    }
  }

  return false;
}

function function_a1c1cc5cf66f2de9(itemref) {
  if(isDefined(itemref)) {
    return self.var_8f73a23c82a20d72[itemref];
  }
}

function function_a841bf1534cb9fa2(var_7a972ebbd8010f53, itemref) {
  assert(isDefined(var_7a972ebbd8010f53));
  var_8dab69edc4228476 = function_d6dc1c4751a512a3(self.var_cd084a943bd584cf, var_7a972ebbd8010f53);

  if(!isDefined(var_8dab69edc4228476)) {
    var_8dab69edc4228476 = function_d6dc1c4751a512a3(self.var_ef21d9e3b9a382c8, var_7a972ebbd8010f53);
  }

  itemdata = function_cd2fa022201b4702(itemref, var_8dab69edc4228476);
  return isDefined(itemdata) ? itemdata["cost"] : undefined;
}

function function_148539293b639735() {
  var_8dab69edc4228476 = self.var_cd084a943bd584cf[self.var_7a972ebbd8010f53];
  return var_8dab69edc4228476["index"];
}

function function_561b8e8b8ed4c18b(entryref) {
  itemref = self.var_1214e3cb12e122a[entryref];
  itemdata = isDefined(itemref) ? self.var_8f73a23c82a20d72[itemref] : undefined;
  return isDefined(itemdata) ? itemdata.index : undefined;
}

function function_74433c19fcc10b90(itemindex) {
  itemdata = undefined;

  foreach(itemdata in self.var_8f73a23c82a20d72) {
    if(itemdata.index == itemindex) {
      return function_a1c1cc5cf66f2de9(itemdata.ref);
    }
  }
}

function function_51fc0412ca4334bf() {
  return self.var_cd084a943bd584cf.size;
}

function function_5bc68da613540d2e(position) {
  index = 0;

  foreach(buystation in self.var_cd084a943bd584cf) {
    if(index == position) {
      return buystation["index"];
    }

    index++;
  }
}

function function_6a04888539a8ebbd(var_f6a02e3742d09c9a) {
  return isDefined(function_d6dc1c4751a512a3(self.var_cd084a943bd584cf, var_f6a02e3742d09c9a)) || isDefined(function_d6dc1c4751a512a3(self.var_ef21d9e3b9a382c8, var_f6a02e3742d09c9a));
}

function function_e7774bf19f7a50f5(var_f6a02e3742d09c9a) {
  var_8dab69edc4228476 = function_d6dc1c4751a512a3(self.var_cd084a943bd584cf, var_f6a02e3742d09c9a);

  if(!var_8dab69edc4228476) {
    var_8dab69edc4228476 = function_d6dc1c4751a512a3(self.var_ef21d9e3b9a382c8, var_f6a02e3742d09c9a);
  }

  return var_8dab69edc4228476;
}

function function_98010bc27337cc99(var_317f3ab12fa62d40) {
  itemref = self.var_1214e3cb12e122a[var_317f3ab12fa62d40];
  return isDefined(itemref) ? self.var_8f73a23c82a20d72[itemref] : undefined;
}

function private function_9da9718af8a09bb5(var_c34be33e996e31b7) {
  var_8dab69edc4228476 = [];
  var_f6a02e3742d09c9a = function_9d041619b6fccf18(var_c34be33e996e31b7);
  var_8dab69edc4228476["index"] = var_f6a02e3742d09c9a;
  var_8dab69edc4228476["ref"] = var_c34be33e996e31b7;
  var_8dab69edc4228476["items"] = [];
  var_8dab69edc4228476["itemFilter"] = 0;
  return var_8dab69edc4228476;
}

function private function_79103bed8c26a944(var_c34be33e996e31b7) {
  var_f45715438c3fbe15 = "buystationdef:" + var_c34be33e996e31b7;
  var_31084186548fc3f6 = getscriptbundle(var_f45715438c3fbe15);
  assert(var_31084186548fc3f6, "<dev string:xf8>" + var_c34be33e996e31b7 + "<dev string:x3c>");

  foreach(itembundle in var_31084186548fc3f6.buystationitemlist) {
    if(itembundle.var_b3f5bfdadbffc88c) {
      var_c0be5007ef61ea4f = [];

      foreach(randomitem in itembundle.var_e19aad06f80fb202) {
        var_c0be5007ef61ea4f[var_c0be5007ef61ea4f.size] = randomitem.buystationitem;
      }

      var_c0be5007ef61ea4f = arrayrandomize(var_c0be5007ef61ea4f);
      var_c0be5007ef61ea4f = utility::array_slice(var_c0be5007ef61ea4f, 0, itembundle.var_40a6dacbbc77ffbe);

      foreach(var_391f75ad82faa676 in itembundle.var_e19aad06f80fb202) {
        isRandomlySelected = arraycontains(var_c0be5007ef61ea4f, var_391f75ad82faa676.buystationitem);
        var_dd493b1f79ddf4da = function_8a72efda25e65e76(var_391f75ad82faa676, 1, isRandomlySelected);
        var_c90de5b517c311f0 = function_59522d5874f8422a(var_391f75ad82faa676.buystationitem);
        function_9f287f55fffbe06(var_c34be33e996e31b7, var_391f75ad82faa676.buystationitem, var_dd493b1f79ddf4da, var_c90de5b517c311f0);
      }

      continue;
    }

    var_a5c448d707ffda75 = function_8a72efda25e65e76(itembundle);
    var_6a73797eb0031ca3 = function_59522d5874f8422a(itembundle.buystationitem);
    function_9f287f55fffbe06(var_c34be33e996e31b7, itembundle.buystationitem, var_a5c448d707ffda75, var_6a73797eb0031ca3);
  }
}

function private function_8a72efda25e65e76(var_512baf0a78538115, var_778df059d2202ee2, isRandomlySelected) {
  var_a5c448d707ffda75 = [];
  var_a5c448d707ffda75["defaultStock"] = var_512baf0a78538115.stock;
  var_a5c448d707ffda75["hidden"] = var_512baf0a78538115.onlyfiresale;
  var_a5c448d707ffda75["cost"] = currency::function_ec2513654311fb07(var_512baf0a78538115.buystationitem) ?? var_512baf0a78538115.costoverride;

  if(var_778df059d2202ee2 && isDefined(isRandomlySelected)) {
    var_a5c448d707ffda75["isRandomlySelected"] = isRandomlySelected;
  }

  return var_a5c448d707ffda75;
}

function private function_59522d5874f8422a(var_2322a6ca41ecc92) {
  itemindex = undefined;

  foreach(index, currentitem in self.var_3439d17c39f493c9.buystationitemlist) {
    if(tolower(currentitem.buystationitem) == var_2322a6ca41ecc92) {
      itemindex = index;
      break;
    }
  }

  if(!isDefined(itemindex)) {
    println("<dev string:x116>" + var_2322a6ca41ecc92 + "<dev string:x11d>");
  }

  assert(isDefined(itemindex), "<dev string:x116>" + var_2322a6ca41ecc92 + "<dev string:x11d>");
  itembundlename = "buystationitem:" + var_2322a6ca41ecc92;
  itembundle = getscriptbundle(itembundlename);
  assert(itembundle, "<dev string:x147>" + itembundlename + "<dev string:x3c>");
  var_f67d8aee161ecf = spawnStruct();
  var_f67d8aee161ecf.entryref = var_2322a6ca41ecc92;
  var_f67d8aee161ecf.type = itembundle.type;
  var_f67d8aee161ecf.ref = itembundle.itemref;
  var_f67d8aee161ecf.var_50d7e70fb1e0a6c6 = itembundle.var_50d7e70fb1e0a6c6;
  var_f67d8aee161ecf.index = itemindex;
  var_f67d8aee161ecf.cost = currency::function_ec2513654311fb07(var_2322a6ca41ecc92) ?? itembundle.defaultcost;
  var_f67d8aee161ecf.firesalediscount = currency::function_fafed3d425170577(var_2322a6ca41ecc92) ?? itembundle.firesalediscount;
  return var_f67d8aee161ecf;
}

function private function_7b35de08edb8257e(var_c34be33e996e31b7) {
  return isDefined(self.var_cd084a943bd584cf[var_c34be33e996e31b7]);
}

function private function_9f287f55fffbe06(var_c34be33e996e31b7, itemref, var_a5c448d707ffda75, var_6a73797eb0031ca3) {
  if(isDefined(self.var_cd084a943bd584cf[var_c34be33e996e31b7])) {
    self.var_cd084a943bd584cf[var_c34be33e996e31b7]["items"][itemref] = var_a5c448d707ffda75;
  } else if(isDefined(self.var_ef21d9e3b9a382c8[var_c34be33e996e31b7])) {
    self.var_ef21d9e3b9a382c8[var_c34be33e996e31b7]["items"][itemref] = var_a5c448d707ffda75;
  }

  self.var_8f73a23c82a20d72[var_6a73797eb0031ca3.ref] = var_6a73797eb0031ca3;
  self.var_1214e3cb12e122a[itemref] = var_6a73797eb0031ca3.ref;
  function_f5adee05f7e58f75(itemref, var_6a73797eb0031ca3);
}

function private function_cd2fa022201b4702(itemref, buystation) {
  foreach(var_764e2820648e2b5d, currentitem in buystation["items"]) {
    if(var_764e2820648e2b5d == itemref) {
      return currentitem;
    }
  }
}

function private function_881a31e4367f49e5(entryref) {
  foreach(var_7a972ebbd8010f53 in self.var_cd084a943bd584cf) {
    currentitem = var_7a972ebbd8010f53["items"][entryref];

    if(currentitem) {
      return currentitem;
    }
  }
}

function private function_d6dc1c4751a512a3(buystations, var_f6a02e3742d09c9a) {
  foreach(buystation in buystations) {
    if(buystation["index"] == var_f6a02e3742d09c9a) {
      return buystation;
    }
  }
}