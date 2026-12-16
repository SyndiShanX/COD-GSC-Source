/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3a9d7a7cfee99885.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\common\devgui;

#namespace currency;

function init_currency() {
  function_1ab28d77783bb703();
  level thread function_8af51b6d273980d7();
}

function function_8af51b6d273980d7() {
  waitframe();
}

function function_1ab28d77783bb703() {
  if((isDefined(level.gametypebundle.pricelist) || isDefined(level.gametypebundle.pricelistoverride) || isDefined(level.gamemodebundle.pricelist)) && !isDefined(level.var_6a9a156c553a5fc2)) {
    if(isDefined(level.gametypebundle.pricelistoverride)) {
      level.var_6a9a156c553a5fc2 = getscriptbundle("pricelist:" + level.gametypebundle.pricelistoverride);
    } else {
      level.var_6a9a156c553a5fc2 = getscriptbundle("pricelist:" + level.gamemodebundle.pricelist);
    }

    level.var_6a9a156c553a5fc2.var_fea86f3cca51bbd1 = [];
    level.var_6a9a156c553a5fc2.var_a2ace489693274aa = [];
    assert(isDefined(level.var_6a9a156c553a5fc2.startcurrencies), "<dev string:x24>" + level.gamemodebundle.pricelist + "<dev string:x43>");

    foreach(var_c4eae8f31360e3aa in level.var_6a9a156c553a5fc2.startcurrencies) {
      if(!isDefined(level.var_6a9a156c553a5fc2.var_fea86f3cca51bbd1[var_c4eae8f31360e3aa.var_6ad697fcf31696bd])) {
        level.var_6a9a156c553a5fc2.var_fea86f3cca51bbd1[var_c4eae8f31360e3aa.var_6ad697fcf31696bd] = getscriptbundle("currency:" + var_c4eae8f31360e3aa.var_6ad697fcf31696bd);
      }
    }

    foreach(var_99d96192f08a7852 in level.var_6a9a156c553a5fc2.var_6d57fe60a29cffc6) {
      if(isDefined(var_99d96192f08a7852.var_1f8b0a4fc895be4a) && isDefined(var_99d96192f08a7852.var_a1973d13374bd69e)) {
        level.var_6a9a156c553a5fc2.var_a2ace489693274aa[var_99d96192f08a7852.var_1f8b0a4fc895be4a] = spawnStruct();
        level.var_6a9a156c553a5fc2.var_a2ace489693274aa[var_99d96192f08a7852.var_1f8b0a4fc895be4a].value = var_99d96192f08a7852.var_a1973d13374bd69e;
        level.var_6a9a156c553a5fc2.var_a2ace489693274aa[var_99d96192f08a7852.var_1f8b0a4fc895be4a].currency = var_99d96192f08a7852.var_b60e4cb0347ea4a;
      }
    }
  }
}

function function_87fbe1244fd5eddd() {
  return level.var_6a9a156c553a5fc2;
}

function get_currency_bundle(var_f1d332f131645380) {
  return level.var_6a9a156c553a5fc2.var_fea86f3cca51bbd1[var_f1d332f131645380];
}

function function_ad84292aa04c4412(str_currency) {
  if(isDefined(level.var_6a9a156c553a5fc2) && isDefined(level.var_6a9a156c553a5fc2.startcurrencies)) {
    foreach(var_c4eae8f31360e3aa in level.var_6a9a156c553a5fc2.startcurrencies) {
      if(isDefined(var_c4eae8f31360e3aa.var_6ad697fcf31696bd) && level.var_6a9a156c553a5fc2.var_fea86f3cca51bbd1[var_c4eae8f31360e3aa.var_6ad697fcf31696bd].currencyname == str_currency) {
        return (var_c4eae8f31360e3aa.var_2ebb7efc52363759 ?? 0);
      }
    }
  }
}

function function_9f81e184afb4d72b(var_c22b19f17c46f523) {
  return level.var_6a9a156c553a5fc2.var_a2ace489693274aa[var_c22b19f17c46f523];
}

function get_perk_machine_cost(str_perk) {
  var_432b0fbbed7ff7d3 = function_5601f3f2a935b26c(str_perk);

  if(!isDefined(var_432b0fbbed7ff7d3)) {
    return;
  }

  return var_432b0fbbed7ff7d3.perkmachinecost;
}

