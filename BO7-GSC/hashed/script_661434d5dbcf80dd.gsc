/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_661434d5dbcf80dd.gsc
**********************************************/

#using script_4f9ce8d249a99f4a;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\weapon;
#using scripts\mp\ammorestock;
#using scripts\mp\armor;
#using scripts\mp\damagefeedback;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_ammo;

#namespace namespace_263eda46b6c7ce3f;

function function_9e771b5cabdaeaea() {
  if(isDefined(level.var_c29d903007598945)) {
    return;
  }

  var_f6f58555e4c9f207 = getscriptbundle("ammopouch:ob_ammopouch_sat_ob");

  if(!isDefined(var_f6f58555e4c9f207)) {
    var_f6f58555e4c9f207 = spawnStruct();
  }

  if(!isDefined(var_f6f58555e4c9f207.var_4ab877bbd93ce488)) {
    var_f6f58555e4c9f207.var_4ab877bbd93ce488 = 0;
  }

  if(!isDefined(var_f6f58555e4c9f207.var_f953adc14f7f8d55)) {
    var_f6f58555e4c9f207.var_f953adc14f7f8d55 = 0;
  }

  if(!isDefined(var_f6f58555e4c9f207.var_349245f662457238)) {
    var_f6f58555e4c9f207.var_349245f662457238 = 0;
  }

  if(!isDefined(var_f6f58555e4c9f207.var_fa8630d5f67bc53c)) {
    var_f6f58555e4c9f207.var_fa8630d5f67bc53c = 0;
  }

  if(!isDefined(var_f6f58555e4c9f207.despawntime)) {
    var_f6f58555e4c9f207.despawntime = 0;
  }

  if(!isDefined(var_f6f58555e4c9f207.var_6927abae739b791c)) {
    var_f6f58555e4c9f207.var_6927abae739b791c = 0;
  }

  if(!isDefined(var_f6f58555e4c9f207.var_8623b5e4b5cd5d3b)) {
    var_f6f58555e4c9f207.var_8623b5e4b5cd5d3b = 0;
  }

  level callback::add("on_zombie_ai_killed", &on_zombie_ai_killed);
  level callback::add(#"on_ai_killed", &function_2be36dfdd05dbb47);
  level.var_c29d903007598945 = spawnStruct();
  level.var_c29d903007598945.ammopouchitem = var_f6f58555e4c9f207.ammopouchitem;
  level.var_c29d903007598945.var_4ab877bbd93ce488 = var_f6f58555e4c9f207.var_4ab877bbd93ce488;
  level.var_c29d903007598945.var_f953adc14f7f8d55 = var_f6f58555e4c9f207.var_f953adc14f7f8d55;
  level.var_c29d903007598945.var_349245f662457238 = var_f6f58555e4c9f207.var_349245f662457238;
  level.var_c29d903007598945.var_fa8630d5f67bc53c = var_f6f58555e4c9f207.var_fa8630d5f67bc53c;
  level.var_c29d903007598945.despawntime = var_f6f58555e4c9f207.despawntime;
  level.var_c29d903007598945.var_6927abae739b791c = var_f6f58555e4c9f207.var_6927abae739b791c;
  level.var_c29d903007598945.var_8623b5e4b5cd5d3b = var_f6f58555e4c9f207.var_8623b5e4b5cd5d3b;
  level.var_c29d903007598945.var_b3b6a3295277efb1 = var_f6f58555e4c9f207.var_b3b6a3295277efb1;
  level.var_c29d903007598945.var_8be5c57519ba97a4 = var_f6f58555e4c9f207.var_8be5c57519ba97a4;
  level.var_c29d903007598945.lootid = common_item::function_779887309ec71dfe(getscriptbundle("itemspawnentry:ob_sat_item_ammo"));
  level.var_2a6848e6c6b9d7ba = throttle::throttle_initialize("ammopouch_drop", 1, level.framedurationseconds);
  utility::registersharedfunc(#"hash_290842cd1c5943df", #"hash_b6532a3f8b371b6d", &function_a207ce137256ca05);
  utility::registersharedfunc(#"hash_290842cd1c5943df", #"refill_ammo", &function_17d4f1d3a6015c7f);
  utility::registersharedfunc(#"gamemode", #"hash_1d6ce49bbd2c11e5", &function_63a03b7952799bb8);
}

function function_1d26c75ee282c588() {
  common_item::function_4b30c091d3b04a25("ammo");
  common_item::function_84174b793b5fe9a7("ammo", #"use", &function_17d4f1d3a6015c7f);
  common_item::function_84174b793b5fe9a7("ammo", #"hash_7e229a719d57bfe1", &function_a207ce137256ca05);
  common_item::function_84174b793b5fe9a7("ammo", #"hash_9e49dfaa7c147654", &function_a207ce137256ca05);
  common_item::function_84174b793b5fe9a7("ammo", #"database_additem", &item_ammo::function_87d214afcb21b724);
}

function function_63a03b7952799bb8(instance, part, state, player, bautouse, usestring) {
  assert(issubstr(part, "<dev string:x24>"));
  result = ammorestock(player, instance);

  if(result == 1) {
    thread ammorestock::ammorestock_disableusefortime(instance, player, 0.1);
    thread ammorestock::function_2c7ced6e527ed331(player, instance, getdvarint(@ "ammorestockcooldown", 20));
    return;
  }

  if(result == 0) {
    thread ammorestock::ammorestock_disableusefortime(instance, player, 0.1);
    return;
  }

  thread ammorestock::ammorestock_disableusefortime(instance, player, 0.1);
}

function private ammorestock(player, instance) {
  player endon(#"death_or_disconnect");
  guid = player player::getuniqueid();

  if(!isDefined(level.var_c95a4556478f1db8[guid])) {
    level.var_c95a4556478f1db8[guid] = [];
  }

  if(level.var_c95a4556478f1db8[guid][instance.index]) {
    player hud_message::showerrormessage(%"mp_ingame_only/ammo_restock_on_cooldown", int((level.var_c95a4556478f1db8[guid][instance.index] - gettime()) / 1000));
    player playlocalsound("fly_pickup_deny");
    return 2;
  }

  var_d1f84487d38a5d5b = 0;

  if(isusingmatchrulesdata()) {
    var_d1f84487d38a5d5b = getdvarint(@ "ammorestockmaxequipment", getmatchrulesdata("commonOption", "ammoRestockMaxEquipment"));
  }

  var_14ead2f28e138726 = player function_14ead2f28e138726();
  var_1ea7282f498205a0 = var_d1f84487d38a5d5b && player equipment_mp::function_1ea7282f498205a0();
  var_b343432f7bbf6d5f = !player armor::function_917d57b2f6b9d879();

  if(!var_14ead2f28e138726 && !var_b343432f7bbf6d5f && !var_1ea7282f498205a0) {
    player hud_message::showerrormessage(%"mp_ingame_only/ammo_restock_stock_full");
    player playlocalsound("fly_pickup_deny");
    return 0;
  }

  var_4c48fad50fa1fc28 = [];

  if(var_b343432f7bbf6d5f) {
    var_d438b13846ff25d9 = player function_94d6e6933b497cec();

    if(var_14ead2f28e138726) {
      var_4c48fad50fa1fc28[var_4c48fad50fa1fc28.size] = {
        #count: 1, #ref: "brloot_ammo_ob_sat"};
    } else {
      var_4c48fad50fa1fc28[var_4c48fad50fa1fc28.size] = var_d438b13846ff25d9;
    }
  }

  if(var_14ead2f28e138726) {
    var_52226a7f0df824f5 = 0;

    if(isusingmatchrulesdata()) {
      var_52226a7f0df824f5 = getdvarint(@ "hash_ffdcf3aa9cb235fe", getmatchrulesdata("commonOption", "ammoRestockMaxAmmo"));
    }

    var_c87ff3d3adc8b3e9 = player refillammo(var_52226a7f0df824f5);
  }

  if(var_1ea7282f498205a0) {
    var_8fe84967dae1654f = player equipment_mp::function_45c3c3f7df352e9f();
    var_4c48fad50fa1fc28 = arraycombine(var_4c48fad50fa1fc28, var_8fe84967dae1654f);
  }

  player damagefeedback::hudicontype("br_ammo");

  if(utility::issharedfuncdefined(#"game", #"showstocklootfeed")) {
    level thread[[utility::getsharedfunc(#"game", #"showstocklootfeed")]](player, var_4c48fad50fa1fc28);
  }

  player playlocalsound("fly_pickup_ammo_gen");
  return 1;
}

function private function_5ef2eb1bb4dacb37() {
  var_41dcb4a8e7461a0b = 0;

  if(isusingmatchrulesdata()) {
    var_41dcb4a8e7461a0b = getdvarint(@ "ammorestockallowsuperweapons", getmatchrulesdata("commonOption", "ammoRestockAllowSuperWeapons"));
  }

  var_f3f1ae1911b3c3c6 = self.primaryinventory;
  temparray = [];

  foreach(item in var_f3f1ae1911b3c3c6) {
    if(!weapon::ismeleeonly(item) && (var_41dcb4a8e7461a0b || !weapon::issuperweapon(item)) && !weapon::iskillstreakweapon(item) && !weapon::isgamemodeweapon(item)) {
      temparray[temparray.size] = item;
    }
  }

  return temparray;
}

function private function_94d6e6933b497cec() {
  platecount = armor::function_22290101992e4874();
  platemax = armor::function_db9ebf086f67fe92();

  if(platecount >= platemax) {
    return;
  }

  var_f7c4220e45e080f5 = platemax - platecount;
  armor::function_164c824617d7e8d7(var_f7c4220e45e080f5);
  armor::function_df9c3f3288ff004f(var_f7c4220e45e080f5);
  fakepickup = {};
  fakepickup.count = var_f7c4220e45e080f5;
  fakepickup.ref = "equip_armorplate";
  return fakepickup;
}

function private function_14ead2f28e138726() {
  var_f3f1ae1911b3c3c6 = function_5ef2eb1bb4dacb37();

  foreach(weaponobj in var_f3f1ae1911b3c3c6) {
    if(weapon::function_33e74163843b348e(weaponobj)) {
      if(self getweaponammoclip(weaponobj) < weaponclipsize(weaponobj)) {
        continue;
      }
    }

    if(self getweaponammostock(weaponobj) < weaponmaxammo(weaponobj)) {
      return true;
    }

    if(weaponobj.hasalternate) {
      weaponaltobj = weaponobj getaltweapon();

      if(self getweaponammostock(weaponaltobj) < weaponmaxammo(weaponaltobj)) {
        return true;
      }
    }

    if(level.var_27a577c921d994b1 && weaponobj.reloaddisabled) {
      return true;
    }
  }

  return false;
}

function on_zombie_ai_killed(sparams) {
  if(isPlayer(sparams.eattacker) && !self.var_a13bed1ac47e1b2c) {
    function_42269be08d49e701(sparams.smeansofdeath, sparams.eattacker);
  }
}

function function_2be36dfdd05dbb47(sparams) {
  if(isPlayer(sparams.eattacker) && self.var_b6fba264632f0984 != "despawn") {
    if(self.unittype == "soldier" || self.unittype == "juggernaut") {
      function_42269be08d49e701(sparams.smeansofdeath, sparams.eattacker);
    }
  }
}

function function_42269be08d49e701(smeansofdeath, eattacker) {
  if(self.var_a13bed1ac47e1b2c || self.var_66f3cbed3259b86f || !getdvarint(@ "hash_ab61a3c338b17bdf", 1)) {
    return;
  }

  if(!isDefined(level.var_c29d903007598945.ammopouchitem)) {
    return;
  }

  unittype = self.unittype ?? "default";
  origin = self.origin;
  angles = self.angles;
  var_3d166d714869e1c = spawnStruct();
  throttle::throttle_wait_in_queue(level.var_2a6848e6c6b9d7ba, var_3d166d714869e1c);
  var_9fbd1578e3fe4f90 = {
    #var_ddc04754c8c96d14: level.var_c29d903007598945.var_349245f662457238, #var_3b40d48b1fb3042e: level.var_c29d903007598945.var_f953adc14f7f8d55, #var_523f42d5076356fa: level.var_c29d903007598945.var_4ab877bbd93ce488, #var_f8356bb1b823bbb2: level.var_c29d903007598945.var_b3b6a3295277efb1, #execution: level.var_c29d903007598945.var_fa8630d5f67bc53c, #var_785ae9750b5379e6: level.var_c29d903007598945.var_8be5c57519ba97a4
  };
  eattacker callback::callback(#"hash_e62e1bb16840185b", var_9fbd1578e3fe4f90);
  var_875f75b02102b6ee = 0;

  if(smeansofdeath == "MOD_EXECUTION") {
    if(unittype == "soldier") {
      var_875f75b02102b6ee = var_9fbd1578e3fe4f90.var_785ae9750b5379e6;
    } else {
      var_875f75b02102b6ee = var_9fbd1578e3fe4f90.execution;
    }
  } else {
    regiondifficulty = "difficulty_easy";

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](origin) ?? "difficulty_easy";
    }

    if(unittype == "soldier") {
      var_875f75b02102b6ee = var_9fbd1578e3fe4f90.var_f8356bb1b823bbb2;
    } else {
      var_875f75b02102b6ee = var_9fbd1578e3fe4f90.var_523f42d5076356fa;

      if(regiondifficulty == "difficulty_normal") {
        var_875f75b02102b6ee = var_9fbd1578e3fe4f90.var_3b40d48b1fb3042e;
      } else if(regiondifficulty == "difficulty_hard" || regiondifficulty == "difficulty_darkaether" || regiondifficulty == "difficulty5" || regiondifficulty == "difficulty6") {
        var_875f75b02102b6ee = var_9fbd1578e3fe4f90.var_ddc04754c8c96d14;
      }
    }

    if(regiondifficulty) {
      dvarvalue = getdvarint(hashcat(@ "hash_a8d91c7cdcddba93", unittype, "__", regiondifficulty), var_875f75b02102b6ee);
      var_875f75b02102b6ee = max(var_875f75b02102b6ee, dvarvalue);
    }
  }

  if(getdvarint(@ "hash_c07d7234e05a5d98", 0)) {
    var_875f75b02102b6ee = 100;
  }

  if(utility::percent_chance(var_875f75b02102b6ee)) {
    itembundle = getscriptbundle("itemspawnentry:" + level.var_c29d903007598945.ammopouchitem);
    spawnoptions = common_item::function_65c7b093a7001815(origin);
    spawnoptions.spawningent = self;
    item = common_item::function_61c2c0251e742ffd(itembundle, 1, spawnoptions);
    params = {
      #itemname: level.var_c29d903007598945.ammopouchitem, #itembundle: itembundle, #item: item, #eattacker: eattacker
    };
    callback::callback("on_ammo_pouch_drop", params);
  }
}

function function_a207ce137256ca05(var_f35ca3abacda4f11, item, auto_pickup, var_a0f59cb55797bb59) {
  if(!isPlayer(self)) {
    return false;
  }

  if(function_14ead2f28e138726()) {
    return true;
  }

  if(function_b343432f7bbf6d5f()) {
    return true;
  }

  return callback::response(0, #"hash_fcba9f2f6c8d442d") ?? 0;
}

function private function_b343432f7bbf6d5f(var_f35ca3abacda4f11, item, auto_pickup, var_a0f59cb55797bb59) {
  if(!isPlayer(self)) {
    return false;
  }

  platecount = armor::function_22290101992e4874();
  platemax = armor::function_db9ebf086f67fe92();
  return platecount < platemax;
}

function private refillammo(var_186b607865d4bb57 = 0) {
  var_f3f1ae1911b3c3c6 = function_5ef2eb1bb4dacb37();

  foreach(var_ab13966355ea575f in var_f3f1ae1911b3c3c6) {
    var_be116b49a96aa33c = max(weaponmaxammo(var_ab13966355ea575f), var_ab13966355ea575f.clipsize);
    currentstockammo = self getweaponammostock(var_ab13966355ea575f);
    var_2d70885b0a191e9e = 1;
    var_ee05e3e5fc50b6be = 1;

    if(!var_186b607865d4bb57) {
      var_2d70885b0a191e9e = level.var_c29d903007598945.var_6927abae739b791c / 100;
      var_ee05e3e5fc50b6be = level.var_c29d903007598945.var_8623b5e4b5cd5d3b / 100;
    }

    var_7ee2cd26e86a1ceb = weapon::iswonderweapon(var_ab13966355ea575f);
    var_bbc21d630608de47 = 0;

    if(var_7ee2cd26e86a1ceb) {
      var_bbc21d630608de47 = var_be116b49a96aa33c * var_ee05e3e5fc50b6be;
    } else {
      var_bbc21d630608de47 = var_be116b49a96aa33c * var_2d70885b0a191e9e;
    }

    var_bbc21d630608de47 = max(var_bbc21d630608de47, 1);
    totalammo = currentstockammo + var_bbc21d630608de47;
    totalammo = clamp(totalammo, 0, var_be116b49a96aa33c);
    totalammo = int(totalammo);
    self setweaponammostock(var_ab13966355ea575f, totalammo);

    if(level.var_27a577c921d994b1 && var_ab13966355ea575f.reloaddisabled) {
      var_bebd61b0c3dcc0e1 = self getweaponammoclip(var_ab13966355ea575f);
      var_1e13e17baeffe766 = var_bebd61b0c3dcc0e1 + var_bbc21d630608de47;
      var_1e13e17baeffe766 = clamp(var_1e13e17baeffe766, 0, var_ab13966355ea575f.clipsize);
      var_1e13e17baeffe766 = int(var_1e13e17baeffe766);
      self setweaponammoclip(var_ab13966355ea575f, var_1e13e17baeffe766);
    }

    if(!weapon::function_33e74163843b348e(var_ab13966355ea575f) && var_ab13966355ea575f.hasalternate) {
      weaponaltobj = var_ab13966355ea575f getaltweapon();
      addammo = 30;
      stockammo = self getweaponammostock(weaponaltobj);
      newammo = int(stockammo + addammo);
      self setweaponammostock(weaponaltobj, newammo);
    }
  }
}

function function_17d4f1d3a6015c7f(var_f35ca3abacda4f11, item, autouse, var_981c264073bf1154) {
  if(!isPlayer(self)) {
    return true;
  }

  self playlocalsound("fly_pickup_ammo_gen");
  refillammo();
  function_a7734e3a04316a5d(var_f35ca3abacda4f11, item, autouse, var_981c264073bf1154);
  return false;
}

function private function_a7734e3a04316a5d(var_f35ca3abacda4f11, item, autouse, var_981c264073bf1154) {
  if(!isPlayer(self)) {
    return false;
  }

  armor::function_164c824617d7e8d7(1);
  armor::function_df9c3f3288ff004f(1);
  return false;
}

function function_34cbf8d5ef381377() {
  return true;
}