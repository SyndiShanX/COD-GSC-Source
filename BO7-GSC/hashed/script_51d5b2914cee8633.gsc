/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_51d5b2914cee8633.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\interaction.gsc;
#using scripts\mp\loot\common_item_database.gsc;
#using scripts\ob\ob_reward_select.gsc;
#using scripts\ob\ob_skill_select.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\perks\perkpackage;
#using scripts\mp\supers;

#namespace namespace_1df2b87c9ee61204;

function autoexec main() {
  if(!common_item::items_isenabled()) {
    return;
  }

  utility::flag_wait("common_items_init");
  utility::registersharedfunc(#"item_select", #"hash_d5c11600b4fc26b9", &function_f5c0d2bd620169a4);
  callback::add(#"cache_opened", &function_1951ae23a618fc1b);
  callback::add("lootcache_looted", &function_fcec9cf38ac2f3dd);
  callback::add(#"player_disconnect", &onplayerdisconnect);

  if(!isbrgamemode()) {
    common_item::function_5734400f32ca9803("item_select", &function_cd34c925ad699236);
    utility::registersharedfunc(#"hash_64a9edd36b275b6", #"spawn", &function_95f9ecc2af4693f6);
    thread function_eae3d29fb3b9d128();
    level.var_2a010f82d868b9cc = getdvarint(@ "hash_c0edd3b2858b5f96", getbuildversion() != "SHIP");
  }

  scriptable::scriptable_addnotifycallback("item_select_state_change", &function_36ce53759b7f0445);
  scriptable::scriptable_addnotifycallback("ability_case_state_change", &function_f2da572aea2b5190);
  level.var_cead0170a5b9b5eb = getdvarint(@ "hash_ca24b5526f0a8c55", 0);

  if(level.var_cead0170a5b9b5eb) {
    level.var_e78d2aa742312b7e = [];
    level.var_8419acdb385780db = [];
    level.var_fef827b18b34acfd = getdvarfloat(@ "hash_41a1d204d2783a64", 400);
    level.var_f64b612f3abaef17 = throttle::throttle_initialize("ob_item_select_weapon_streaming", getdvarint(@ "hash_e94ef54c2908af74", 2));
    level.var_e885e808ca5a7060 = item_weapon::function_f75620a38a24072() ?? % "obloot_custom_weapon";
    level.var_685fb57a1babacf0 = getdvarint(@ "hash_480587cb65723c2f", getbuildversion() != "SHIP");
    callback::add(#"player_connect", &function_f67f67b65329c95);
  }

  devgui::function_cd4e263c1f3018ae("<dev string:x24>", "<dev string:x4d>", &function_c620066e0d21a30f, 0, 0);
  devgui::function_cd4e263c1f3018ae("<dev string:x89>", "<dev string:xb2>", &function_c620066e0d21a30f, 0, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xf2>", "<dev string:x124>", &function_c620066e0d21a30f, 0, 2);
}

function private function_1c43a08346f99fba(var_30cc2dc179f3710b) {
  self endon(#"disconnect");

  while(true) {
    wait 0.5;

    if(!isDefined(var_30cc2dc179f3710b.origin) || distancesquared(var_30cc2dc179f3710b.origin, self.origin) > 14400) {
      self notify(#"allow_reward_select");
      return;
    }
  }
}

function function_55bae6c0c5e50953(var_3325d0eb2231cf18, var_3325d3eb2231d5b1, var_30cc2dc179f3710b) {
  self endon(#"disconnect");

  while(true) {
    while(!val::get("allow_reward_select")) {
      self waittill(#"allow_reward_select");
    }

    self setclientomnvar("ui_ob_selectable_reward_id_1", 0);
    self setclientomnvar("ui_ob_selectable_reward_id_2", 0);

    if(isDefined(var_3325d0eb2231cf18)) {
      var_55fc1ec7f461c0c0 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", var_3325d0eb2231cf18);

      if(isDefined(var_55fc1ec7f461c0c0)) {
        self setclientomnvar("ui_ob_selectable_reward_id_1", var_55fc1ec7f461c0c0);
      }
    }

    if(isDefined(var_3325d3eb2231d5b1)) {
      var_55fc21c7f461c759 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", var_3325d3eb2231d5b1);

      if(isDefined(var_55fc21c7f461c759)) {
        self setclientomnvar("ui_ob_selectable_reward_id_2", var_55fc21c7f461c759);
      }
    }

    var_5ce0dbf5f38f284b = ob_skill_select::function_184eb6a2bf8dfc06() && !self.var_ee9dd6c37c4bb99b;

    if(var_5ce0dbf5f38f284b) {
      ob_skill_select::function_5f1a80de4407a33d();
    }

    ob_reward_select::function_837da4ea9afc7435();
    thread function_1c43a08346f99fba(var_30cc2dc179f3710b);
    var_b41a4adc294b3499 = utility::waittill_any_return("RewardSelectLeft", "RewardSelectRight", "allow_reward_select", "last_stand_enter", "deactivate_ob_reward_select", "death", "entitydeleted");
    ob_reward_select::function_b5835b60ed0a2421();

    if(var_5ce0dbf5f38f284b) {
      ob_skill_select::function_8290b1293f4ac661();
    }

    if(var_b41a4adc294b3499 == "RewardSelectLeft") {
      return 0;
    }

    if(var_b41a4adc294b3499 == "RewardSelectRight") {
      return 1;
    }

    return -1;
  }
}

function private function_3b98ec3b104d8d9(instance, player, list, count) {
  if(!isDefined(instance.var_d27143b44df10a3)) {
    instance.var_d27143b44df10a3 = [];
  }

  xuid = player getxuid();

  if(instance.var_d27143b44df10a3[xuid]) {
    return;
  }

  if(!isDefined(instance.var_d27143b44df10a3[xuid])) {
    instance.var_d27143b44df10a3[xuid] = [];
  }

  if(!isDefined(level.var_1bd2de36652dc3c3)) {
    level.var_1bd2de36652dc3c3 = [];
  }

  level.var_1bd2de36652dc3c3 = arraycombineunique(level.var_1bd2de36652dc3c3, [instance]);
  items = function_c11af7a197679429(list, count + getdvarint(@ "hash_ab710dc80bf92dd", 5), undefined, 1);

  for(i = 0; i < items.size; i++) {
    itembundle = getscriptbundlefieldvalues(items[i], [#"lootitemtype", #"baseweapon", #"ref", #"subtype", #"rarity"]);
    type = common_item::function_16e8c106491eeaca(itembundle);
    weaponobj = undefined;

    if(type == "weapon") {
      var_f73a6707a406e5d6 = 0;

      foreach(weapon in player.primaryinventory) {
        if(weapon.basename == itembundle.baseweapon && !weapon::isbackuppistol(weapon)) {
          var_f73a6707a406e5d6 = 1;
          break;
        }
      }

      if(var_f73a6707a406e5d6) {
        continue;
      }

      if(instance.var_d27143b44df10a3[xuid].size > 0 && instance.var_d27143b44df10a3[xuid][0].weapon.basename == itembundle.baseweapon) {
        continue;
      }

      weaponobj = item_weapon::function_477bf1207c6672a5(getscriptbundle(items[i]));
    } else if(type == "revive") {
      var_e7326f6fcf450ebc = player common_item::function_c4c43ebb7aa636dc("revive");

      if(var_e7326f6fcf450ebc.count > 0) {
        continue;
      }
    } else if(type == "redeploy_token") {
      if(namespace_9d8e359c3b1041e5::respawntokendisabledsharedfunc()) {
        continue;
      }
    } else if((itembundle.subtype == "exotic_skill" || itembundle.subtype == "nightmare_skill") && player.var_494073804de8c32f[itembundle.subtype].var_8d40cd527573bfb3 == items[i]) {
      continue;
    } else {
      var_e7326f6fcf450ebc = player common_item::function_c4c43ebb7aa636dc(type);

      if(var_e7326f6fcf450ebc.name == items[i]) {
        continue;
      }
    }

    instance.var_d27143b44df10a3[xuid][instance.var_d27143b44df10a3[xuid].size] = {
      #weapon: weaponobj, #subtype: itembundle.subtype, #type: type, #name: items[i]
    };

    if(instance.var_d27143b44df10a3[xuid].size >= count) {
      break;
    }
  }

  if(instance.var_d27143b44df10a3[xuid].size == 0) {
    if(items.size > 0) {
      type = common_item::function_3cba34a99d02cd9(items[0]);

      if(type == "weapon") {
        weaponobj = item_weapon::function_477bf1207c6672a5(getscriptbundle(items[0]));
      }

      instance.var_d27143b44df10a3[xuid][0] = {
        #weapon: weaponobj, #type: type, #name: items[0]
      };
      return;
    }

    instance disablescriptableplayeruse(player);
    instance.var_6350da0b508327b4 = arraycombineunique(instance.var_6350da0b508327b4, [player]);
    assertmsg("<dev string:x152>");
  }
}

function private function_68ba352ce854066b(instance, player) {
  xuid = player getxuid();
  options = instance.var_d27143b44df10a3[xuid];

  if(!options || player.var_a4730faa314d4569) {
    return -1;
  }

  if(level.var_cead0170a5b9b5eb && options[0].weapon) {
    function_d39fce9af84f0a66(instance, player, xuid);
    player.var_e255db54b20e6285 = instance;
  }

  player.var_a4730faa314d4569 = 1;

  if(instance.isexotic) {
    assert(options.size == 1, "<dev string:x1ad>");

    if(options[0].weapon) {
      if(!isDefined(options[0].ammomod)) {
        var_d25ad50274bfe255 = getscriptbundle(options[0].name);

        if(isDefined(var_d25ad50274bfe255.var_3b3ea909a13145af)) {
          ammomodbundle = getscriptbundle(var_d25ad50274bfe255.var_3b3ea909a13145af);

          if(isDefined(ammomodbundle)) {
            options[0].ammomod = ammomodbundle.ammomodname;
          }
        }
      }

      var_d6d01b48b1a9f85d = player common_item::function_c4c43ebb7aa636dc("weapon", {
        #slotname: #"hash_95573b006ee1ee86"});

      if(var_d6d01b48b1a9f85d.weaponobj.conversionkit) {
        options[1] = {
          #weapon: var_d6d01b48b1a9f85d.weaponobj, #type: "weapon", #name: var_d6d01b48b1a9f85d.name
        };
        var_984f6ed6dce715e6 = player utility::callsharedfunc(#"zombie", #"get_ammo_mod_name", var_d6d01b48b1a9f85d.weaponobj);

        if(var_984f6ed6dce715e6 && var_984f6ed6dce715e6 != "") {
          options[1].ammomod = var_984f6ed6dce715e6;
        }

        player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 1);
      } else {
        var_d6d01b48b1a9f85d = player common_item::function_c4c43ebb7aa636dc("weapon", {
          #slotname: #"hash_95573c006ee1f039"});

        if(var_d6d01b48b1a9f85d.weaponobj.conversionkit) {
          options[1] = {
            #weapon: var_d6d01b48b1a9f85d.weaponobj, #type: "weapon", #name: var_d6d01b48b1a9f85d.name
          };
          var_984f6ed6dce715e6 = player utility::callsharedfunc(#"zombie", #"get_ammo_mod_name", var_d6d01b48b1a9f85d.weaponobj);

          if(var_984f6ed6dce715e6 && var_984f6ed6dce715e6 != "") {
            options[1].ammomod = var_984f6ed6dce715e6;
          }

          player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 1);
        }
      }
    } else if(options[0].subtype == "exotic_skill" || options[0].subtype == "nightmare_skill") {
      if(!isDefined(instance.var_154f12a4fb056f4f)) {
        instance.var_154f12a4fb056f4f = [];
      }

      if(!isDefined(instance.var_154f12a4fb056f4f[xuid])) {
        instance.var_154f12a4fb056f4f[xuid] = options[0].name;
      }

      var_7ca23809093e1550 = player.var_494073804de8c32f[options[0].subtype];

      if(var_7ca23809093e1550.var_8d40cd527573bfb3) {
        options[0].var_72b4fdb97118db5e = undefined;

        if(!instance.var_8ed41bd7f5cb740[xuid] && instance.var_154f12a4fb056f4f[xuid] != options[0].name && instance.var_154f12a4fb056f4f[xuid] != options[0].var_8d40cd527573bfb3 && options[0].skilllevel < options[0].var_f463fd4a9608ce51) {
          options[0].name = hashcat(options[0].var_8d40cd527573bfb3, "_", options[0].skilllevel + 1);
          options[0].var_72b4fdb97118db5e = 1;
          player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_1", 1);
        }

        var_b279a2c37b7d9987 = var_7ca23809093e1550.skilllevel > 0 ? hashcat(var_7ca23809093e1550.var_8d40cd527573bfb3, "_", var_7ca23809093e1550.skilllevel) : var_7ca23809093e1550.var_8d40cd527573bfb3;

        if(instance.var_8ed41bd7f5cb740[xuid] || var_7ca23809093e1550.var_f463fd4a9608ce51 == var_7ca23809093e1550.skilllevel || instance.var_154f12a4fb056f4f[xuid] == var_b279a2c37b7d9987) {
          options[1] = {
            #subtype: options[0].subtype, #type: "generic", #name: var_b279a2c37b7d9987
          };
          player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 1);
        } else {
          options[1] = {
            #var_72b4fdb97118db5e: 1, #subtype: options[0].subtype, #type: "generic", #name: hashcat(var_7ca23809093e1550.var_8d40cd527573bfb3, "_", var_7ca23809093e1550.skilllevel + 1)
          };
          player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_2", 1);
        }
      }
    }
  }

  for(i = 0; i < options.size; i++) {
    weapon = options[i].weapon;

    if(weapon) {
      j = i + 1;

      if(weapon.conversionkit) {
        player setclientomnvar("ui_ob_selectable_reward_conversion_id_" + j, weapon.var_6da9218884498e4d[weapon.var_6da9218884498e4d.size - 1].lootid);
      }

      if(options[i].weaponmetadata) {
        player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_" + j, 1);
      }

      attachmentcount = 0;
      defaultattachments = getweapondefaultattachments(weapon);

      foreach(attachment in weapon.attachments) {
        if("conversionkit" == getattachmentslot(weapon, attachment)) {
          attachmentcount = 8;
          break;
        }

        if(arraycontains(defaultattachments, attachment)) {
          continue;
        }

        if(!utility::callsharedfunc(#"weapons", #"attachmentisselectable", weapon, attachment)) {
          continue;
        }

        attachmentcount += 1;
      }

      player setclientomnvar("ui_ob_selectable_reward_num_attachments_" + j, minint(8, attachmentcount));
      modindex = player utility::callsharedfunc(#"ammo_mod", #"hash_ddbe3f904027bd04", options[i].ammomod);

      if(isDefined(modindex)) {
        player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_" + j, modindex);
      }

      continue;
    }

    if(options[i].type == "redeploy_token") {
      if(namespace_9d8e359c3b1041e5::respawntokendisabledsharedfunc()) {
        options[i] = undefined;
        continue;
      }

      if(!namespace_9d8e359c3b1041e5::function_cddfe06629132726()) {
        player setclientomnvar("ui_ob_selectable_reward_is_equipped_" + i + 1, 1);
      }

      continue;
    }

    if(options[i].type != "exotic_skill" && options[i].type != "nightmare_skill") {
      var_e7326f6fcf450ebc = player common_item::function_c4c43ebb7aa636dc(options[i].type);

      if(var_e7326f6fcf450ebc.count > 0 && var_e7326f6fcf450ebc.name == options[i].name) {
        player setclientomnvar("ui_ob_selectable_reward_is_equipped_" + i + 1, 1);
      }
    }
  }

  var_7849f996bbfc820c = player function_55bae6c0c5e50953(options[0].name, options[1].name, instance);

  for(i = 0; i < 2; i++) {
    j = i + 1;
    player setclientomnvar("ui_ob_selectable_reward_conversion_id_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_num_attachments_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_is_equipped_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_" + j, 0);
  }

  player.var_a4730faa314d4569 = undefined;
  player.var_e255db54b20e6285 = undefined;
  return var_7849f996bbfc820c;
}

function private function_5e5c7083dfb3c733(instance, player, index, var_bc9fa6df155b600) {
  xuid = player getxuid();
  option = instance.var_d27143b44df10a3[xuid][index];

  if(!option) {
    return;
  }

  newitembundle = getscriptbundle(option.name);

  if(newitembundle.subtype == "exotic_skill" || newitembundle.subtype == "nightmare_skill") {
    skillbundle = getscriptbundlefieldvalues(hashcat(%"hash_80f4bb558dad723", newitembundle.ref), [#"hash_8a8689a416ba2897", #"skilllevel", #"hash_cec10972b7814dd0"]);

    if(!skillbundle.skillref) {
      return;
    }

    if(getdvarint(@ "hash_fa536bc1c4c0d1ac", 0)) {
      player utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillbundle.skillref);
    }

    if(player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, 1)) {
      if(option.var_72b4fdb97118db5e) {
        if(!isDefined(instance.var_8ed41bd7f5cb740)) {
          instance.var_8ed41bd7f5cb740 = [];
        }

        instance.var_8ed41bd7f5cb740[xuid] = 1;
      }

      if(!isDefined(player.var_494073804de8c32f)) {
        player.var_494073804de8c32f = [];
      }

      if(!isDefined(player.var_494073804de8c32f[option.subtype])) {
        player.var_494073804de8c32f[option.subtype] = {};
      }

      var_7ca23809093e1550 = player.var_494073804de8c32f[option.subtype];

      if(index == 0) {
        if(var_7ca23809093e1550.var_8d40cd527573bfb3) {
          var_f78272833a961796 = option.var_8d40cd527573bfb3;
          option.var_8d40cd527573bfb3 = var_7ca23809093e1550.var_8d40cd527573bfb3;
          var_7ca23809093e1550.var_8d40cd527573bfb3 = var_f78272833a961796 ?? option.name;
          option.name = var_7ca23809093e1550.skilllevel > 0 ? hashcat(option.var_8d40cd527573bfb3, "_", var_7ca23809093e1550.skilllevel) : option.var_8d40cd527573bfb3;
          option.skilllevel = var_7ca23809093e1550.skilllevel;
          option.var_f463fd4a9608ce51 = var_7ca23809093e1550.var_f463fd4a9608ce51;
          player utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_7ca23809093e1550.skillref);
        } else {
          var_7ca23809093e1550.var_8d40cd527573bfb3 = option.name;
        }
      }

      var_7ca23809093e1550.skillref = skillbundle.skillref;
      var_7ca23809093e1550.skilllevel = skillbundle.skilllevel;
      var_7ca23809093e1550.var_f463fd4a9608ce51 = skillbundle.var_f463fd4a9608ce51;

      if(instance.var_d27143b44df10a3[xuid].size == 1) {
        instance.var_d27143b44df10a3[xuid] = [];
      }
    }

    return;
  }

  callback::callback(#"hash_7d9bc8c63927657", {
    #player: player, #objweapon: option.weapon, #instance: instance
  });
  oldweapon = isDefined(option.weapon) ? player item_weapon::function_6e9acdbb392dabc5(option.weapon)[1] : undefined;
  var_1ce8b427e7614850 = player common_item::function_c4c43ebb7aa636dc(option.type, {
    #weapon: oldweapon
  });

  if(var_1ce8b427e7614850.name == option.name && oldweapon === option.weapon && option.type != "revive" && option.type != "redeploy_token") {
    return;
  }

  if(option.type == "killstreak" && !player val::get("crate_use")) {
    return;
  }

  if(!player common_item::function_5f81801cb8c86ac2(option.name, newitembundle, undefined, 0, option.type)) {
    return;
  }

  if(var_1ce8b427e7614850) {
    if(oldweapon) {
      oldammomod = player utility::callsharedfunc(#"ammo_mod", #"hash_cf1012c4d313de70", oldweapon);
      var_b92e1c35f6d3ef47 = utility::callsharedfunc(#"instanceinventory", #"hash_6198432a8749926e", player, oldweapon);
      var_5f064b00559f72e6 = utility::callsharedfunc(#"instanceinventory", #"hash_fdcf5a713c4ab4a", player, var_b92e1c35f6d3ef47);
      var_87c8d3d81132dea9 = var_1ce8b427e7614850.count;
      oldweaponstockammo = player getweaponammostock(oldweapon);
      utility::callsharedfunc(#"instanceinventory", #"hash_2ada83a8a20e59f7", player, var_b92e1c35f6d3ef47);
    }

    if(!var_bc9fa6df155b600) {
      player common_item::function_bbba261e6fdc7e52(option.type, {
        #var_374a2fec695f49d8: 1, #weapon: oldweapon, #dontdrop: 1
      });
    }
  } else if(option.type == "lethal") {
    if(getdvarint(@ "hash_d85c338f51e0290a", 0)) {
      var_58bcf9d6158779a5 = player equipment_mp::getcurrentequipment("primary");
      var_771b0eea37584a5b = common_item_database::function_a4f0a21951180013(var_58bcf9d6158779a5);
      script::demoforcesre("oldItemInfo is undefined. \nSelected Item Name: " + option.name + "\nSelected Item Type: " + option.type + "\nSelected Item Ref: " + newitembundle.ref + "\nPrimary Equipment Name: " + var_771b0eea37584a5b + "\nPrimary Equipment Ref: " + var_58bcf9d6158779a5);
    }
  }

  spawnoptions = common_item::function_b5f9898fe07a29f9(instance);
  spawnoptions.weapon = option.weapon;
  newitem = common_item::function_61c2c0251e742ffd(newitembundle, option.count, spawnoptions);
  newitem.name = option.name;
  newitem.bundlename = option.name;
  newitem.fromground = var_bc9fa6df155b600;

  if(newitem.var_6828becb300b1c44) {
    newitem.var_6828becb300b1c44.itembundlename = option.name;

    if(option.ammomod) {
      newitem.var_6828becb300b1c44.var_3b3ea909a13145af = option.ammomod;
    }
  }

  if(option.stockammo) {
    newitem.weaponstockammo = option.stockammo;
  }

  instance callback::callback(#"hash_ea64b6a9c741bb10", {
    #newitem: newitem, #player: player
  });

  if(var_bc9fa6df155b600) {
    player common_item::function_96119bed8ab4c5d9(newitem);
  } else if(!player common_item::function_2b5e2ff57d5f392(newitem, undefined, undefined, option.name, newitembundle, option.type)) {
    assertmsg("<dev string:x1f8>" + getxhashsourcename(option.name));
  }

  if(var_1ce8b427e7614850.count == 0 && option.type == "lethal" && level.equipment.table[newitembundle.ref].bundle.var_ff969a74ed1aaeba && !level.var_83d8ad2846573fbf) {
    player equipment_mp::setequipmentammo(newitembundle.ref, 0);
  }

  if(option.weaponmetadata) {
    var_a094c8270cd5a81c = utility::callsharedfunc(#"instanceinventory", #"hash_6198432a8749926e", player, option.weapon);
    utility::callsharedfunc(#"instanceinventory", #"hash_a7273367e0015a6e", player, var_a094c8270cd5a81c, option.weaponmetadata);
  }

  if(!var_bc9fa6df155b600 && var_1ce8b427e7614850 && option.type != "revive" && option.type != "redeploy_token") {
    instance.var_d27143b44df10a3[xuid][index] = {
      #weaponmetadata: var_5f064b00559f72e6, #ammomod: oldammomod, #stockammo: oldweaponstockammo, #weapon: var_1ce8b427e7614850.weaponobj, #count: var_87c8d3d81132dea9, #type: option.type, #name: var_1ce8b427e7614850.name
    };
  } else {
    instance.var_d27143b44df10a3[xuid][index] = undefined;
    function_cdc669dbc8ea2101(instance.var_d27143b44df10a3[xuid]);
  }

  if(instance.var_d27143b44df10a3[xuid].size == 0) {
    instance disablescriptableplayeruse(player);
    instance.var_6350da0b508327b4 = arraycombineunique(instance.var_6350da0b508327b4, [player]);
  }
}

function private function_56480c009bae5d9d(instance) {
  return instance.isexotic && (instance.type == #"obloot_item_select_exotic_skill" || instance.type == #"obloot_item_select_nightmare_skill");
}

function private function_52f1736c4c1b06d4(instance) {
  return instance.isexotic && instance.type == #"obloot_item_select_exotic_weapon";
}

function private function_f5c0d2bd620169a4(params) {
  player = params.player;
  instance = params.instance;

  if(!isPlayer(player)) {
    return false;
  }

  player endon(#"disconnect");

  if(params.itembundle.subtype != "item_select" || !params.itembundle.var_c53cd28a247f8de5) {
    return false;
  }

  xuid = player getxuid();

  if(params.itembundle.var_525549285414da41 && params.itembundle.var_525549285414da41 <= instance.var_d27143b44df10a3.size && !instance.var_d27143b44df10a3[xuid]) {
    return false;
  }

  instance.var_dc255ce39a079844 = isDefined(instance.var_dc255ce39a079844) ? instance.var_dc255ce39a079844 + 1 : 1;

  if(!isDefined(instance.var_6350da0b508327b4)) {
    instance.var_6350da0b508327b4 = [];
  }

  instance.isexotic = params.itembundle.rarity == 5;

  if(!isDefined(instance.var_80582939c44f6383)) {
    instance.var_80582939c44f6383 = instance getscriptableparthasstate(instance.type, #"opening");
  }

  if(instance.var_80582939c44f6383 && #"visible" == instance getscriptablepartstate(instance.type, 0, 1)) {
    instance setscriptablepartstate(instance.type, #"opening");
  }

  instance disablescriptableplayeruse(player);
  instance.var_6350da0b508327b4 = arraycombineunique(instance.var_6350da0b508327b4, [player]);
  function_3b98ec3b104d8d9(instance, player, params.itembundle.var_c53cd28a247f8de5, params.itembundle.var_4d4a60aa4f956c20);
  var_7849f996bbfc820c = function_68ba352ce854066b(instance, player);

  if(!player || !instance) {
    return false;
  }

  function_5e5c7083dfb3c733(instance, player, var_7849f996bbfc820c, params.itembundle.var_25b7c1d5004bec2f);

  if(instance.isexotic) {
    instance.var_d27143b44df10a3[xuid][1] = undefined;
  }

  if(function_56480c009bae5d9d(instance)) {
    level callback::callback(#"hash_91f2a0e70afebfe1", {
      #var_a88f5db668bb5040: instance, #var_348c69fddae40dc6: #"hash_5907e591e1155d16", #player: player
    });
  } else if(function_52f1736c4c1b06d4(instance)) {
    level callback::callback(#"hash_91f2a0e70afebfe1", {
      #var_a88f5db668bb5040: instance, #var_348c69fddae40dc6: #"hash_a8733271ed9400d7", #player: player
    });
  }

  if(instance.var_df76d6977d8f4265) {
    level callback::callback(#"hash_91f2a0e70afebfe1", {
      #var_348c69fddae40dc6: #"on_obtain_elite_weapon", #player: player
    });
  }

  instance.var_dc255ce39a079844--;

  if(instance.var_d27143b44df10a3[xuid].size > 0) {
    instance enablescriptableplayeruse(player);
    instance.var_6350da0b508327b4 = arrayremove(instance.var_6350da0b508327b4, player);
  } else if(params.itembundle.var_525549285414da41 && params.itembundle.var_525549285414da41 <= instance.var_d27143b44df10a3.size) {
    var_82bf54d9d93f9cc7 = 1;

    foreach(var_d27143b44df10a3 in instance.var_d27143b44df10a3) {
      if(var_d27143b44df10a3.size > 0) {
        var_82bf54d9d93f9cc7 = 0;
        break;
      }
    }

    if(var_82bf54d9d93f9cc7) {
      return true;
    }
  }

  if(instance.var_80582939c44f6383 && instance.var_dc255ce39a079844 <= 0) {
    state = instance getscriptablepartstate(instance.type, 0, 1);

    if(#"open" == state || #"opening" == state) {
      instance setscriptablepartstate(instance.type, #"closing");
    }
  }

  return false;
}

function private function_cd34c925ad699236(params) {
  params.item endon(#"death");
  params.item notify(#"items_scriptable_waitandcleanup");
  wait params.itembundle.lifetime ?? 90;

  while(params.item.var_dc255ce39a079844 > 0) {
    wait 10;
  }

  level thread common_item::function_869d7676e359a627(params.item);
}

function private function_1951ae23a618fc1b(params) {
  level thread function_645fa793f9d08b90(params.cache, params.player);
}

function private function_645fa793f9d08b90(instance, player) {
  if(!isPlayer(player)) {
    return 0;
  }

  player endon(#"disconnect");
  itembundlename = common_item::function_33a2c00e46263d99(instance);
  itembundle = getscriptbundlefieldvalues(itembundlename, [#"subtype"]);

  if(itembundle.subtype != "item_select") {
    return;
  }

  instance.var_dc255ce39a079844 = isDefined(instance.var_dc255ce39a079844) ? instance.var_dc255ce39a079844 + 1 : 1;

  if(!isDefined(instance.var_6350da0b508327b4)) {
    instance.var_6350da0b508327b4 = [];
  }

  if(!isDefined(instance.var_80582939c44f6383)) {
    instance.var_80582939c44f6383 = instance getscriptableparthasstate("body", #"opening");
  }

  if(instance.var_80582939c44f6383 && #"closed_usable" == instance getscriptablepartstate("body", 0, 1)) {
    instance setscriptablepartstate("body", #"opening");
  }

  var_f0d1f5bbea1fc792 = function_c0c3cd7e33e65928(instance);

  if(var_f0d1f5bbea1fc792) {
    instance disablescriptableplayeruse(player);
    instance.var_6350da0b508327b4 = arraycombineunique(instance.var_6350da0b508327b4, [player]);
    var_3efdaa7af9dd3471 = getscriptbundlefieldvalues(var_f0d1f5bbea1fc792, [#"hash_f18e4961437edd9d", #"hash_6185e16d74c7bd2a"]);
    function_3b98ec3b104d8d9(instance, player, var_3efdaa7af9dd3471.var_c53cd28a247f8de5, var_3efdaa7af9dd3471.var_4d4a60aa4f956c20);
    var_7849f996bbfc820c = function_68ba352ce854066b(instance, player);

    if(!player || !instance) {
      return;
    }

    function_5e5c7083dfb3c733(instance, player, var_7849f996bbfc820c);
    xuid = player getxuid();

    if(instance.isexotic) {
      instance.var_d27143b44df10a3[xuid][1] = undefined;
    }

    instance.var_dc255ce39a079844--;

    if(instance.var_d27143b44df10a3[xuid].size > 0) {
      instance enablescriptableplayeruse(player);
      instance.var_6350da0b508327b4 = arrayremove(instance.var_6350da0b508327b4, player);
    }

    if(instance.var_80582939c44f6383 && instance.var_dc255ce39a079844 <= 0) {
      state = instance getscriptablepartstate("body", 0, 1);

      if(#"open" == state || #"opening" == state) {
        instance setscriptablepartstate("body", #"closing");
      }
    }
  }
}

function private function_c0c3cd7e33e65928(instance) {
  var_7237854e3be197ca = instance.var_f0d1f5bbea1fc792;

  if(isDefined(var_7237854e3be197ca)) {
    return var_7237854e3be197ca;
  }

  var_f0d1f5bbea1fc792 = undefined;
  newcontents = [];

  foreach(iteminfo in instance.contents) {
    var_1820281685f330c8 = common_item_database::function_db2360bc1c33f6f9(iteminfo.lootid);

    if(var_1820281685f330c8) {
      if("item_select" == getscriptbundlefieldvalue(var_1820281685f330c8, #"subtype")) {
        var_f0d1f5bbea1fc792 = var_1820281685f330c8;
        instance.var_f0d1f5bbea1fc792 = var_1820281685f330c8;
        continue;
      }

      newcontents[newcontents.size] = iteminfo;
    }
  }

  instance.contents = newcontents;
  return var_f0d1f5bbea1fc792;
}

function private function_fcec9cf38ac2f3dd(params) {
  params.cacheinstance.contents = [];
}

function private function_36ce53759b7f0445(instance, note, param, var_64ffacba090c91be) {
  if(instance.var_8319698d133f84d7) {
    instance function_7653c765b6c7b815();

    foreach(player in instance.var_8319698d133f84d7) {
      instance enablescriptableplayeruse(player);
    }
  } else {
    instance function_e203bba36cfb19d0();
  }

  if(instance.var_6350da0b508327b4) {
    foreach(player in instance.var_6350da0b508327b4) {
      instance disablescriptableplayeruse(player);
    }
  }
}

function private function_c620066e0d21a30f(params) {
  abilityRef1 = params[0];
  abilityRef2 = params[1] == "<dev string:x224>" ? undefined : params[1];

  if(int(params[2]) == 1) {
    slot = #"default";
  } else {
    slot = #"tactical";
  }

  function_95f9ecc2af4693f6(level.players[0].origin, abilityRef1, abilityRef2, slot);
}

function function_95f9ecc2af4693f6(origin, abilityRef1, abilityRef2, slot, angles, parent, var_a28449c6d7a00fd1) {
  var_8a52f1ad442f7d5c = spawnscriptable("ob_loot_ability_case", origin, angles, parent);

  if(abilityRef2 && superisrestricted(abilityRef2)) {
    abilityRef2 = undefined;
  }

  if(superisrestricted(abilityRef1)) {
    abilityRef1 = abilityRef2;
    abilityRef2 = undefined;
  }

  if(!abilityRef1 || superisrestricted(abilityRef1)) {
    if(slot == #"tactical") {
      if(!superisrestricted("super_mega_jump")) {
        abilityRef1 = "super_mega_jump";
      }
    } else if(!superisrestricted("super_war_machine")) {
      abilityRef1 = "super_war_machine";
    }
  }

  var_8a52f1ad442f7d5c.slot = slot;

  if(slot == #"tactical") {
    var_8a52f1ad442f7d5c.abilityRef1 = "equip_" + abilityRef1;

    if(abilityRef2) {
      var_8a52f1ad442f7d5c.abilityRef2 = "equip_" + abilityRef2;
    }
  } else {
    var_8a52f1ad442f7d5c.abilityRef1 = abilityRef1 + "_ob";

    if(abilityRef2) {
      var_8a52f1ad442f7d5c.abilityRef2 = abilityRef2 + "_ob";
    }
  }

  interaction::function_2558ae94964fd952(var_8a52f1ad442f7d5c, &function_1d447d8051385a36);

  if(!isDefined(level.var_1bd2de36652dc3c3)) {
    level.var_1bd2de36652dc3c3 = [];
  }

  level.var_1bd2de36652dc3c3[level.var_1bd2de36652dc3c3.size] = var_8a52f1ad442f7d5c;
  return var_8a52f1ad442f7d5c;
}

function private function_f2da572aea2b5190(instance, note, param, var_64ffacba090c91be) {
  if(instance.var_8319698d133f84d7) {
    instance function_7653c765b6c7b815();

    foreach(player in instance.var_8319698d133f84d7) {
      instance enablescriptableplayeruse(player);
    }
  } else {
    instance function_e203bba36cfb19d0();
  }

  if(instance.var_6350da0b508327b4) {
    foreach(player in instance.var_6350da0b508327b4) {
      instance disablescriptableplayeruse(player);
    }
  }
}

function function_1dfd8b3bc8e33dd8(var_8a52f1ad442f7d5c) {
  var_8a52f1ad442f7d5c.var_8319698d133f84d7 = [];
  var_8a52f1ad442f7d5c function_7653c765b6c7b815();
}

function function_923ddf97f6cdbee(var_8a52f1ad442f7d5c, players) {
  if(var_8a52f1ad442f7d5c.var_8319698d133f84d7) {
    var_8a52f1ad442f7d5c.var_8319698d133f84d7 = arraycombineunique(var_8a52f1ad442f7d5c.var_8319698d133f84d7, players);
  } else {
    var_8a52f1ad442f7d5c.var_8319698d133f84d7 = players;
  }

  foreach(player in players) {
    var_8a52f1ad442f7d5c enablescriptableplayeruse(player);
  }
}

function function_a499824164a33b4f(var_8a52f1ad442f7d5c, players) {
  if(var_8a52f1ad442f7d5c.var_8319698d133f84d7) {
    var_8a52f1ad442f7d5c.var_8319698d133f84d7 = arrayremove(var_8a52f1ad442f7d5c.var_8319698d133f84d7, players);
  } else {
    var_8a52f1ad442f7d5c.var_8319698d133f84d7 = arrayremove(level.players, players);
  }

  foreach(player in players) {
    var_8a52f1ad442f7d5c disablescriptableplayeruse(player);
  }
}

function function_1d447d8051385a36(player) {
  player endon(#"disconnect");
  var_8a52f1ad442f7d5c = self;

  if(player ob_reward_select::function_4a46360fbf497124()) {
    return;
  }

  xuid = player getxuid();

  if(!isDefined(var_8a52f1ad442f7d5c.var_d27143b44df10a3)) {
    var_8a52f1ad442f7d5c.var_d27143b44df10a3 = [];
  }

  if(!var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid]) {
    if(var_8a52f1ad442f7d5c.var_732e6bc7b3fbb50f) {
      if(var_8a52f1ad442f7d5c.slot == #"default") {
        var_e0f5b8a07c6c5454 = player supers_mp::getcurrentsuperref(#"default");

        if(var_e0f5b8a07c6c5454) {
          var_e0f5b8a07c6c5454 += "_ob";
        }

        refs = utility::array_randomize(arrayremove(level.var_807e51ff19b94a94, var_e0f5b8a07c6c5454));
        var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid] = [1: refs[1], 0: refs[0]];
      } else {
        var_e0f5b8a07c6c5454 = player equipment_mp::getcurrentequipment("secondary");
        refs = utility::array_randomize(arrayremove(level.var_1aca1c6e33605918, var_e0f5b8a07c6c5454));
        var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid] = [1: refs[1], 0: refs[0]];
      }

      if(level.var_2a010f82d868b9cc) {
        logstring("[OB_ABILITY_CASE] Presenting to player " + (player.name ?? "") + " the dynamic options " + var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][0] + " and " + var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][1]);
      }
    } else {
      var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid] = [1: var_8a52f1ad442f7d5c.abilityRef2, 0: var_8a52f1ad442f7d5c.abilityRef1];
    }
  }

  if(!isDefined(var_8a52f1ad442f7d5c.var_6350da0b508327b4)) {
    var_8a52f1ad442f7d5c.var_6350da0b508327b4 = [];
  }

  var_8a52f1ad442f7d5c.var_dc255ce39a079844 = isDefined(var_8a52f1ad442f7d5c.var_dc255ce39a079844) ? var_8a52f1ad442f7d5c.var_dc255ce39a079844 + 1 : 1;

  if(#"closed" == var_8a52f1ad442f7d5c getscriptablepartstate(#"body", 0, 1)) {
    var_8a52f1ad442f7d5c setscriptablepartstate(#"body", #"opening");
  }

  var_8a52f1ad442f7d5c disablescriptableplayeruse(player);
  var_8a52f1ad442f7d5c.var_6350da0b508327b4 = arraycombineunique(var_8a52f1ad442f7d5c.var_6350da0b508327b4, [player]);
  player notify(#"hash_1654571e780f94b6");

  if(var_8a52f1ad442f7d5c.slot == #"default") {
    var_e0f5b8a07c6c5454 = player supers_mp::getcurrentsuperref(#"default");
  } else {
    var_e0f5b8a07c6c5454 = player equipment_mp::getcurrentequipment("secondary");
  }

  if(var_e0f5b8a07c6c5454) {
    if(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][0]) {
      player setclientomnvar("ui_ob_selectable_reward_is_equipped_1", var_e0f5b8a07c6c5454 == function_1b44a8bef83e8e02(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][0], "_ob"));
    }

    if(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][1]) {
      player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", var_e0f5b8a07c6c5454 == function_1b44a8bef83e8e02(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][1], "_ob"));
    }
  }

  if("equip_super_portal_summon" == var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][0]) {
    var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][0] = "equip_portal_summon_sat";
  }

  var_3325d0eb2231cf18 = common_item_database::function_a4f0a21951180013(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][0]);
  var_3325d3eb2231d5b1 = common_item_database::function_a4f0a21951180013(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][1]);
  var_7849f996bbfc820c = player function_55bae6c0c5e50953(var_3325d0eb2231cf18, var_3325d3eb2231d5b1, var_8a52f1ad442f7d5c);

  if(!player) {
    return;
  }

  player setclientomnvar("ui_ob_selectable_reward_is_equipped_1", 0);
  player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 0);

  if(!var_8a52f1ad442f7d5c) {
    return;
  }

  var_8a52f1ad442f7d5c.var_dc255ce39a079844--;

  if(var_8a52f1ad442f7d5c.var_dc255ce39a079844 <= 0) {
    state = var_8a52f1ad442f7d5c getscriptablepartstate(#"body", 0, 1);

    if(#"open" == state || #"opening" == state) {
      var_8a52f1ad442f7d5c setscriptablepartstate(#"body", #"closing");
    }
  }

  var_8a52f1ad442f7d5c enablescriptableplayeruse(player);
  var_8a52f1ad442f7d5c.var_6350da0b508327b4 = arrayremove(var_8a52f1ad442f7d5c.var_6350da0b508327b4, player);
  var_1b0b8d181bc616d4 = var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_7849f996bbfc820c];

  if(!var_1b0b8d181bc616d4) {
    return;
  }

  var_1b0b8d181bc616d4 = function_1b44a8bef83e8e02(var_1b0b8d181bc616d4, "_ob");

  if("equip_portal_summon_sat" == var_1b0b8d181bc616d4) {
    var_1b0b8d181bc616d4 = "equip_super_portal_summon";
  }

  player canceloffhands();
  player releaseoffhand();

  if(player supers_mp::issuperinuse(var_8a52f1ad442f7d5c.slot)) {
    player supers_mp::superusefinished(undefined, undefined, undefined, undefined, undefined, undefined, var_8a52f1ad442f7d5c.slot);

    foreach(var_938665f6bdfb6ecd in player.var_6c00fba3cff48bda) {
      var_938665f6bdfb6ecd notify(#"bubble_shield_end");
    }
  }

  player callback::callback(#"hash_c01295ba6fceedef");

  if(!isDefined(var_8a52f1ad442f7d5c.var_10b9084ea4abc3ce)) {
    var_8a52f1ad442f7d5c.var_10b9084ea4abc3ce = [];
  }

  if(var_8a52f1ad442f7d5c.slot == #"default") {
    if(var_e0f5b8a07c6c5454 == var_1b0b8d181bc616d4) {
      return;
    }

    currentsuper = player supers_mp::getcurrentsuper();
    var_68a2d5f3aa12e75b = !var_8a52f1ad442f7d5c.var_10b9084ea4abc3ce[xuid] || !currentsuper;

    if(!var_68a2d5f3aa12e75b && currentsuper) {
      currentpoints = player supers_mp::getcurrentsuperpoints();
      var_a5d12f916a781628 = player supers_mp::getsuperpointsneeded();
      var_d098952a68e045cf = currentpoints / var_a5d12f916a781628;
    }

    player perkpackage::perkpackage_giveimmediate(var_1b0b8d181bc616d4, undefined, undefined, undefined, var_68a2d5f3aa12e75b);
    var_932e89681406997f = player supers_mp::getcurrentsuper();

    if(!var_68a2d5f3aa12e75b && var_932e89681406997f) {
      var_3e5eeec3ff89c03a = player supers_mp::getsuperpointsneeded();
      var_d50c741943dc2762 = var_3e5eeec3ff89c03a * var_d098952a68e045cf;
      player supers_mp::setsuperbasepoints(var_d50c741943dc2762);
    }

    var_8a52f1ad442f7d5c.var_10b9084ea4abc3ce[xuid] = 1;
  } else {
    if(var_e0f5b8a07c6c5454) {
      if(var_e0f5b8a07c6c5454 == var_1b0b8d181bc616d4) {
        return;
      }
    }

    currentsuper = player supers_mp::getcurrentsuper(#"tactical");
    var_68a2d5f3aa12e75b = !var_8a52f1ad442f7d5c.var_10b9084ea4abc3ce[xuid] || !currentsuper;
    oldammo = 0;

    if(!var_68a2d5f3aa12e75b && currentsuper) {
      currentpoints = player supers_mp::getcurrentsuperpoints(#"tactical");
      var_a5d12f916a781628 = player supers_mp::getsuperpointsneeded(undefined, #"tactical");
      var_d098952a68e045cf = currentpoints / var_a5d12f916a781628;

      if(var_e0f5b8a07c6c5454) {
        oldammo = player equipment_mp::getequipmentammo(var_e0f5b8a07c6c5454);
      }
    }

    player equipment_mp::giveequipment(var_1b0b8d181bc616d4, "secondary");
    var_932e89681406997f = player supers_mp::getcurrentsuper(#"tactical");

    if(!var_68a2d5f3aa12e75b && var_932e89681406997f) {
      var_1cbcc101deccc051 = player equipment_mp::getcurrentequipment("secondary");
      player equipment_mp::setequipmentammo(var_1cbcc101deccc051, oldammo);
      var_3e5eeec3ff89c03a = player supers_mp::getsuperpointsneeded(undefined, #"tactical");
      var_d50c741943dc2762 = var_3e5eeec3ff89c03a * var_d098952a68e045cf;
      player supers_mp::setsuperbasepoints(var_d50c741943dc2762, undefined, #"tactical");
    } else {
      maxammo = equipment_mp::getequipmentmaxammo(var_1b0b8d181bc616d4);
      player equipment_mp::setequipmentammo(var_1b0b8d181bc616d4, maxammo);
      var_a5d12f916a781628 = player supers_mp::getsuperpointsneeded(undefined, #"tactical");
      player supers_mp::setsuperbasepoints(var_a5d12f916a781628, undefined, #"tactical");
    }

    var_8a52f1ad442f7d5c.var_10b9084ea4abc3ce[xuid] = 1;
  }

  player playsoundtoplayer("dx_wc_wcmr_upge_tacb_wcmissionremindupgener_08", player);
  utility::callsharedfunc(#"ob_gametype_story_mission", #"hash_b065bf3f05c1b1e2", player);
  var_8a52f1ad442f7d5c notify(#"hash_1654571e780f94b6", player, var_1b0b8d181bc616d4);
  player notify(#"hash_1654571e780f94b6", var_1b0b8d181bc616d4);

  if(var_e0f5b8a07c6c5454) {
    if(var_8a52f1ad442f7d5c.slot == #"default") {
      var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_7849f996bbfc820c] = var_e0f5b8a07c6c5454 + "_ob";
    } else {
      var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_7849f996bbfc820c] = var_e0f5b8a07c6c5454;
    }
  } else {
    var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_7849f996bbfc820c] = undefined;
    function_cdc669dbc8ea2101(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid]);
  }

  if(var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid].size == 0) {
    var_8a52f1ad442f7d5c disablescriptableplayeruse(player);
    var_8a52f1ad442f7d5c.var_6350da0b508327b4 = arraycombineunique(var_8a52f1ad442f7d5c.var_6350da0b508327b4, [player]);
  }
}

function onplayerdisconnect(params) {
  xuid = self getxuid();
  var_25419d43d8330759 = [];

  foreach(scriptable in level.var_1bd2de36652dc3c3) {
    if(!isDefined(scriptable)) {
      continue;
    }

    if(scriptable.var_d27143b44df10a3 && !scriptable.isexotic) {
      scriptable.var_d27143b44df10a3[xuid] = undefined;
    }

    if(scriptable.var_10b9084ea4abc3ce) {
      scriptable.var_10b9084ea4abc3ce[xuid] = undefined;
    }

    if(scriptable.var_6350da0b508327b4) {
      scriptable.var_6350da0b508327b4 = arrayremove(scriptable.var_6350da0b508327b4, self);
    }

    if(scriptable.var_8319698d133f84d7) {
      scriptable.var_8319698d133f84d7 = arrayremove(scriptable.var_8319698d133f84d7, self);
    }

    var_25419d43d8330759[var_25419d43d8330759.size] = scriptable;
    scriptable enablescriptableplayeruse(self);
  }

  level.var_1bd2de36652dc3c3 = var_25419d43d8330759;

  if(level.var_cead0170a5b9b5eb) {
    function_8402869102e3b2ec(self, xuid);
  }
}

function private function_f67f67b65329c95(params) {
  self endon(#"disconnect");
  xuid = self getxuid();

  while(self) {
    throttle::throttle_wait_in_queue(level.var_f64b612f3abaef17, self);

    if(!self.origin) {
      wait 5;
      continue;
    }

    if(self.var_e255db54b20e6285) {
      continue;
    }

    var_f4c4fca48a79ad0c = [];
    var_eb2e4dcec70ea0a7 = getlootscriptablearrayinradius(undefined, undefined, self.origin, level.var_fef827b18b34acfd);

    foreach(scriptable in var_eb2e4dcec70ea0a7) {
      if(!scriptable.var_d27143b44df10a3[xuid]) {
        item_bundle_name = common_item::function_33a2c00e46263d99(scriptable);

        if(item_bundle_name) {
          item_bundle = getscriptbundlefieldvalues(item_bundle_name, [#"subtype", #"hash_6185e16d74c7bd2a", #"hash_f18e4961437edd9d"]);

          if(item_bundle.subtype == "item_select") {
            if(scriptable.contents) {
              item_bundle_name = function_c0c3cd7e33e65928(scriptable);

              if(item_bundle_name) {
                item_bundle = getscriptbundlefieldvalues(item_bundle_name, [#"hash_6185e16d74c7bd2a", #"hash_f18e4961437edd9d"]);
              }
            }

            if(item_bundle.var_4d4a60aa4f956c20) {
              function_3b98ec3b104d8d9(scriptable, self, item_bundle.var_c53cd28a247f8de5, item_bundle.var_4d4a60aa4f956c20);
            }
          }
        }
      }

      if(scriptable.var_d27143b44df10a3[xuid][0].weapon) {
        var_f4c4fca48a79ad0c[var_f4c4fca48a79ad0c.size] = scriptable;
      }
    }

    if(var_f4c4fca48a79ad0c.size > 0) {
      var_4d95d6a74e3b3465 = sortbydistance(var_f4c4fca48a79ad0c, self.origin)[0];

      if(var_4d95d6a74e3b3465) {
        function_d39fce9af84f0a66(var_4d95d6a74e3b3465, self, xuid);
      }
    }
  }
}

function private function_d39fce9af84f0a66(instance, player, xuid) {
  if(player.var_e255db54b20e6285 == instance) {
    return;
  }

  options = instance.var_d27143b44df10a3[xuid];

  if(instance.isexotic) {
    assert(options.size == 1, "<dev string:x1ad>");

    if(options[0].weapon) {
      var_d6d01b48b1a9f85d = player common_item::function_c4c43ebb7aa636dc("weapon", {
        #slotname: #"hash_95573b006ee1ee86"});

      if(var_d6d01b48b1a9f85d.weaponobj.conversionkit) {
        options[1] = {
          #weapon: var_d6d01b48b1a9f85d.weaponobj, #type: "weapon", #name: var_d6d01b48b1a9f85d.name
        };
      } else {
        var_d6d01b48b1a9f85d = player common_item::function_c4c43ebb7aa636dc("weapon", {
          #slotname: #"hash_95573c006ee1f039"});

        if(var_d6d01b48b1a9f85d.weaponobj.conversionkit) {
          options[1] = {
            #weapon: var_d6d01b48b1a9f85d.weaponobj, #type: "weapon", #name: var_d6d01b48b1a9f85d.name
          };
        }
      }
    }
  }

  if(!isDefined(level.var_e78d2aa742312b7e[xuid])) {
    level.var_e78d2aa742312b7e[xuid] = [];
  }

  foreach(index, option in options) {
    if(!option.weapon) {
      continue;
    }

    if(!isDefined(level.var_e78d2aa742312b7e[xuid][index])) {
      level.var_e78d2aa742312b7e[xuid][index] = {};
    }

    var_aca0e49333b83af1 = level.var_e78d2aa742312b7e[xuid][index];

    if(var_aca0e49333b83af1.weapon == option.weapon) {
      continue;
    }

    if(var_aca0e49333b83af1.handle) {
      foreach(var_f3b6cf44fc45b46b, var_342fbae09abe2ab in level.var_8419acdb385780db[var_aca0e49333b83af1.handle]) {
        if(xuid == var_342fbae09abe2ab) {
          level.var_8419acdb385780db[var_aca0e49333b83af1.handle][var_f3b6cf44fc45b46b] = undefined;
          function_cdc669dbc8ea2101(level.var_8419acdb385780db[var_aca0e49333b83af1.handle]);
          break;
        }
      }

      if(level.var_8419acdb385780db[var_aca0e49333b83af1.handle].size == 0) {
        player setclientomnvar("ui_ob_selectable_reward_weapon_handle_" + index + 1, -1);
        function_a76fdf4e079af7be(var_aca0e49333b83af1.handle);
        level.var_8419acdb385780db[var_aca0e49333b83af1.handle] = undefined;

        if(level.var_685fb57a1babacf0) {
          logstring("[OB_ITEM_SELECT] Released the weapon map handle [" + var_aca0e49333b83af1.handle + "] held by player [" + (player.name ?? xuid) + "]. Weapons Added: " + level.var_8419acdb385780db.size);
        }
      }
    }

    weaponmaphandle = function_646cc662db6a3fe0(level.var_e885e808ca5a7060, option.weapon);

    if(weaponmaphandle) {
      thread function_d14ee364d85b45f7(player, "ui_ob_selectable_reward_weapon_handle_" + index + 1, weaponmaphandle);
      var_aca0e49333b83af1.handle = weaponmaphandle;
      var_aca0e49333b83af1.weapon = option.weapon;

      if(!isDefined(level.var_8419acdb385780db[weaponmaphandle])) {
        level.var_8419acdb385780db[weaponmaphandle] = [];
      }

      level.var_8419acdb385780db[weaponmaphandle][level.var_8419acdb385780db[weaponmaphandle].size] = xuid;

      if(level.var_685fb57a1babacf0) {
        logstring("[OB_ITEM_SELECT] Added the weapon map handle [" + weaponmaphandle + "] for player [" + (player.name ?? xuid) + "]. Weapons Added: " + level.var_8419acdb385780db.size);
      }
    }
  }

  if(instance.isexotic) {
    options[1] = undefined;
  }
}

function private function_d14ee364d85b45f7(player, omnvar, weaponmaphandle) {
  player endon(#"disconnect");
  waitframe();

  if(player && player isconnected()) {
    player setclientomnvar(omnvar, weaponmaphandle);
  }
}

function private function_8402869102e3b2ec(player, xuid) {
  if(level.var_e78d2aa742312b7e[xuid]) {
    foreach(entry in level.var_e78d2aa742312b7e[xuid]) {
      if(isDefined(level.var_8419acdb385780db[entry.handle])) {
        level.var_8419acdb385780db[entry.handle] = arrayremove(level.var_8419acdb385780db[entry.handle], xuid);

        if(level.var_8419acdb385780db[entry.handle].size == 0) {
          function_a76fdf4e079af7be(entry.handle);
          level.var_8419acdb385780db[entry.handle] = undefined;

          if(level.var_685fb57a1babacf0) {
            logstring("[OB_ITEM_SELECT] Released the weapon map handle [" + entry.handle + "] held by player [" + (player.name ?? xuid) + "]. Weapons Added: " + level.var_8419acdb385780db.size);
          }
        }
      }
    }

    level.var_e78d2aa742312b7e[xuid] = undefined;
  }
}

function private function_eae3d29fb3b9d128() {
  utility::flag_wait("items_database_init");
  level.var_807e51ff19b94a94 = [];
  level.var_1aca1c6e33605918 = [];
  itemnames = function_b79f7feabd9df55d(#"super");

  foreach(name in itemnames) {
    itembundle = getscriptbundlefieldvalues(name, [#"subtype", #"ref"]);
    ref = itembundle.ref;

    if("equip_super_grappling_hook_sm" == ref) {
      continue;
    }

    if("equip_portal_summon_sat" == ref) {
      ref = "equip_super_portal_summon";
    }

    if(itembundle.subtype == "major") {
      level.var_807e51ff19b94a94[level.var_807e51ff19b94a94.size] = ref;
      continue;
    }

    if(itembundle.subtype == "minor") {
      level.var_1aca1c6e33605918[level.var_1aca1c6e33605918.size] = ref;
    }
  }
}