function function_445f3db498a93435(str_perk) {
  var_432b0fbbed7ff7d3 = function_5601f3f2a935b26c(str_perk);

  if(!isDefined(var_432b0fbbed7ff7d3)) {
    return #"essence";
  } else if(isDefined(var_432b0fbbed7ff7d3.perkmachinecurrency)) {
    var_f2a6b751461c5334 = get_currency_bundle(var_432b0fbbed7ff7d3.perkmachinecurrency);
    return var_f2a6b751461c5334.currencyname;
  }

  println("<dev string:x87>" + level.gamemodebundle.pricelist + "<dev string:xc7>" + str_perk + "<dev string:xcd>" + #"essence");
  return #"essence";
}

function private function_5601f3f2a935b26c(str_perk) {
  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();

  if(isDefined(var_7a97e315e1f0ab3e) && isDefined(var_7a97e315e1f0ab3e.var_5a1bb8415a6b535)) {
    foreach(var_7dd82a78763cb7ed in var_7a97e315e1f0ab3e.var_5a1bb8415a6b535) {
      if(var_7dd82a78763cb7ed.perkmachinename == str_perk) {
        return var_7dd82a78763cb7ed;
      }
    }

    println("<dev string:xde>" + level.gamemodebundle.pricelist + "<dev string:xc7>" + str_perk);
  }
}

function function_3200fc9e588e2b6d() {
  if(!isDefined(level.gamemodebundle.pricelist) && !isDefined(level.gametypebundle.pricelistoverride)) {
    return;
  }

  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();

  if(isDefined(var_7a97e315e1f0ab3e) && !isDefined(var_7a97e315e1f0ab3e.mysteryboxcost)) {
    var_7a97e315e1f0ab3e.mysteryboxcost = 0;
  }

  assert(isDefined(var_7a97e315e1f0ab3e.mysteryboxcost), "<dev string:x11b>" + level.gamemodebundle.pricelist);
  return var_7a97e315e1f0ab3e.mysteryboxcost;
}

function function_9d7a071b627c20d9() {
  if(!isDefined(level.gamemodebundle.pricelist)) {
    return;
  }

  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();
  assert(isDefined(var_7a97e315e1f0ab3e.var_86861ebcacd35236), "<dev string:x13a>" + level.gamemodebundle.pricelist);
  return var_7a97e315e1f0ab3e.var_86861ebcacd35236;
}

function function_f65547095e98ea22() {
  if(!isDefined(level.gamemodebundle.pricelist)) {
    return;
  }

  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();
  assert(isDefined(var_7a97e315e1f0ab3e.var_2165943790ea2cdf), "<dev string:x13a>" + level.gamemodebundle.pricelist);
  return var_7a97e315e1f0ab3e.var_2165943790ea2cdf;
}

function function_5449c12bd2faa7f3() {
  if(!isDefined(level.gamemodebundle.pricelist) && !isDefined(level.gametypebundle.pricelistoverride)) {
    return;
  }

  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();
  var_f2a6b751461c5334 = get_currency_bundle(var_7a97e315e1f0ab3e.mysteryboxcurrency);
  assert(isDefined(var_7a97e315e1f0ab3e.mysteryboxcurrency) && isDefined(var_f2a6b751461c5334.currencyname), "<dev string:x163>" + level.gamemodebundle.pricelist);
  return var_f2a6b751461c5334.currencyname;
}

function function_765b897e3a774cd5() {
  if(!isDefined(level.gamemodebundle.pricelist)) {
    return;
  }

  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();

  if(isDefined(var_7a97e315e1f0ab3e) && !isDefined(var_7a97e315e1f0ab3e.var_89e3779bf06228e)) {
    var_7a97e315e1f0ab3e.var_89e3779bf06228e = 3000;
  }

  assert(isDefined(var_7a97e315e1f0ab3e.var_89e3779bf06228e), "<dev string:x185>" + level.gamemodebundle.pricelist);
  return var_7a97e315e1f0ab3e.var_89e3779bf06228e;
}

function function_624fc9fb23bd8e0b() {
  if(!isDefined(level.gamemodebundle.pricelist)) {
    return;
  }

  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();
  var_f2a6b751461c5334 = get_currency_bundle(var_7a97e315e1f0ab3e.gunbenchcurrency);
  assert(isDefined(var_7a97e315e1f0ab3e.gunbenchcurrency) && isDefined(var_f2a6b751461c5334.currencyname), "<dev string:x1ab>" + level.gamemodebundle.pricelist);
  return var_f2a6b751461c5334.currencyname;
}

function private function_abdf264f64680a06(var_df3ae7416ed41f4c) {
  if(!isDefined(var_df3ae7416ed41f4c)) {
    return;
  }

  var_df3ae7416ed41f4c = tolower(var_df3ae7416ed41f4c);

  if(!isDefined(level.gamemodebundle.pricelist)) {
    return;
  }

  var_7a97e315e1f0ab3e = function_87fbe1244fd5eddd();

  if(isDefined(var_7a97e315e1f0ab3e) && isDefined(var_7a97e315e1f0ab3e.var_aa7c2ec2dfbcf89c)) {
    foreach(var_b8e2a21e1cc48a4b in var_7a97e315e1f0ab3e.var_aa7c2ec2dfbcf89c) {
      if(isDefined(var_b8e2a21e1cc48a4b.var_1c15a1c0f3344616) && tolower(var_b8e2a21e1cc48a4b.var_1c15a1c0f3344616) == var_df3ae7416ed41f4c) {
        return var_b8e2a21e1cc48a4b;
      }
    }
  }
}

function function_ec2513654311fb07(var_df3ae7416ed41f4c) {
  var_b8e2a21e1cc48a4b = function_abdf264f64680a06(var_df3ae7416ed41f4c);

  if(!isDefined(var_b8e2a21e1cc48a4b)) {
    return;
  }

  return var_b8e2a21e1cc48a4b.var_df3da4c7c0bb508;
}

function function_fafed3d425170577(var_df3ae7416ed41f4c) {
  var_b8e2a21e1cc48a4b = function_abdf264f64680a06(var_df3ae7416ed41f4c);

  if(!isDefined(var_b8e2a21e1cc48a4b)) {
    return;
  }

  return var_b8e2a21e1cc48a4b.var_dfe4d823a70dc93;
}

function function_2570aaa28fdae0ad(var_df3ae7416ed41f4c) {
  var_b8e2a21e1cc48a4b = function_abdf264f64680a06(var_df3ae7416ed41f4c);

  if(!isDefined(var_b8e2a21e1cc48a4b)) {
    return;
  }

  var_f2a6b751461c5334 = get_currency_bundle(var_b8e2a21e1cc48a4b.var_3de64a8d5d2f4ca6);
  assert(isDefined(var_b8e2a21e1cc48a4b.var_3de64a8d5d2f4ca6) && isDefined(var_f2a6b751461c5334.currencyname), "<dev string:x1ca>" + level.gamemodebundle.pricelist + "<dev string:xc7>" + var_df3ae7416ed41f4c);
  return var_f2a6b751461c5334.currencyname;
}

function function_6c07a4b577bcf190(currencytype, getfunc, setfunc, addfunc, subfunc, buysound, denysound) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  if(isDefined(level.currency[currencytype])) {
    assert("<dev string:x1f1>" + currencytype + "<dev string:x1fc>");
    return;
  } else if(!isDefined(level.currency)) {
    level.currency = [];
  }

  currencystruct = spawnStruct();
  level.currency[currencytype] = currencystruct;
  level.currency[currencytype].currencytype = currencytype;
  level.currency[currencytype].getfunc = getfunc;
  level.currency[currencytype].setfunc = setfunc;
  level.currency[currencytype].addfunc = addfunc;
  level.currency[currencytype].subfunc = subfunc;
  level.currency[currencytype].buysound = buysound;
  level.currency[currencytype].denysound = denysound;

  level thread function_3ef7a9e4252244d2(currencytype);

  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"give_currency", &function_e1c87ce591c8703f);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"remove_currency", &function_bb16f9b8221dfcf8);
}

