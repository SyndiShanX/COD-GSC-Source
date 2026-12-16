/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_127f8e5756ef723.gsc
*********************************************/

#using scripts\mp\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_60b91e84a69cf1cc;

function function_a9480dd3a6339d6a() {
  if(!getdvarint(@ "hash_ab61a3c338b17bdf", 1)) {
    return;
  }

  level callback::add(#"on_ai_killed", &on_ai_killed);
  level.var_f8bec8adb2dddf59 = throttle::throttle_initialize("loot_drop_killed", 1, level.framedurationseconds);
  level.var_3327cc6ea7faa2ba = getdvarint(@ "hash_1e0497d9069b47db", 0);
  level.var_c7b2dce499efc86d = getdvarint(@ "hash_133e4c334e41e879", 0);
  level.var_c19d8506d5d4f3f = getdvarfloat(@ "hash_837c6f2d5c3f6a9", 0);
  level.var_7302605f19cbc5f2 = [[], [getdvarfloat(@ "hash_a0615a22264154f4", 0.6), getdvarfloat(@ "hash_a0615b2226415727", 0.4), getdvarfloat(@ "hash_a0615c222641595a", 0), getdvarfloat(@ "hash_a0615d2226415b8d", 0), getdvarfloat(@ "hash_a061562226414c28", 0)], [getdvarfloat(@ "hash_ad22f1222ef67009", 0), getdvarfloat(@ "hash_ad22f0222ef66dd6", 0.7), getdvarfloat(@ "hash_ad22ef222ef66ba3", 0.3), getdvarfloat(@ "hash_ad22ee222ef66970", 0), getdvarfloat(@ "hash_ad22f5222ef678d5", 0)], [getdvarfloat(@ "hash_be4aa8223c81fa7e", 0), getdvarfloat(@ "hash_be4aa9223c81fcb1", 0), getdvarfloat(@ "hash_be4aa6223c81f618", 0.8), getdvarfloat(@ "hash_be4aa7223c81f84b", 0.2), getdvarfloat(@ "hash_be4aac223c82034a", 0)], [getdvarfloat(@ "hash_cc263f22466db953", 0), getdvarfloat(@ "hash_cc263e22466db720", 0), getdvarfloat(@ "hash_cc264122466dbdb9", 0), getdvarfloat(@ "hash_cc264022466dbb86", 0.9), getdvarfloat(@ "hash_cc264322466dc21f", 0.1)], [getdvarfloat(@ "hash_d8e7f6224f231ac8", 0), getdvarfloat(@ "hash_d8e7f7224f231cfb", 0), getdvarfloat(@ "hash_d8e7f8224f231f2e", 0), getdvarfloat(@ "hash_d8e7f9224f232161", 0.9), getdvarfloat(@ "hash_d8e7fa224f232394", 0.1)]];
  level.var_7302605f19cbc5f2[0] = level.var_7302605f19cbc5f2[1];

  if(getdvarint(@ "hash_2cdd89102afc865e", 0)) {
    level.var_b6c3ca068782a9cb = &function_984c034cc4b2a414;
    level.var_3836af4596707c8c = &function_d890eb8054e522d;
  }

  level.var_2a0ead9138720590 = [];
  var_59f15d84cdc923a6 = getscriptbundlefieldvalues(level.gametypebundle.var_3842463aacfdc5ca, [#"zonedefs"]);

  foreach(entry in var_59f15d84cdc923a6.zonedefs) {
    if(!isDefined(entry.zonename)) {
      continue;
    }

    level.var_2a0ead9138720590[entry.zonename] = [];
    var_73f8bbc149a25495 = getscriptbundlefieldvalues(hashcat(%"itemspawnzonedef:", entry.zonedef), [#"hash_32a95aa45b53f917"]);

    if(!isDefined(var_73f8bbc149a25495.var_a72bc938c97bce90)) {
      continue;
    }

    foreach(var_95786ac0ca45f7de in var_73f8bbc149a25495.var_a72bc938c97bce90) {
      if(!isDefined(var_95786ac0ca45f7de.scriptkey) || var_95786ac0ca45f7de.var_fc47c362d6d23c22 == 0 || !var_95786ac0ca45f7de.itemspawnlist) {
        continue;
      }

      level.var_2a0ead9138720590[entry.zonename][var_95786ac0ca45f7de.scriptkey] = {
        #quantity: var_95786ac0ca45f7de.var_71cdf4b87112e3c1, #list: hashcat(%"itemspawnlist:", var_95786ac0ca45f7de.itemspawnlist)
      };
    }
  }
}

function on_ai_killed(params) {
  if(self.var_a13bed1ac47e1b2c || self.var_66f3cbed3259b86f || !(isDefined(self.origin) && isDefined(self.subclass)) || level.var_3327cc6ea7faa2ba) {
    self.var_407c65c25802195b = undefined;
    return;
  }

  region = region_difficulty_manager::function_f9fbb630598afdc7(self.origin);

  if(region.name == "scorpio_interior") {
    zone_name = "scorpio_interior";
  } else {
    zone_name = region.difficultyint >= 2 ? "difficulty" + region.difficultyint : "global";
  }

  var_2a7d56c83949ea16 = level.var_2a0ead9138720590[zone_name];

  if(!isDefined(var_2a7d56c83949ea16)) {
    if(level.var_c7b2dce499efc86d) {
      logstring("[OB_LOOT_DROP] failed to find a zone [" + zone_name + "]");
    }

    self.var_407c65c25802195b = undefined;
    return;
  }

  var_49dccdc5815afced = self.var_e94a0381e288005e ?? getxhash(self.subclass);
  var_540fdcba6b27a70d = level.var_2a0ead9138720590[zone_name][var_49dccdc5815afced];

  if(!var_540fdcba6b27a70d) {
    if(level.var_c7b2dce499efc86d) {
      logstring("[OB_LOOT_DROP] failed to find a script key [" + self.subclass + "] in zone [" + zone_name + "]");
    }

    self.var_407c65c25802195b = undefined;
    return;
  }

  itemspawnlist = var_540fdcba6b27a70d.list;
  var_769d0fa9ec0bd603 = var_540fdcba6b27a70d.quantity;

  if(isDefined(self.var_e38e3beafc581d37)) {
    itemspawnlist = self.var_e38e3beafc581d37;
  }

  var_d5a5608a02b1c79e = getDvar(@ "hash_a6a124879b28d19d", "<dev string:x24>");

  if(var_d5a5608a02b1c79e != "<dev string:x24>") {
    itemspawnlist = var_d5a5608a02b1c79e;
  }

  subclass = self.subclass;

  spawn_pos = self.origin;
  var_e01f4498720e5d7a = undefined;

  if(self.unittype == "soldier" && !self.alreadydroppedweapon && (self.var_2438663a24cbed2c || randomfloat(1) < level.var_c19d8506d5d4f3f)) {
    var_e01f4498720e5d7a = function_984c034cc4b2a414(region);
    self.alreadydroppedweapon = 1;
  }

  var_5c7ded7c25b38c3 = spawnStruct();
  throttle::throttle_wait_in_queue(level.var_f8bec8adb2dddf59, var_5c7ded7c25b38c3);
  spawn_options = common_item::function_65c7b093a7001815(spawn_pos);
  var_c7c306b169cf129b = common_item::function_38cde6a6acb68ea6(itemspawnlist, var_769d0fa9ec0bd603, spawn_options);

  if(isDefined(var_e01f4498720e5d7a)) {
    common_item::function_61c2c0251e742ffd(var_e01f4498720e5d7a, undefined, spawn_options);
  }

  if(var_c7c306b169cf129b.size > 0) {
    attacker = params.eattacker;
    meansofdeath = params.smeansofdeath;
    var_387445689a5280eb = self getcentroid();
    level callback::callback(#"hash_21a45497e0cfe5a8", {
      #agent: self, #var_387445689a5280eb: var_387445689a5280eb, #meansofdeath: meansofdeath, #attacker: attacker, #items: var_c7c306b169cf129b
    });
  }

  if(isDefined(self.var_407c65c25802195b)) {
    if(self.var_407c65c25802195b == 3 && var_c7c306b169cf129b.size > 0) {
      foreach(item in var_c7c306b169cf129b) {
        if(issubstr(item.type, "obloot_item_select_weapon_") || issubstr(item.type, "obloot_item_select_scorestreak_") || item.type == "obloot_item_select_exotic_weapon") {
          item.var_df76d6977d8f4265 = 1;
          break;
        }
      }
    }

    self.var_407c65c25802195b = undefined;
  }

  if(level.var_c7b2dce499efc86d) {
    logstring("<dev string:x25>" + subclass + "<dev string:x3a>" + getxhashsourcename(itemspawnlist) + "<dev string:x43>" + var_769d0fa9ec0bd603);

    if(var_c7c306b169cf129b.size > 0) {
      foreach(item in var_c7c306b169cf129b) {
        logstring("<dev string:x4d>" + getxhashsourcename(item.type));
      }
    }

    if(isDefined(var_e01f4498720e5d7a)) {
      logstring("<dev string:x66>" + getxhashsourcename(var_e01f4498720e5d7a));
    }
  }

}

function function_984c034cc4b2a414(region) {
  var_619aa3791b99968c = undefined;

  if(arraycontains(strtok(self.lastweapon.basename, "_"), "la") || arraycontains(strtok(self.lastweapon.basename, "_"), "sn")) {
    var_619aa3791b99968c = self.lastweapon.basename;
  } else {
    var_619aa3791b99968c = self.primaryweapon.basename;
  }

  rarity = 0;

  if(!isDefined(region)) {
    region = region_difficulty_manager::function_f9fbb630598afdc7(self.origin);
  }

  var_65e391bb90056e17 = level.var_7302605f19cbc5f2[region.difficultyint];
  var_8eacb99bc588a529 = randomfloat(1);

  for(i = var_65e391bb90056e17.size - 1; i > 0; i--) {
    if(var_8eacb99bc588a529 < var_65e391bb90056e17[i]) {
      rarity = i;
      break;
    }

    var_8eacb99bc588a529 -= var_65e391bb90056e17[i];
  }

  item_name = item_weapon::function_3da93a43aae4473d(var_619aa3791b99968c, rarity);

  if(isDefined(item_name)) {
    return item_name;
  }

  if(level.var_c7b2dce499efc86d) {
    logstring("[OB_LOOT_DROPS] Failed to find an item for the weapon " + (var_619aa3791b99968c.basename ?? "undefined") + " with rarity " + rarity);
  }

  return % "hash_24d895f1ab8d269f";
}

function function_d890eb8054e522d(item_name, origin) {
  spawn_options = common_item::function_65c7b093a7001815(origin);
  item_weapon::function_b960bc85ea91de14(getscriptbundle(item_name), spawn_options);
}