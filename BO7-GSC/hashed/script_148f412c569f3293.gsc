/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_148f412c569f3293.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_27623f7ac600060c;
#using script_50bca8faff139478;
#using script_734dce84c468439b;
#using script_9b5f893c39bde3a;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;
#using scripts\mp\ob\ob_reward_select;
#using scripts\mp\ob\ob_skill_select;
#using scripts\mp\ob\ob_skill_selection;
#using scripts\mp\supers;

#namespace namespace_1df2b87c9ee61204;

function autoexec main() {
  if(!common_item::items_isenabled()) {
    return;
  }

  if(!getdvarint(@ "hash_f59d2af7e500d46b", 1)) {
    return;
  }

  utility::flag_wait("common_items_init");
  utility::registersharedfunc(#"item_select", #"hash_d5c11600b4fc26b9", &function_f5c0d2bd620169a4);
  callback::add(#"cache_opened", &function_1951ae23a618fc1b);
  callback::add("lootcache_looted", &function_fcec9cf38ac2f3dd);
  callback::add(#"player_disconnect", &onplayerdisconnect);
  callback::add(#"hash_e2c6786dd2a9063", &function_37c677a0688cb904);
  callback::add(#"hash_428f65b6d51787a9", &function_551d94000edad68);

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
  devgui::function_9082edeb5db93280("<dev string:x152>");
  devgui::function_eaac4ba4b3caf621("<dev string:x164>", @ "hash_13b13d8336999e21");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x176>", "<dev string:x191>", &function_513a59988d5fbfef);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x19d>", "<dev string:x1b9>", &function_5cf35aebe8c48e3c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c6>", "<dev string:x1de>", &function_75ef086b4052e39d);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ee>", "<dev string:x207>", &function_e3c4f9a6c31cbc7a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x215>", "<dev string:x22d>", &function_e91d0a23070b5174);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x23d>", "<dev string:x261>", &function_f93ed8f9d6a1f17c);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x271>", "<dev string:x28f>", &function_14b594bde709a844);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x29b>", "<dev string:x2ba>", &function_44818d3629e55337);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2c7>", "<dev string:x2e2>", &function_be75b3f7a504ae2);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2f2>", "<dev string:x30e>", &function_87cb1eac16c03dbf);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x31c>", "<dev string:x337>", &function_7b02cbfef8a197c1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x347>", "<dev string:x36e>", &function_f1af320df03f2713);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x37e>", "<dev string:x3a8>", &function_e9bc1b34149fcda4);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3b7>", "<dev string:x3e1>", &function_786fe04d2043ddfc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3f0>", "<dev string:x414>", &function_fe8298529cf5670a);
  devgui::function_77df7fe7dd273e10();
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

function function_55bae6c0c5e50953(var_30cc2dc179f3710b, var_3325d0eb2231cf18, var_3325d3eb2231d5b1, var_3325d2eb2231d37e) {
  self endon(#"disconnect");

  while(true) {
    while(!val::get("allow_reward_select")) {
      self waittill(#"allow_reward_select");
    }

    self setclientomnvar("ui_ob_selectable_reward_id_1", 0);
    self setclientomnvar("ui_ob_selectable_reward_id_2", 0);
    self setclientomnvar("ui_ob_selectable_reward_id_3", 0);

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

    if(isDefined(var_3325d2eb2231d37e)) {
      var_55fc20c7f461c526 = function_43b5ed5a14a56573(#"hash_80fe616a66bc2b79", var_3325d2eb2231d37e);

      if(isDefined(var_55fc20c7f461c526)) {
        self setclientomnvar("ui_ob_selectable_reward_id_3", var_55fc20c7f461c526);
      }
    }

    var_5ce0dbf5f38f284b = ob_skill_select::function_184eb6a2bf8dfc06() && !self.var_ee9dd6c37c4bb99b;

    if(var_5ce0dbf5f38f284b) {
      ob_skill_select::function_5f1a80de4407a33d();
    }

    ob_reward_select::function_837da4ea9afc7435();
    thread function_1c43a08346f99fba(var_30cc2dc179f3710b);
    var_b41a4adc294b3499 = utility::waittill_any_return("RewardSelectLeft", "RewardSelectRight", "RewardSelect3", "allow_reward_select", "last_stand_enter", "deactivate_ob_reward_select", "death", "entitydeleted");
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

    if(var_b41a4adc294b3499 == "RewardSelect3") {
      return 2;
    }

    return -1;
  }
}

function private function_107a19ba8e9d4bfb(assettype, assetref, var_c1611a65af8736a3, var_c203717b252e49b7, skilllevel, var_72b4fdb97118db5e, var_b2506fbaffe3fe0e) {
  var_c0d27eda3730387a = {
    #is_replaceable: var_b2506fbaffe3fe0e, #is_upgrade: var_72b4fdb97118db5e, #is_equipped: var_c1611a65af8736a3, #asset: assetref, #var_b14be9c9b6c6ccbb: assettype
  };

  if(isDefined(var_c203717b252e49b7)) {
    var_c0d27eda3730387a.description = getlocstringindex(getscriptbundlefieldvalue(var_c203717b252e49b7, #"descstring"));
  }

  if(isDefined(skilllevel)) {
    var_c0d27eda3730387a.skill_level = skilllevel;
  }

  return var_c0d27eda3730387a;
}

function private function_d1f4883f5539b473(assetref) {
  if(isxhashasset(assetref)) {
    return assetref;
  }

  return getxhashasset("skill:" + assetref);
}

function private function_b528615c0dce3d05(abilityref) {
  if(isxhashasset(abilityref)) {
    return abilityref;
  }

  return getxhashasset("super:" + abilityref);
}

function private function_55c10c1014749803(equipref) {
  tableinfo = level.equipment.table[equipref];

  if(isDefined(tableinfo) && isDefined(tableinfo.bundle.superref)) {
    fullbundlename = level.var_b72c376264827891[tableinfo.bundle.superref];

    if(isDefined(fullbundlename)) {
      return function_b528615c0dce3d05(fullbundlename);
    }
  }

  return function_b528615c0dce3d05(equipref);
}

function private function_cc80d42be9f0ca44(var_40f59b45e90be25c) {
  baseref = function_1b44a8bef83e8e02(var_40f59b45e90be25c, "_ob");
  fullbundlename = level.var_b72c376264827891[baseref];
  return function_b528615c0dce3d05(fullbundlename ?? var_40f59b45e90be25c);
}

function function_3fe3b855505e2c8b(var_30cc2dc179f3710b, var_6b26d0a59b76b334, var_1beaecc99fb0c2d3, var_f06bf262e0bdbfb1) {
  self endon(#"disconnect");
  var_cb18fbca207f8bda = getlocstringindex(var_1beaecc99fb0c2d3);

  while(!val::get("allow_reward_select")) {
    self waittill(#"allow_reward_select");
  }

  var_5ce0dbf5f38f284b = ob_skill_selection::function_a85b74b5444c831c() && !self.var_ee9dd6c37c4bb99b;

  if(var_5ce0dbf5f38f284b) {
    ob_skill_selection::function_8024ad8395a72b85();
  }

  if(var_30cc2dc179f3710b) {
    thread function_1c43a08346f99fba(var_30cc2dc179f3710b);
  }

  if(var_5ce0dbf5f38f284b) {
    ob_skill_selection::function_41d2d48df5af021();
  }

  return ob_skill_selection::function_d9353542f9f53014(var_6b26d0a59b76b334, var_cb18fbca207f8bda, var_f06bf262e0bdbfb1);
}

function function_8df94337cce4ddcf(var_30cc2dc179f3710b, var_7b955ef638656ecb, var_ce00b960e3d684a7, var_821f24df33d3c2d2, var_f06bf262e0bdbfb1) {
  if(isDefined(var_821f24df33d3c2d2)) {
    var_1beaecc99fb0c2d3 = var_821f24df33d3c2d2;
  } else {
    var_1beaecc99fb0c2d3 = var_ce00b960e3d684a7 == 2 ? &"SAT_WC/CHOICE_NIGHTMARE_SKILL" : &"SAT_WC/CHOICE_EXOTIC_SKILL";
  }

  return function_3fe3b855505e2c8b(var_30cc2dc179f3710b, var_7b955ef638656ecb, var_1beaecc99fb0c2d3, var_f06bf262e0bdbfb1);
}

function private function_3b98ec3b104d8d9(instance, player, list, count) {
  if(!isDefined(instance.var_d27143b44df10a3)) {
    instance.var_d27143b44df10a3 = [];
  }

  xuid = player getxuid();

  if(instance.var_d27143b44df10a3[xuid] && (!instance.var_51d6054cf55a35b7[xuid] || instance.var_51d6054cf55a35b7[xuid] == player.operatorlootid)) {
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
    } else if(itembundle.subtype == "exotic_skill" || itembundle.subtype == "nightmare_skill") {
      var_fea25f7ebc743532 = player.var_171e758625364ee0[itembundle.subtype][0];

      if(var_fea25f7ebc743532 && level.var_5ff959d4abc65644[var_fea25f7ebc743532][0].itemspawnentry == items[i]) {
        continue;
      }

      var_9c5a82fcbb086794 = player.var_171e758625364ee0[itembundle.subtype][1];

      if(var_9c5a82fcbb086794 && level.var_5ff959d4abc65644[var_9c5a82fcbb086794][0].itemspawnentry == items[i]) {
        continue;
      }
    } else if(itembundle.subtype == "major_ability_upgrade" || itembundle.subtype == "minor_ability_upgrade") {
      superref = supers_mp::getcurrentsuperref(itembundle.subtype == "major_ability_upgrade" ? #"default" : #"tactical");
      var_584d70f23a36ee7d = level.var_df3fc2ed023c3c0d[getxhash(superref)];

      if(var_584d70f23a36ee7d.size == 0) {
        continue;
      }

      if(player.var_bcde97a1f15e0648[var_584d70f23a36ee7d[1].skillref] == 1) {
        items[i] = var_584d70f23a36ee7d[2].itemspawnentry;
      } else if(player.var_bcde97a1f15e0648[var_584d70f23a36ee7d[2].skillref] == 2) {
        items[i] = var_584d70f23a36ee7d[1].itemspawnentry;
      } else {
        items[i] = var_584d70f23a36ee7d[randomintrange(1, 3)].itemspawnentry;
      }
    } else if(itembundle.subtype == "rescue_token" && player utility::callsharedfunc(#"ob", #"hash_4e9c432bfc3f4504") > 0) {
      continue;
    } else {
      var_e7326f6fcf450ebc = player common_item::function_c4c43ebb7aa636dc(type);

      if(var_e7326f6fcf450ebc.name == items[i]) {
        continue;
      }
    }

    instance.var_d27143b44df10a3[xuid][instance.var_d27143b44df10a3[xuid].size] = {
      #super: superref, #weapon: weaponobj, #subtype: itembundle.subtype, #type: type, #name: items[i]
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
    assertmsg("<dev string:x424>");
  }
}

function private function_68ba352ce854066b(instance, player) {
  xuid = player getxuid();
  options = instance.var_d27143b44df10a3[xuid];

  if(!options || player.var_a4730faa314d4569) {
    return -1;
  }

  if(options[0].subtype == "major_ability_upgrade") {
    if(options[0].super != player supers_mp::getcurrentsuperref(#"default")) {
      options[0] = options[1];
      options[1] = undefined;

      if(options.size == 0) {
        return -1;
      }
    }
  } else if(options[0].subtype == "minor_ability_upgrade") {
    if(options[0].super != player supers_mp::getcurrentsuperref(#"tactical")) {
      options[0] = options[1];
      options[1] = undefined;

      if(options.size == 0) {
        return -1;
      }
    }
  } else if(options[1].subtype == "major_ability_upgrade") {
    if(options[1].super != player supers_mp::getcurrentsuperref(#"default")) {
      options[1] = undefined;

      if(options.size == 0) {
        return -1;
      }
    }
  } else if(options[1].subtype == "minor_ability_upgrade") {
    if(options[1].super != player supers_mp::getcurrentsuperref(#"tactical")) {
      options[1] = undefined;

      if(options.size == 0) {
        return -1;
      }
    }
  }

  if(level.var_cead0170a5b9b5eb && options[0].weapon) {
    function_d39fce9af84f0a66(instance, player, xuid);
    player.var_e255db54b20e6285 = instance;
  }

  player.var_a4730faa314d4569 = 1;

  if(instance.isexotic) {
    assert(options.size == 1, "<dev string:x47f>");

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

      if(function_5ec16980330fc36f(options[0].weapon)) {
        var_d6d01b48b1a9f85d = function_e29d92c7411b0446(options[0].weapon);

        if(isDefined(var_d6d01b48b1a9f85d)) {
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

      var_388d8f529fd6af86 = player.var_171e758625364ee0[options[0].subtype];

      if(var_388d8f529fd6af86.size) {
        options[0].var_72b4fdb97118db5e = undefined;

        if(!instance.var_8ed41bd7f5cb740[xuid] && instance.var_154f12a4fb056f4f[xuid] != options[0].name && instance.var_154f12a4fb056f4f[xuid] != level.var_5ff959d4abc65644[options[0].skillref][0].itemspawnentry && options[0].skilllevel < options[0].maxSkillLevel) {
          options[0].name = level.var_5ff959d4abc65644[options[0].skillref][options[0].skilllevel + 1].itemspawnentry;
          options[0].var_72b4fdb97118db5e = 1;
          player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_1", 1);
        } else {
          player setclientomnvar("ui_ob_selectable_reward_is_new_1", 1);
        }

        var_fea25f7ebc743532 = var_388d8f529fd6af86[0];
        var_94adb1651f05dacd = player.var_dca458d5323eaa16[var_fea25f7ebc743532];
        var_86b3b2f68f9f5a21 = level.var_5ff959d4abc65644[var_fea25f7ebc743532][0].maxSkillLevel;
        var_9c43b88c770b0436 = level.var_5ff959d4abc65644[var_fea25f7ebc743532][var_94adb1651f05dacd].itemspawnentry;
        assert(isDefined(var_94adb1651f05dacd));

        if(instance.var_8ed41bd7f5cb740[xuid] || var_86b3b2f68f9f5a21 == var_94adb1651f05dacd || instance.var_154f12a4fb056f4f[xuid] == var_9c43b88c770b0436) {
          options[1] = {
            #skillref: var_fea25f7ebc743532, #subtype: options[0].subtype, #type: "generic", #name: var_9c43b88c770b0436
          };
          player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 1);
        } else {
          options[1] = {
            #skillref: var_fea25f7ebc743532, #var_72b4fdb97118db5e: 1, #subtype: options[0].subtype, #type: "generic", #name: level.var_5ff959d4abc65644[var_fea25f7ebc743532][var_94adb1651f05dacd + 1].itemspawnentry
          };
          player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_2", 1);
        }

        var_9c5a82fcbb086794 = var_388d8f529fd6af86[1];

        if(var_9c5a82fcbb086794) {
          var_ca40a8404651efeb = player.var_dca458d5323eaa16[var_9c5a82fcbb086794];
          var_3bd920b90fcf2f3 = level.var_5ff959d4abc65644[var_9c5a82fcbb086794][0].maxSkillLevel;
          var_ba88a4fb500cffd0 = level.var_5ff959d4abc65644[var_9c5a82fcbb086794][var_ca40a8404651efeb].itemspawnentry;
          assert(isDefined(var_ca40a8404651efeb));

          if(instance.var_8ed41bd7f5cb740[xuid] || var_3bd920b90fcf2f3 == var_ca40a8404651efeb || instance.var_154f12a4fb056f4f[xuid] == var_ba88a4fb500cffd0) {
            options[2] = {
              #skillref: var_9c5a82fcbb086794, #subtype: options[0].subtype, #type: "generic", #name: var_ba88a4fb500cffd0
            };
            player setclientomnvar("ui_ob_selectable_reward_is_equipped_3", 1);
          } else {
            options[2] = {
              #skillref: var_9c5a82fcbb086794, #var_72b4fdb97118db5e: 1, #subtype: options[0].subtype, #type: "generic", #name: level.var_5ff959d4abc65644[var_9c5a82fcbb086794][var_ca40a8404651efeb + 1].itemspawnentry
            };
            player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_3", 1);
          }
        }

        var_1e1f801e8805ed1b = getscriptbundlefieldvalue(options[0].name, #"ref");

        if(var_1e1f801e8805ed1b) {
          var_51e27477b979110b = getscriptbundlefieldvalue(hashcat(%"skill:", var_1e1f801e8805ed1b), #"hash_8a8689a416ba2897");

          if(var_51e27477b979110b == var_fea25f7ebc743532 || var_51e27477b979110b == var_9c5a82fcbb086794) {
            player setclientomnvar("ui_ob_selectable_reward_is_new_1", 0);
            player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_1", 0);
            player setclientomnvar("ui_ob_selectable_reward_is_equipped_1", 1);
          }
        }
      } else {
        player setclientomnvar("ui_ob_selectable_reward_is_new_1", 1);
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

  var_d80b9af675cc8273 = options[0].subtype == "exotic_skill" || options[0].subtype == "nightmare_skill";
  var_8975219bfbfc8294 = var_d80b9af675cc8273 && getdvarint(@ "hash_13b13d8336999e21", 0) != 0;

  if(var_8975219bfbfc8294) {
    var_ce00b960e3d684a7 = options[0].subtype == "nightmare_skill" ? 2 : 1;
    var_7b955ef638656ecb = [];
    var_388d8f529fd6af86 = player.var_171e758625364ee0[options[0].subtype];
    var_4c94d8fe1a3e240d = 0;
    var_dc58b06f67361dec = undefined;
    var_aa5d6b7be73d367b = undefined;
    var_c1611a65af8736a3 = 0;
    var_51e27477b979110b = undefined;
    var_40639cb5246475fb = undefined;

    for(var_4c94d8fe1a3e240d = 0; var_4c94d8fe1a3e240d < options.size; var_4c94d8fe1a3e240d++) {
      if(!isDefined(options[var_4c94d8fe1a3e240d])) {
        continue;
      }

      var_dc58b06f67361dec = getscriptbundlefieldvalue(options[var_4c94d8fe1a3e240d].name, #"ref");
      var_aa5d6b7be73d367b = function_d1f4883f5539b473(var_dc58b06f67361dec);
      skillref = getscriptbundlefieldvalue(var_aa5d6b7be73d367b, #"hash_8a8689a416ba2897");
      var_c1611a65af8736a3 = isDefined(player.var_dca458d5323eaa16[skillref]);
      var_72b4fdb97118db5e = options[var_4c94d8fe1a3e240d].var_72b4fdb97118db5e;
      var_b2506fbaffe3fe0e = var_4c94d8fe1a3e240d > 0;
      var_40639cb5246475fb = 0;

      if(!var_c1611a65af8736a3 || var_72b4fdb97118db5e) {
        var_40639cb5246475fb = getscriptbundlefieldvalue(var_aa5d6b7be73d367b, #"hash_3cffcc4b5cef55c4") ?? 0;
      } else {
        var_40639cb5246475fb = player.var_dca458d5323eaa16[skillref];
      }

      var_7b955ef638656ecb[var_4c94d8fe1a3e240d] = function_107a19ba8e9d4bfb("skill", var_aa5d6b7be73d367b, var_c1611a65af8736a3, options[var_4c94d8fe1a3e240d].name, var_40639cb5246475fb, var_72b4fdb97118db5e, var_b2506fbaffe3fe0e);
    }

    var_7f5d0a08e45040ca = 1;

    if(options[0].subtype == "nightmare_skill" && player.var_ed1c1b178bc1175b > 1) {
      var_7f5d0a08e45040ca = 2;
    } else if(options[0].subtype == "exotic_skill" && player.var_ed1c1b178bc1175b > 0) {
      var_7f5d0a08e45040ca = 2;
    }

    var_921caa6ff8f76e4d = var_388d8f529fd6af86.size >= var_7f5d0a08e45040ca;
    var_7849f996bbfc820c = player function_8df94337cce4ddcf(instance, var_7b955ef638656ecb, var_ce00b960e3d684a7, undefined, var_921caa6ff8f76e4d);

    if(player.var_a7938b5539938bfe) {
      player.var_a7938b5539938bfe--;
      var_7849f996bbfc820c = 0;
    }
  } else {
    var_7849f996bbfc820c = player function_55bae6c0c5e50953(instance, options[0].name, options[1].name, options[2].name);

    if(var_7849f996bbfc820c == 0 && options.size == 3 && var_d80b9af675cc8273) {
      waitframe();
      player setclientomnvar("ui_ob_selectable_reward_is_new_1", 0);
      player setclientomnvar("ui_ob_selectable_reward_is_equipped_1", 0);
      player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", 0);
      player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_1", 0);
      player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_2", 0);
      item1 = level.var_5ff959d4abc65644[options[1].skillref][player.var_dca458d5323eaa16[options[1].skillref]].itemspawnentry;
      item2 = level.var_5ff959d4abc65644[options[2].skillref][player.var_dca458d5323eaa16[options[2].skillref]].itemspawnentry;
      var_7849f996bbfc820c = player function_55bae6c0c5e50953(instance, item1, item2);

      if(var_7849f996bbfc820c >= 0) {
        player.var_a7938b5539938bfe = var_7849f996bbfc820c;
        var_7849f996bbfc820c = 0;
      }
    }
  }

  for(i = 0; i < 3; i++) {
    j = i + 1;
    player setclientomnvar("ui_ob_selectable_reward_conversion_id_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_is_loadout_weapon_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_num_attachments_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_is_equipped_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_ammo_mod_index_" + j, 0);
    player setclientomnvar("ui_ob_selectable_reward_is_new_" + j, 0);
  }

  player.var_a4730faa314d4569 = undefined;
  player.var_e255db54b20e6285 = undefined;
  return var_7849f996bbfc820c;
}

function private function_21ba59c9071828bd(instance, player, index, xuid, option, newitembundle) {
  player endon(#"disconnect");
  skillbundle = getscriptbundlefieldvalues(hashcat(%"skill:", newitembundle.ref), [#"hash_8a8689a416ba2897", #"hash_3cffcc4b5cef55c4", #"maxSkillLevel"]);

  if(!skillbundle.skillref || player.var_dca458d5323eaa16[skillbundle.skillref] == skillbundle.skilllevel) {
    return;
  }

  var_7d4dffb184602c6c = instance.var_d27143b44df10a3[xuid].size;
  var_b3b708bfeab41332 = option.subtype == "exotic_skill" ? 1 : 2;

  if(!isDefined(player.var_ed1c1b178bc1175b) || player.var_ed1c1b178bc1175b < var_b3b708bfeab41332) {
    var_425747011984ea95 = player.var_171e758625364ee0[option.subtype][0];
    var_e6e738f904d9141e = player.var_dca458d5323eaa16[var_425747011984ea95];
  } else if(isDefined(player.var_a7938b5539938bfe)) {
    var_425747011984ea95 = player.var_171e758625364ee0[option.subtype][player.var_a7938b5539938bfe];
    var_e6e738f904d9141e = player.var_dca458d5323eaa16[var_425747011984ea95];
    player.var_171e758625364ee0[option.subtype][player.var_a7938b5539938bfe] = undefined;
    var_bfe1240fc79139cb = player.var_a7938b5539938bfe;
    player.var_a7938b5539938bfe = undefined;
  } else if(player.var_171e758625364ee0[option.subtype].size == 1) {
    var_317edd0bf8e8323b = 1;
  }

  if(getdvarint(@ "hash_fa536bc1c4c0d1ac", 0) && isDefined(player.var_dca458d5323eaa16[skillbundle.skillref])) {
    player utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", skillbundle.skillref);

    if(var_317edd0bf8e8323b) {
      instance.var_d27143b44df10a3[xuid] = [];
    }

    waitframe();
  }

  if(player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, 1)) {
    if(option.subtype == "exotic_skill") {
      player thread hud_message::showsplash(option.var_72b4fdb97118db5e ? #"hash_740c35563b0a60e" : #"hash_1be30733c3375123");
    } else {
      player thread hud_message::showsplash(option.var_72b4fdb97118db5e ? #"hash_25f1a009a9c23b59" : #"hash_bc03e0ac15412300");
    }

    if(option.var_72b4fdb97118db5e || var_317edd0bf8e8323b) {
      if(!isDefined(instance.var_8ed41bd7f5cb740)) {
        instance.var_8ed41bd7f5cb740 = [];
      }

      instance.var_8ed41bd7f5cb740[xuid] = 1;
    }

    if(index == 0 && var_425747011984ea95) {
      option.skillref = var_425747011984ea95;
      option.skilllevel = var_e6e738f904d9141e;
      option.maxSkillLevel = level.var_5ff959d4abc65644[var_425747011984ea95][0].maxSkillLevel;
      option.name = level.var_5ff959d4abc65644[var_425747011984ea95][var_e6e738f904d9141e].itemspawnentry;
      player utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_425747011984ea95);
    }

    if(var_7d4dffb184602c6c == 1 || var_317edd0bf8e8323b) {
      instance.var_d27143b44df10a3[xuid] = [];
    }

    return;
  }

  if(isDefined(var_bfe1240fc79139cb)) {
    player.var_171e758625364ee0[option.subtype][var_bfe1240fc79139cb] = var_425747011984ea95;
  }
}

function private function_389edea8a57ee508(instance, player, index, xuid, option, newitembundle) {
  player endon(#"disconnect");
  var_7d4dffb184602c6c = instance.var_d27143b44df10a3[xuid].size;
  var_3b05ce84776ac811 = player.var_171e758625364ee0[option.subtype];

  if(var_3b05ce84776ac811 && getdvarint(@ "hash_fa536bc1c4c0d1ac", 0)) {
    var_425747011984ea95 = var_3b05ce84776ac811;
    var_e6e738f904d9141e = player.var_bcde97a1f15e0648[var_3b05ce84776ac811];
    player utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_3b05ce84776ac811);
    waitframe();
  }

  skillbundle = getscriptbundlefieldvalues(hashcat(%"skill:", newitembundle.ref), [#"hash_8a8689a416ba2897", #"hash_3cffcc4b5cef55c4"]);

  if(skillbundle.skillref && player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", skillbundle.skillref, skillbundle.skilllevel, 1)) {
    player thread hud_message::showsplash(#"hash_b87201b0fee931b2");

    if(var_425747011984ea95) {
      option.name = level.var_5ff959d4abc65644[var_425747011984ea95][var_e6e738f904d9141e].itemspawnentry;
    } else if(var_7d4dffb184602c6c == 1) {
      instance.var_d27143b44df10a3[xuid] = [];
    } else {
      instance.var_d27143b44df10a3[xuid][index] = undefined;
      function_cdc669dbc8ea2101(instance.var_d27143b44df10a3[xuid]);
    }

    return;
  }

  if(var_425747011984ea95) {
    player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_425747011984ea95, var_e6e738f904d9141e, 1);
  }
}

function private function_5e5c7083dfb3c733(instance, player, index, var_bc9fa6df155b600) {
  xuid = player getxuid();
  option = instance.var_d27143b44df10a3[xuid][index];

  if(!option) {
    return;
  }

  newitembundle = getscriptbundle(option.name);

  if(newitembundle.subtype == "exotic_skill" || newitembundle.subtype == "nightmare_skill") {
    thread function_21ba59c9071828bd(instance, player, index, xuid, option, newitembundle);
    return;
  }

  if(newitembundle.subtype == "major_ability_upgrade" || newitembundle.subtype == "minor_ability_upgrade") {
    thread function_389edea8a57ee508(instance, player, index, xuid, option, newitembundle);
    return;
  }

  if(newitembundle.subtype == "rescue_token") {
    player setplayerdata("common", "rescueTokenBalance", 1);
    player.var_77fecdad95537975 = 1;
    instance.var_d27143b44df10a3[xuid][index] = undefined;
    function_cdc669dbc8ea2101(instance.var_d27143b44df10a3[xuid]);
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
    assertmsg("<dev string:x4ca>" + getxhashsourcename(option.name));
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
    if(getdvarint(@ "hash_86bb7fa9780e922e", 1)) {
      if(!isDefined(instance.var_51d6054cf55a35b7)) {
        instance.var_51d6054cf55a35b7 = [];
      }

      instance.var_51d6054cf55a35b7[xuid] = player.operatorlootid;
    }

    instance.var_d27143b44df10a3[xuid][1] = undefined;
    instance.var_d27143b44df10a3[xuid][2] = undefined;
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
  params.item notify(#"hash_3ae3c300e1469d62");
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
      instance.var_d27143b44df10a3[xuid][2] = undefined;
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
  abilityRef2 = params[1] == "<dev string:x4f6>" ? undefined : params[1];

  if(int(params[2]) == 1) {
    slot = #"default";
  } else {
    slot = #"tactical";
  }

  function_95f9ecc2af4693f6(level.players[0].origin, abilityRef1, abilityRef2, slot);
}

function private function_34849e5d6b5b9ded(var_641a5946f172bffd) {
  var_d7a8f33465bf1740 = [];
  var_25bf6b76674ed32b = level.var_5ff959d4abc65644;
  var_98bafa4b2480708e = var_641a5946f172bffd == "<dev string:x4fb>" ? #"nightmare" : #"end_game";

  foreach(skillref, var_74aee428cb08847c in var_25bf6b76674ed32b) {
    if(isDefined(var_74aee428cb08847c[0]) && var_74aee428cb08847c[0].skillcategory == var_98bafa4b2480708e) {
      info = {};
      info.asset = var_74aee428cb08847c[0].asset;
      info.itemspawnentry = var_74aee428cb08847c[0].itemspawnentry;
      info.maxSkillLevel = var_74aee428cb08847c[0].maxSkillLevel;
      info.skillref = skillref;
      var_d7a8f33465bf1740[var_d7a8f33465bf1740.size] = info;
    }

    if(var_d7a8f33465bf1740.size >= 3) {
      break;
    }
  }

  return var_d7a8f33465bf1740;
}

function private function_89d53b507d5e45a6(var_5b506bdb4305cbb3, skilllevel, var_c1611a65af8736a3, var_72b4fdb97118db5e, var_b2506fbaffe3fe0e) {
  var_74aee428cb08847c = level.var_5ff959d4abc65644[var_5b506bdb4305cbb3.skillref];
  var_c203717b252e49b7 = var_74aee428cb08847c[skilllevel].itemspawnentry;
  var_95734d91264c8fa1 = var_74aee428cb08847c[skilllevel].asset;
  return function_107a19ba8e9d4bfb("<dev string:x50b>", var_95734d91264c8fa1, var_c1611a65af8736a3, var_c203717b252e49b7, skilllevel, var_72b4fdb97118db5e, var_b2506fbaffe3fe0e);
}

function private function_b61c3ef8d2e87a74(var_30cc2dc179f3710b, var_7b955ef638656ecb, var_ce00b960e3d684a7, var_821f24df33d3c2d2, var_f06bf262e0bdbfb1) {
  self endon(#"disconnect");
  var_7849f996bbfc820c = function_8df94337cce4ddcf(var_30cc2dc179f3710b, var_7b955ef638656ecb, var_ce00b960e3d684a7, var_821f24df33d3c2d2, var_f06bf262e0bdbfb1);

  if(var_7849f996bbfc820c < 0) {
    iprintlnbold("<dev string:x511>");
    return;
  }

  if(isDefined(self.var_a7938b5539938bfe)) {
    var_8dfd9d2f0d203773 = function_8a9e3d131f74a874(var_7b955ef638656ecb, 0);
    var_5426d79d3a044915 = function_8a9e3d131f74a874(var_7b955ef638656ecb, self.var_a7938b5539938bfe + 1);
    iprintlnbold("<dev string:x52a>" + var_8dfd9d2f0d203773 + "<dev string:x540>" + var_5426d79d3a044915);
    self.var_a7938b5539938bfe = undefined;
    return;
  }

  var_8dfd9d2f0d203773 = function_8a9e3d131f74a874(var_7b955ef638656ecb, var_7849f996bbfc820c);
  iprintlnbold("<dev string:x52a>" + var_8dfd9d2f0d203773 + "<dev string:x54d>" + var_7849f996bbfc820c + "<dev string:x555>");
}

function private function_8a9e3d131f74a874(var_7b955ef638656ecb, var_cccc0f1285302f5e) {
  if(!isDefined(var_7b955ef638656ecb[var_cccc0f1285302f5e])) {
    return ("<dev string:x557>" + var_cccc0f1285302f5e);
  }

  skillref = getscriptbundlefieldvalue(var_7b955ef638656ecb[var_cccc0f1285302f5e].asset, #"hash_8a8689a416ba2897");

  if(isDefined(skillref)) {
    return getxhashsourcename(skillref);
  }

  return "<dev string:x557>" + var_cccc0f1285302f5e;
}

function private function_513a59988d5fbfef() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x56a>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1);
}

function private function_5cf35aebe8c48e3c() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x59c>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1, undefined, 1);
}

function private function_75ef086b4052e39d() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x5d6>");

    return;
  }

  upgradelevel = minint(1, var_d7a8f33465bf1740[0].maxSkillLevel);
  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], upgradelevel, 1, 1);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1);
}

function private function_e3c4f9a6c31cbc7a() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x60c>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], var_d7a8f33465bf1740[0].maxSkillLevel, 1);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1);
}

function private function_e91d0a23070b5174() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 3) {
    iprintlnbold("<dev string:x643>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel - 1, 1, 0, 1);
  var_7b955ef638656ecb[2] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[2], var_d7a8f33465bf1740[2].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1, undefined, 1);
}

function private function_14b594bde709a844() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x4fb>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x679>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 2);
}

function private function_44818d3629e55337() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x4fb>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x6b1>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 2, undefined, 1);
}

function private function_7b02cbfef8a197c1() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x4fb>");

  if(var_d7a8f33465bf1740.size < 3) {
    iprintlnbold("<dev string:x6f1>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel - 1, 1, 0, 1);
  var_7b955ef638656ecb[2] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[2], var_d7a8f33465bf1740[2].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 2, undefined, 1);
}

function private function_be75b3f7a504ae2() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x4fb>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x72d>");

    return;
  }

  upgradelevel = minint(1, var_d7a8f33465bf1740[0].maxSkillLevel);
  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], upgradelevel, 1);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 1, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 2);
}

function private function_87cb1eac16c03dbf() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x4fb>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x769>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], var_d7a8f33465bf1740[0].maxSkillLevel, 1);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], var_d7a8f33465bf1740[1].maxSkillLevel, 1, 0, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 2);
}

function private function_f93ed8f9d6a1f17c() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x7a6>");

    return;
  }

  upgradelevel = minint(1, var_d7a8f33465bf1740[1].maxSkillLevel);
  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], upgradelevel, 1, 1, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1);
}