function init_player_currency(currencytype, startingamount = 0) {
  if(!isPlayer(self)) {
    assert("<dev string:x210>");
    return;
  }

  set_currency_amount(currencytype, startingamount);

  if(getdvarint(@ "hash_bc19129b877ec86b", 0)) {
    thread function_2e7735ffe5fae79a(self.currency.size, currencytype);
  }
}

function add_currency_amount(currencytype, amount, reason, item) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  if(!isDefined(amount)) {
    assert(isDefined(amount));
    return;
  }

  originalamount = amount;

  if(isDefined(level.currency[currencytype].addfunc)) {
    self[[level.currency[currencytype].addfunc]](amount);
  } else {
    function_9f4bd7c92079e530(amount, currencytype);
  }

  sparams = spawnStruct();
  sparams.originalamount = originalamount;
  sparams.currencytype = currencytype;
  sparams.amount = amount;
  sparams.reason = reason;

  if(isDefined(item)) {
    sparams.var_86e1dfe484f8411a = item.var_86e1dfe484f8411a;
    sparams.originalowner = item.originalowner;
  }

  callback::callback("currency_add", sparams);
}

function function_9f4bd7c92079e530(amount, currencytype) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  currencyamount = get_currency_amount(currencytype);
  newamount = currencyamount + amount;

  if(amount > 0 && newamount < currencyamount) {
    newamount = 2147483647;
  }

  if(newamount < 0) {
    newamount = 0;
  }

  if(newamount > 999999) {
    newamount = 999999;
  }

  set_currency_amount(currencytype, newamount);
}