function private function_f1af320df03f2713() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x4fb>");

  if(var_d7a8f33465bf1740.size < 2) {
    iprintlnbold("<dev string:x7e6>");

    return;
  }

  upgradelevel = minint(1, var_d7a8f33465bf1740[1].maxSkillLevel);
  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[1], upgradelevel, 1, 1, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 2);
}

function private function_eca53a74142bc77e(superref, var_c1611a65af8736a3) {
  fullbundlename = level.var_b72c376264827891[superref];
  var_2f21f42b6774d6db = function_b528615c0dce3d05(fullbundlename ?? superref);
  return function_107a19ba8e9d4bfb("<dev string:x82c>", var_2f21f42b6774d6db, var_c1611a65af8736a3);
}

function private function_e9bc1b34149fcda4() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 1) {
    iprintlnbold("<dev string:x832>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_eca53a74142bc77e("<dev string:x877>", 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1);
}

function private function_786fe04d2043ddfc() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 1) {
    iprintlnbold("<dev string:x886>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_eca53a74142bc77e("<dev string:x877>", 0);
  var_7b955ef638656ecb[1] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], var_d7a8f33465bf1740[0].maxSkillLevel, 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1);
}

function private function_fe8298529cf5670a() {
  player = level.players[0];
  var_d7a8f33465bf1740 = function_34849e5d6b5b9ded("<dev string:x55d>");

  if(var_d7a8f33465bf1740.size < 1) {
    iprintlnbold("<dev string:x8cb>");

    return;
  }

  var_7b955ef638656ecb = [];
  var_7b955ef638656ecb[0] = function_89d53b507d5e45a6(var_d7a8f33465bf1740[0], 0, 0);
  var_7b955ef638656ecb[1] = function_eca53a74142bc77e("<dev string:x877>", 1);
  var_7b955ef638656ecb[2] = function_eca53a74142bc77e("<dev string:x909>", 1);
  player thread function_b61c3ef8d2e87a74(undefined, var_7b955ef638656ecb, 1, undefined, 1);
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

        refs = arrayremove(level.var_807e51ff19b94a94, var_e0f5b8a07c6c5454);
        refs = arrayrandomize(refs);
        var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid] = [];

        if(refs[0]) {
          var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid].size] = {
            #ref: refs[0]
          };
        }

        if(refs[1]) {
          var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid].size] = {
            #ref: refs[1]
          };
        }
      } else {
        var_e0f5b8a07c6c5454 = player equipment_mp::getcurrentequipment("secondary");
        refs = arrayremove(level.var_1aca1c6e33605918, var_e0f5b8a07c6c5454);
        refs = arrayrandomize(refs);
        var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid] = [];

        if(refs[0]) {
          var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid].size] = {
            #ref: refs[0]
          };
        }

        if(refs[1]) {
          var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid].size] = {
            #ref: refs[1]
          };
        }
      }

      if(level.var_2a010f82d868b9cc) {
        logstring("[OB_ABILITY_CASE] Presenting to player " + (player.name ?? "") + " the dynamic options " + (var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][0].ref ?? "") + " and " + (var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][1].ref ?? ""));
      }
    } else {
      var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid] = [];

      if(var_8a52f1ad442f7d5c.abilityRef1) {
        var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid].size] = {
          #ref: var_8a52f1ad442f7d5c.abilityRef1
        };
      }

      if(var_8a52f1ad442f7d5c.abilityRef2) {
        var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid].size] = {
          #ref: var_8a52f1ad442f7d5c.abilityRef2
        };
      }
    }
  }

  options = var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid];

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
    if(options[0].ref) {
      player setclientomnvar("ui_ob_selectable_reward_is_equipped_1", var_e0f5b8a07c6c5454 == function_1b44a8bef83e8e02(options[0].ref, "_ob"));
    }

    if(options[1].ref) {
      player setclientomnvar("ui_ob_selectable_reward_is_equipped_2", var_e0f5b8a07c6c5454 == function_1b44a8bef83e8e02(options[1].ref, "_ob"));
    }
  }

  var_7849f996bbfc820c = 0;
  var_f1bad5a7b77025b = level.var_bb86f77304f193c4.var_aab22481530ff9ff || level.var_bb86f77304f193c4.var_49178f6e5c220274;

  if(!var_f1bad5a7b77025b && getdvarint(@ "hash_13b13d8336999e21", 0) && !(options[0].upgraderef || options[1].upgraderef)) {
    var_33ef3142f976739 = [];

    for(var_61a4588638769a49 = 0; var_61a4588638769a49 < options.size; var_61a4588638769a49++) {
      if(!isDefined(options[var_61a4588638769a49]) || !isDefined(options[var_61a4588638769a49].ref)) {
        continue;
      }

      var_dc58b06f67361dec = var_8a52f1ad442f7d5c.var_d27143b44df10a3[xuid][var_61a4588638769a49].ref;
      var_c1611a65af8736a3 = var_e0f5b8a07c6c5454 == function_1b44a8bef83e8e02(var_dc58b06f67361dec, "_ob");
      var_2f21f42b6774d6db = var_8a52f1ad442f7d5c.slot == #"default" ? function_cc80d42be9f0ca44(var_dc58b06f67361dec) : function_55c10c1014749803(var_dc58b06f67361dec);
      var_33ef3142f976739[var_61a4588638769a49] = function_107a19ba8e9d4bfb("super", var_2f21f42b6774d6db, var_c1611a65af8736a3);
    }

    var_7849f996bbfc820c = player function_3fe3b855505e2c8b(var_8a52f1ad442f7d5c, var_33ef3142f976739, var_8a52f1ad442f7d5c.slot == #"default" ? &"SAT_OB/MAJOR_ABILITY" : &"SAT_OB/MINOR_ABILITY");
  } else {
    var_e13c7da23a2dd7b1 = [];

    for(var_61a4588638769a49 = 0; var_61a4588638769a49 < options.size; var_61a4588638769a49++) {
      if("equip_super_portal_summon" == options[var_61a4588638769a49].ref) {
        options[var_61a4588638769a49].ref = "equip_portal_summon_sat";
      }

      if(options[var_61a4588638769a49].upgraderef) {
        var_e13c7da23a2dd7b1[var_61a4588638769a49] = level.var_5ff959d4abc65644[options[var_61a4588638769a49].upgraderef][options[var_61a4588638769a49].upgradelevel].itemspawnentry;
      }
    }

    var_3325d0eb2231cf18 = var_e13c7da23a2dd7b1[0] ?? common_item_database::function_a4f0a21951180013(options[0].ref);
    var_3325d3eb2231d5b1 = var_e13c7da23a2dd7b1[1] ?? common_item_database::function_a4f0a21951180013(options[1].ref);
    var_7849f996bbfc820c = player function_55bae6c0c5e50953(var_8a52f1ad442f7d5c, var_3325d0eb2231cf18, var_3325d3eb2231d5b1);
  }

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
  var_1b0b8d181bc616d4 = options[var_7849f996bbfc820c].ref;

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

    foreach(BubbleShield in player.var_6c00fba3cff48bda) {
      BubbleShield notify(#"bubble_shield_end");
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

    var_867eee8bd7786b07 = player.var_171e758625364ee0["major_ability_upgrade"];

    if(var_867eee8bd7786b07) {
      var_2b9a37f3c82f5a34 = player.var_bcde97a1f15e0648[var_867eee8bd7786b07];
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

    var_867eee8bd7786b07 = player.var_171e758625364ee0["minor_ability_upgrade"];

    if(var_867eee8bd7786b07) {
      var_2b9a37f3c82f5a34 = player.var_bcde97a1f15e0648[var_867eee8bd7786b07];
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

  var_f29d3d8b640fb3bc = options[var_7849f996bbfc820c].upgraderef;

  if(var_f29d3d8b640fb3bc) {
    var_f38d59636847dd3 = options[var_7849f996bbfc820c].upgradelevel;
    player utility::callsharedfunc(#"skills", #"hash_81c597e30e6a6cd1", var_f29d3d8b640fb3bc, var_f38d59636847dd3, 1);
    options[var_7849f996bbfc820c].upgraderef = undefined;
    options[var_7849f996bbfc820c].upgradelevel = undefined;
  }

  player playsoundtoplayer("dx_wc_wcmr_upge_tacb_wcmissionremindupgener_08", player);
  utility::callsharedfunc(#"ob_gametype_story_mission", #"hash_b065bf3f05c1b1e2", player);
  var_8a52f1ad442f7d5c notify(#"hash_1654571e780f94b6", player, var_1b0b8d181bc616d4);
  player notify(#"hash_1654571e780f94b6", var_1b0b8d181bc616d4);

  if(var_e0f5b8a07c6c5454) {
    if(var_8a52f1ad442f7d5c.slot == #"default") {
      options[var_7849f996bbfc820c].ref = var_e0f5b8a07c6c5454 + "_ob";
    } else {
      options[var_7849f996bbfc820c].ref = var_e0f5b8a07c6c5454;
    }

    if(var_867eee8bd7786b07) {
      options[var_7849f996bbfc820c].upgraderef = var_867eee8bd7786b07;
      options[var_7849f996bbfc820c].upgradelevel = var_2b9a37f3c82f5a34;
      player utility::callsharedfunc(#"skills", #"hash_3ef454ea7778895e", var_867eee8bd7786b07);
    }
  } else {
    options[var_7849f996bbfc820c] = undefined;
    function_cdc669dbc8ea2101(options);
  }

  if(options.size == 0) {
    var_8a52f1ad442f7d5c disablescriptableplayeruse(player);
    var_8a52f1ad442f7d5c.var_6350da0b508327b4 = arraycombineunique(var_8a52f1ad442f7d5c.var_6350da0b508327b4, [player]);
  }
}

function private function_37c677a0688cb904(params) {
  player = params.player;

  if(!isPlayer(player)) {
    return;
  }

  skillbundle = level.var_5ff959d4abc65644[params.skillref][params.skilllevel];

  if(!skillbundle) {
    return;
  }

  if(!isDefined(player.var_171e758625364ee0)) {
    player.var_171e758625364ee0 = [];
  }

  if(skillbundle.skillcategory == #"end_game") {
    if(!isDefined(player.var_171e758625364ee0["exotic_skill"])) {
      player.var_171e758625364ee0["exotic_skill"] = [];
    }

    if(player.var_171e758625364ee0["exotic_skill"][0] && player.var_ed1c1b178bc1175b > 0) {
      player.var_171e758625364ee0["exotic_skill"][1] = params.skillref;
    } else {
      player.var_171e758625364ee0["exotic_skill"][0] = params.skillref;
    }

    return;
  }

  if(skillbundle.skillcategory == #"nightmare") {
    if(!isDefined(player.var_171e758625364ee0["nightmare_skill"])) {
      player.var_171e758625364ee0["nightmare_skill"] = [];
    }

    if(player.var_171e758625364ee0["nightmare_skill"][0] && player.var_ed1c1b178bc1175b > 1) {
      player.var_171e758625364ee0["nightmare_skill"][1] = params.skillref;
    } else {
      player.var_171e758625364ee0["nightmare_skill"][0] = params.skillref;
    }

    return;
  }

  if(skillbundle.skillcategory == #"ability") {
    if(skillbundle.abilityref == getxhash(player supers_mp::getcurrentsuperref(#"default"))) {
      player.var_171e758625364ee0["major_ability_upgrade"] = params.skillref;
      player setclientomnvar(o "hash_b150dd79f9f43b29", skillbundle.index + 1);
      return;
    }

    if(skillbundle.abilityref == getxhash(player supers_mp::getcurrentsuperref(#"tactical"))) {
      player.var_171e758625364ee0["minor_ability_upgrade"] = params.skillref;
      player setclientomnvar(o "hash_b150de79f9f43dea", skillbundle.index + 1);
    }
  }
}

function private function_551d94000edad68(params) {
  player = params.player;

  if(!isPlayer(player) || !player.var_171e758625364ee0.size) {
    return;
  }

  skillbundle = level.var_5ff959d4abc65644[params.skillref][params.skilllevel];

  if(!skillbundle) {
    return;
  }

  if(player.var_171e758625364ee0["exotic_skill"]) {
    var_5408ea8c31282957 = function_f02c63b99c9614c9(player.var_171e758625364ee0["exotic_skill"], params.skillref);

    if(isDefined(var_5408ea8c31282957)) {
      player.var_171e758625364ee0["exotic_skill"][var_5408ea8c31282957] = undefined;
      function_cdc669dbc8ea2101(player.var_171e758625364ee0["exotic_skill"]);
      return;
    }
  }

  if(player.var_171e758625364ee0["nightmare_skill"]) {
    var_7f11577437125c6c = function_f02c63b99c9614c9(player.var_171e758625364ee0["nightmare_skill"], params.skillref);

    if(isDefined(var_7f11577437125c6c)) {
      player.var_171e758625364ee0["nightmare_skill"][var_7f11577437125c6c] = undefined;
      function_cdc669dbc8ea2101(player.var_171e758625364ee0["nightmare_skill"]);
      return;
    }
  }

  if(params.skillref == player.var_171e758625364ee0["major_ability_upgrade"]) {
    player.var_171e758625364ee0["major_ability_upgrade"] = undefined;
    player setclientomnvar(o "hash_b150dd79f9f43b29", 0);
    return;
  }

  if(params.skillref == player.var_171e758625364ee0["minor_ability_upgrade"]) {
    player.var_171e758625364ee0["minor_ability_upgrade"] = undefined;
    player setclientomnvar(o "hash_b150de79f9f43dea", 0);
    return;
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
    assert(options.size == 1, "<dev string:x47f>");

    if(options[0].weapon && function_5ec16980330fc36f(options[0].weapon)) {
      var_d6d01b48b1a9f85d = function_e29d92c7411b0446(options[0].weapon);

      if(isDefined(var_d6d01b48b1a9f85d)) {
        options[1] = {
          #weapon: var_d6d01b48b1a9f85d.weaponobj, #type: "weapon", #name: var_d6d01b48b1a9f85d.name
        };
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
    options[2] = undefined;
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

function private function_5ec16980330fc36f(weaponobj) {
  if(utility::issharedfuncdefined(#"weapon", #"hash_d632d4a2fa14261c")) {
    return utility::callsharedfunc(#"weapon", #"hash_d632d4a2fa14261c", weaponobj);
  }

  return isDefined(weaponobj.conversionkit);
}

function private function_e29d92c7411b0446(var_caa81f49caeafd35) {
  player = self;

  if(weapon::function_6b74ecd475e99b4(var_caa81f49caeafd35)) {
    var_d6d01b48b1a9f85d = player common_item::function_c4c43ebb7aa636dc("weapon", {
      #slotname: #"hash_c6ec28944cfa9eec"});

    if(var_d6d01b48b1a9f85d.weaponobj.conversionkit && function_5ec16980330fc36f(var_d6d01b48b1a9f85d.weaponobj)) {
      return var_d6d01b48b1a9f85d;
    }

    return;
  }

  var_d6d01b48b1a9f85d = player common_item::function_c4c43ebb7aa636dc("weapon", {
    #slotname: #"hash_95573b006ee1ee86"});

  if(var_d6d01b48b1a9f85d.weaponobj.conversionkit && function_5ec16980330fc36f(var_d6d01b48b1a9f85d.weaponobj)) {
    return var_d6d01b48b1a9f85d;
  }

  var_d6d01b48b1a9f85d = player common_item::function_c4c43ebb7aa636dc("weapon", {
    #slotname: #"hash_95573c006ee1f039"
  });

  if(var_d6d01b48b1a9f85d.weaponobj.conversionkit && function_5ec16980330fc36f(var_d6d01b48b1a9f85d.weaponobj)) {
    return var_d6d01b48b1a9f85d;
  }
}