function function_b5fe1e05c892a7f3(currencytype, amount, reason, info) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  if(!isDefined(amount)) {
    assert(isDefined(amount));
    return;
  }

  originalamount = amount;

  if(isDefined(level.currency[currencytype].subfunc)) {
    self[[level.currency[currencytype].subfunc]](amount);
  } else {
    function_febbc9c4dd840bf9(amount, currencytype);
  }

  sparams = spawnStruct();
  sparams.originalamount = originalamount;
  sparams.currencytype = currencytype;
  sparams.amount = amount;
  sparams.reason = reason;
  sparams.info = info;
  callback::callback("currency_sub", sparams);
}

function function_febbc9c4dd840bf9(amount, currencytype) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  currencyamount = get_currency_amount(currencytype);
  newamount = currencyamount - amount;

  if(amount < 0 && newamount < currencyamount) {
    newamount = 2147483647;
  }

  if(newamount < 0) {
    newamount = 0;
  }

  if(newamount > 999999) {
    newamount = 999999;
  }

  set_currency_amount(currencytype, newamount);
}

function set_currency_amount(currencytype, amount, reason) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  if(!isDefined(amount)) {
    assert(isDefined(amount));
    return;
  }

  if(amount > 999999) {
    amount = 999999;
  }

  originalamount = amount;

  if(isDefined(currencytype) && isDefined(self.currency[currencytype])) {
    originalamount = self.currency[currencytype];
  }

  var_edea9c74ef8011c9 = level.currency[currencytype].setfunc;

  if(isDefined(var_edea9c74ef8011c9)) {
    self[[var_edea9c74ef8011c9]](amount);
  } else {
    function_794c6e82017f38c3(amount, currencytype);
  }

  sparams = {
    #reason: reason, #amount: amount, #currencytype: currencytype, #originalamount: originalamount
  };
  callback::callback("currency_set", sparams);
}

function function_794c6e82017f38c3(amount, currencytype) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  if(amount > 999999) {
    amount = 999999;
  }

  self.currency[currencytype] = amount;
}

function get_currency_amount(currencytype) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  if(isDefined(level.currency[currencytype].getfunc)) {
    return [[level.currency[currencytype].getfunc]]();
  }

  return function_d47628fc4e0a8097(currencytype);
}

function function_d47628fc4e0a8097(currencytype) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  return self.currency[currencytype] ?? 0;
}

function function_a1686337d9f29f1f(currencytype, cost) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  var_6e4a90cf55f64cdc = 0;
  var_8515083f33595166 = get_currency_amount(currencytype);

  if(cost <= var_8515083f33595166) {
    var_6e4a90cf55f64cdc = 1;
  }

  return var_6e4a90cf55f64cdc;
}

function attempt_purchase(currencytype, cost, var_a69a10c341243ee4, var_b0e45e3c0826f9ad, reason, info, b_rumble) {
  if(isstring(currencytype)) {
    currencytype = getxhash(currencytype);
  }

  if(function_a1686337d9f29f1f(currencytype, cost)) {
    function_b5fe1e05c892a7f3(currencytype, cost, reason, info);

    if(b_rumble && isPlayer(self)) {
      self playRumbleOnEntity("use_interact");
    }

    if(isDefined(level.currency[currencytype].buysound) && !var_a69a10c341243ee4) {
      self playsoundtoplayer(level.currency[currencytype].buysound, self);
    }

    if(!isDefined(self.pers["currency_spent"])) {
      self.pers["currency_spent"] = cost;
    } else {
      self.pers["currency_spent"] = self.pers["currency_spent"] + cost;
    }

    return 1;
  }

  if(isDefined(level.currency[currencytype].denysound) && !var_b0e45e3c0826f9ad) {
    self playsoundtoplayer(level.currency[currencytype].denysound, self);
  }

  return 0;
}

function function_b7278fa075eb5dc4(currencytype, namestring) {
  level.currency[currencytype].displayname = namestring;
}

function function_2e7735ffe5fae79a(var_64b9918b6228184b, currencytype) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  var_569a4a842916dd45 = newclienthudelem(self);
  var_569a4a842916dd45.x = -20;
  var_569a4a842916dd45.y = 380 - 15 * var_64b9918b6228184b;
  var_569a4a842916dd45.alignx = "center";
  var_569a4a842916dd45.aligny = "top";
  var_569a4a842916dd45.vertalign = "fullscreen";
  var_569a4a842916dd45.horizalign = "fullscreen";
  var_569a4a842916dd45.font = "smallfixed";
  var_569a4a842916dd45.fontscale = 0.75;
  var_6f9a7c853d557236 = newclienthudelem(self);
  var_6f9a7c853d557236.x = 60;
  var_6f9a7c853d557236.y = 380 - 15 * var_64b9918b6228184b;
  var_6f9a7c853d557236.alignx = "center";
  var_6f9a7c853d557236.aligny = "top";
  var_6f9a7c853d557236.vertalign = "fullscreen";
  var_6f9a7c853d557236.horizalign = "fullscreen";
  var_6f9a7c853d557236.font = "smallfixed";
  var_6f9a7c853d557236.fontscale = 0.75;

  while(true) {
    if(currencytype == #"essence") {
      var_569a4a842916dd45 settext(&"shared_hintstrings/currency_hudelem_essence");
      var_6f9a7c853d557236 setvalue(self.currency[#"essence"]);
    } else if(currencytype == #"salvage") {
      var_569a4a842916dd45 settext(&"shared_hintstrings/currency_hudelem_salvage");
      var_6f9a7c853d557236 setvalue(self.currency[#"salvage"]);
    } else if(currencytype == #"rare_salvage") {
      var_569a4a842916dd45 settext(&"shared_hintstrings/currency_hudelem_rare_salvage");
      var_6f9a7c853d557236 setvalue(self.currency[#"rare_salvage"]);
    } else if(isDefined(level.currency[currencytype].displayname)) {
      var_569a4a842916dd45 settext(level.currency[currencytype].displayname);
      var_6f9a7c853d557236 setvalue(self.currency[currencytype]);
    }

    waitframe();
  }
}

function function_e1c87ce591c8703f(params) {
  currency_type = getxhash(params[0]);

  foreach(player in level.players) {
    if(isDefined(level.currency[currency_type])) {
      player add_currency_amount(currency_type, 10000);
      continue;
    }

    iprintln(currency_type + " is not a valid currency in this mode");
  }
}

function function_bb16f9b8221dfcf8(params) {
  currency_type = getxhash(params[0]);

  foreach(player in level.players) {
    if(isDefined(level.currency[currency_type])) {
      player function_b5fe1e05c892a7f3(currency_type, 10000);
      continue;
    }

    iprintln(currency_type + " is not a valid currency in this mode");
  }
}

function function_3ef7a9e4252244d2(currency_type) {
  currencyname = getxhashsourcename(currency_type);
  devgui::function_9082edeb5db93280("<dev string:x222>");
  devgui::function_cd4e263c1f3018ae("<dev string:x232>" + currencyname, "<dev string:x23c>" + currencyname, &function_e1c87ce591c8703f, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x24f>" + currencyname, "<dev string:x25b>" + currencyname, &function_bb16f9b8221dfcf8, 0);
  devgui::function_77df7fe7dd273e10();
}

# /