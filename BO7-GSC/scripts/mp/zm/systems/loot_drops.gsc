/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\loot_drops.gsc
************************************************/

#using script_16ea1b94f0f381b3;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\common\callbacks;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\weapon;
#using scripts\mp\loot\common_item;
#using scripts\mp\loot\common_item_weapon;

#namespace namespace_540fdcba6b27a70d;

function function_a9480dd3a6339d6a() {
  if(!common_item::items_isenabled()) {
    return;
  }

  if(level.gametypebundle.var_e8959b0d5b7cafad) {
    return;
  }

  level callback::add(#"on_ai_killed", &on_ai_killed);

  level callback::add(#"game_ended", &function_9a0cd5b2f8d3e004);
  namespace_9d8e359c3b1041e5::function_95538e4344ab0bfb(#"hash_634526d7cfc0c517", &function_78f8115ada83c397);

  level.var_b6c3ca068782a9cb = &function_984c034cc4b2a414;
  level.var_3836af4596707c8c = &function_d890eb8054e522d;
  level.var_597f31ee570896c0 = &function_5964c3492575c741;
  level.var_9e6b9c9a1515f9d1 = getdvarint(@ "hash_4d9223ca9923751d", 512);
  level.var_3327cc6ea7faa2ba = getdvarint(@ "hash_1e0497d9069b47db", 0) == 1;
}

function on_ai_killed(params) {
  if(self.var_a13bed1ac47e1b2c || self.var_66f3cbed3259b86f || level.var_3327cc6ea7faa2ba) {
    return;
  }

  var_9a7a06cefa6b7c15 = weapon::iskillstreakweapon(params.sweapon);

  if(var_9a7a06cefa6b7c15) {
    return;
  }

  if(params.einflictor.var_ebfff1f89798fefb || params.eattacker.var_ebfff1f89798fefb) {
    return;
  }

  if(params.einflictor vehicle::is_vehicle() && vehicle::has_data(params.einflictor.bundlename)) {
    data = vehicle::get_data(params.einflictor.bundlename);

    if(data.interact.var_ccde6b39658cd648 && utility::percent_chance(data.interact.var_ccde6b39658cd648)) {
      return;
    }
  }

  if(!isDefined(level.var_f8bec8adb2dddf59)) {
    level.var_f8bec8adb2dddf59 = throttle::throttle_initialize("loot_drop_killed", 1, level.framedurationseconds);
  }

  var_5c7ded7c25b38c3 = spawnStruct();

  if(isDefined(self.var_50c96a5c56dab386)) {
    var_7ea2d78ace7be7ba = [[self.var_50c96a5c56dab386]]();
  } else if(self.type == "zombie") {
    var_7ea2d78ace7be7ba = function_ff77f98c0dc3892a();
  } else if(self.type == "human") {
    itembundle = function_1fa69e8c7540c2af();

    if(!itembundle) {
      return;
    }

    var_7ea2d78ace7be7ba = function_c1b86bc825200338();

    if(!self.alreadydroppedweapon) {
      throttle::throttle_wait_in_queue(level.var_f8bec8adb2dddf59, var_5c7ded7c25b38c3);

      if(isDefined(level.var_3836af4596707c8c) && isDefined(itembundle.baseweapon)) {
        self[[level.var_3836af4596707c8c]](itembundle, var_7ea2d78ace7be7ba);
      } else {
        function_d890eb8054e522d(itembundle, var_7ea2d78ace7be7ba);
      }
    }
  }

  if(getDvar(@ "hash_a6a124879b28d19d", "<dev string:x24>") != "<dev string:x24>") {
    level.var_e8fac090b872dded = getDvar(@ "hash_a6a124879b28d19d");
  }

  if(level.var_e8fac090b872dded) {
    var_7ea2d78ace7be7ba.droplist = level.var_e8fac090b872dded;
  }

  var_8ba0342071539562 = self.var_57700436ec65d38c;
  throttle::throttle_wait_in_queue(level.var_f8bec8adb2dddf59, var_5c7ded7c25b38c3);

  if(isDefined(var_7ea2d78ace7be7ba.droplist) && isDefined(var_7ea2d78ace7be7ba.dropquantity) && isDefined(var_7ea2d78ace7be7ba.droppos)) {
    spawnoptions = common_item::function_65c7b093a7001815(var_7ea2d78ace7be7ba.droppos);

    if(isDefined(level.var_597f31ee570896c0)) {
      self[[level.var_597f31ee570896c0]](spawnoptions, var_8ba0342071539562, self.origin);
    }

    var_f0110ccab3f4a8a6 = common_item::function_38cde6a6acb68ea6(var_7ea2d78ace7be7ba.droplist, var_7ea2d78ace7be7ba.dropquantity, spawnoptions);

    if(var_f0110ccab3f4a8a6.size > 0) {
      function_804dbb3463f72d1b(var_f0110ccab3f4a8a6);
    }

    if(isDefined(level.var_5681a2a9991ea212)) {
      self[[level.var_5681a2a9991ea212]](var_f0110ccab3f4a8a6);
    }
  } else if(!isDefined(var_7ea2d78ace7be7ba.droplist)) {
    assertmsg("<dev string:x25>");
  } else if(!isDefined(var_7ea2d78ace7be7ba.droppos)) {
    assertmsg("<dev string:x4a>");
  }

  if(self.type == "zombie") {
    var_436166def74e7611 = params.sweapon;

    if(var_436166def74e7611 issilenced()) {
      if(utility::percent_chance(3)) {
        droppoint = getclosestpointonnavmesh(self.origin);
        droppeditem = common_item::function_47324f290423b2d1(%"itemspawnentry:zm_t10_item_salvage_green", self.origin, droppoint);

        function_804dbb3463f72d1b(droppeditem);
      }
    }

    if(isDefined(level.var_a3ae2cc77a6db23)) {
      foreach(func in level.var_a3ae2cc77a6db23) {
        var_ac3ca41b628b86b1 = [[func]](params);

        if(var_ac3ca41b628b86b1) {
          if(isDefined(var_7ea2d78ace7be7ba.droplist) && isDefined(var_7ea2d78ace7be7ba.dropquantity) && isDefined(var_7ea2d78ace7be7ba.droppos)) {
            spawnoptions = common_item::function_65c7b093a7001815(var_7ea2d78ace7be7ba.droppos);
            var_f0110ccab3f4a8a6 = common_item::function_38cde6a6acb68ea6(var_7ea2d78ace7be7ba.droplist, 1, spawnoptions);
          }
        }
      }
    }
  }
}

function function_ff77f98c0dc3892a() {
  if(self.aicategory == "normal") {
    if(isDefined(level.var_7b337816c6b398df)) {
      var_6e30eb840c024a84 = [[level.var_7b337816c6b398df]]();
    }

    if(isstartstr(self.subclass, "zombie_base_armored")) {
      if(self.subclass == "zombie_base_armored_heavy") {
        if(isDefined(level.var_c078bdf00f887d4b)) {
          var_6e30eb840c024a84 = [[level.var_c078bdf00f887d4b]]();
        }
      } else if(isDefined(level.var_276a6abf9e419a7a)) {
        var_6e30eb840c024a84 = [[level.var_276a6abf9e419a7a]]();
      }
    }
  } else if(self.aicategory == "special" && isDefined(level.var_d294be5cdc3a6077)) {
    var_6e30eb840c024a84 = [[level.var_d294be5cdc3a6077]]();
  } else if((self.aicategory == "elite" || self.aicategory == "hvt") && isDefined(level.var_768953ff5aba4257)) {
    var_6e30eb840c024a84 = [[level.var_768953ff5aba4257]]();
  }

  var_245f1c4b1d5b3e81 = 1;
  zombie_droppos = self.origin;
  var_16bbbc8e16421337 = {
    #droppos: zombie_droppos ?? self.origin, #dropquantity: var_245f1c4b1d5b3e81 ?? 1, #droplist: var_6e30eb840c024a84 ?? "zm_t10_items_default_droplist"};
  return var_16bbbc8e16421337;
}

function function_c1b86bc825200338() {
  if(self.aicategory == "normal") {
    if(isDefined(level.var_30327e38d7e50c7f)) {
      var_6b2fb74dda056e7c = [[level.var_30327e38d7e50c7f]]();
    }
  } else if(self.aicategory == "special" && isDefined(level.var_e330273c49dd0357)) {
    var_6b2fb74dda056e7c = [[level.var_e330273c49dd0357]]();
  } else if((self.aicategory == "elite" || self.aicategory == "hvt") && isDefined(level.var_8302e83d8033cfb7)) {
    var_6b2fb74dda056e7c = [[level.var_8302e83d8033cfb7]]();
  }

  var_c318507bb4df069 = undefined;
  var_e275d2f71f5769be = self.origin;
  var_32273be465dc12ff = {
    #droppos: var_e275d2f71f5769be ?? self.origin, #dropquantity: var_c318507bb4df069 ?? undefined, #droplist: var_6b2fb74dda056e7c ?? "zm_t10_items_default_droplist"};
  return var_32273be465dc12ff;
}

function function_1fa69e8c7540c2af() {
  if(isDefined(level.var_b6c3ca068782a9cb)) {
    weapon = [[level.var_b6c3ca068782a9cb]]();
  } else {
    weapon = function_984c034cc4b2a414();
  }

  weaponname = weapon.basename;
  n_round = zm_round_logic::function_c00961f92fc28240();

  if(n_round > 0 && n_round < 5) {
    rarity = 0;
  } else if(n_round >= 5 && n_round < 10) {
    rarity = 1;
  } else if(n_round >= 10 && n_round < 15) {
    rarity = 2;
  } else if(n_round >= 15 && n_round < 20) {
    rarity = 3;
  } else {
    rarity = 4;
  }

  if(isDefined(weaponname)) {
    itembundlename = item_weapon::function_3da93a43aae4473d(weaponname, rarity);
  }

  if(itembundlename) {
    itembundle = getscriptbundle(itembundlename);
  }

  return itembundle;
}

function function_984c034cc4b2a414() {
  if(isDefined(self.lastweapon) && (arraycontains(strtok(self.lastweapon.basename, "_"), "la") || arraycontains(strtok(self.lastweapon.basename, "_"), "sn"))) {
    return self.lastweapon;
  }

  if(isDefined(self.primaryweapon) && self.primaryweapon.basename != "none") {
    return self.primaryweapon;
  }

  itembundle = getscriptbundle(%"itemspawnentry:zm_t10_item_weapon_pi_p13_usugar9");

  if(!(isDefined(itembundle) && isDefined(itembundle.baseweapon))) {
    assertmsg("<dev string:x73>" + (%"itemspawnentry:zm_t10_item_weapon_pi_p13_usugar9" ?? "<dev string:xd7>") + "<dev string:xe1>");
    return;
  }

  return weapon::buildweapon(itembundle.baseweapon);
}

function function_d890eb8054e522d(itembundle, var_7ea2d78ace7be7ba) {
  if(isvector(var_7ea2d78ace7be7ba)) {
    var_7ea2d78ace7be7ba = {
      #droppos: var_7ea2d78ace7be7ba
    };
  }

  if(isweapon(itembundle)) {
    itembundlename = item_weapon::function_3da93a43aae4473d(itembundle.basename);
    itembundle = common_item::function_90c3e0c1fd55d6b6(itembundlename);
  }

  spawnoptions = common_item::function_65c7b093a7001815(var_7ea2d78ace7be7ba.droppos);
  item = common_item::function_61c2c0251e742ffd(itembundle, var_7ea2d78ace7be7ba.dropquantity, spawnoptions);
  self.droppedweapon = item;
}

function function_5964c3492575c741(spawnoptions, var_fd43b2ce283ab3f0, var_34acf07510a4e674) {
  spawnoptions.var_c580c0e8b49f1fcc = 1;
  playersinradius = isDefined(var_34acf07510a4e674) ? getplayersinradius(var_34acf07510a4e674, level.var_9e6b9c9a1515f9d1) : [];
  spawnoptions.var_4a4b419f66681601 = arraycombineunique(var_fd43b2ce283ab3f0 ?? [], playersinradius);
  return spawnoptions;
}

function function_935f8b619d093b69(var_3c23c40c437d68a4) {
  if(!isDefined(level.var_a3ae2cc77a6db23)) {
    level.var_a3ae2cc77a6db23 = [];
  }

  level.var_a3ae2cc77a6db23 = arraycombineunique(level.var_a3ae2cc77a6db23, [var_3c23c40c437d68a4]);
}

function function_9a0cd5b2f8d3e004(sparams) {
  function_78f8115ada83c397();
}

function private function_804dbb3463f72d1b(items) {
  if(!isarray(items)) {
    items = [items];
  }

  round_number = zm_utility::get_round_number();

  if(!isDefined(level.var_1961b2d302f249a9[round_number])) {
    level.var_1961b2d302f249a9[round_number] = [];
  }

  foreach(item in items) {
    if(!isDefined(level.var_1961b2d302f249a9[round_number][item.type])) {
      level.var_1961b2d302f249a9[round_number][item.type] = 0;
    }

    level.var_1961b2d302f249a9[round_number][item.type] += 1;
  }
}

function function_78f8115ada83c397(params) {
  var_6de595831085e7bf = level.var_1961b2d302f249a9;

  if(!isDefined(var_6de595831085e7bf)) {
    return 0;
  }

  var_131a63e634da8a90 = [];
  var_64d5e2beef109bfa = 0;

  foreach(round_number, var_edd0d24efd4f6527 in var_6de595831085e7bf) {
    foreach(item, drops in var_edd0d24efd4f6527) {
      if(!isDefined(var_131a63e634da8a90[item])) {
        var_131a63e634da8a90[item] = var_64d5e2beef109bfa;
        var_64d5e2beef109bfa++;
      }
    }
  }

  var_664dda53b3e8f906 = [];
  var_ae67b853e899c2bc = [];

  foreach(round_number, var_edd0d24efd4f6527 in var_6de595831085e7bf) {
    var_a37a6d32f64b3a26 = [];

    for(var_cec5fe1b3c71d769 = 0; var_cec5fe1b3c71d769 < var_64d5e2beef109bfa; var_cec5fe1b3c71d769++) {
      var_a37a6d32f64b3a26[var_cec5fe1b3c71d769] = 0;
    }

    foreach(item, drops in var_edd0d24efd4f6527) {
      var_a37a6d32f64b3a26[var_131a63e634da8a90[item]] = drops;
    }

    var_afec73b6a54579e8 = string(round_number) + "<dev string:x106>";
    var_3489c5b7073b0352 = string(round_number) + "<dev string:x108>";

    foreach(count in var_a37a6d32f64b3a26) {
      var_afec73b6a54579e8 += string(count) + "<dev string:x106>";
      var_3489c5b7073b0352 += string(count) + "<dev string:x10d>";
    }

    var_664dda53b3e8f906[var_664dda53b3e8f906.size] = var_afec73b6a54579e8;
    var_ae67b853e899c2bc[var_ae67b853e899c2bc.size] = var_3489c5b7073b0352;
  }

  var_234761f7f3a3cf59 = "<dev string:x110>";
  var_9f36dff792492e3f = "<dev string:x11e>";

  for(var_f02def2b081f7a38 = 0; var_f02def2b081f7a38 < var_131a63e634da8a90.size; var_f02def2b081f7a38++) {
    category = function_f02c63b99c9614c9(var_131a63e634da8a90, var_f02def2b081f7a38);
    var_234761f7f3a3cf59 += category + "<dev string:x106>";
    var_9f36dff792492e3f += category + "<dev string:x12e>";
  }

  filenum = openfile("<dev string:x130>", "<dev string:x145>");
  fprintln(filenum, var_234761f7f3a3cf59);

  foreach(var_74a8225e476cf38f in var_664dda53b3e8f906) {
    fprintln(filenum, var_74a8225e476cf38f);
  }

  closefile(filenum);
  logstring("<dev string:x14b>");
  logstring(var_9f36dff792492e3f);

  foreach(var_74a8225e476cf38f in var_ae67b853e899c2bc) {
    logstring(var_74a8225e476cf38f);
  }

  logstring("<dev string:x160>");
  iprintlnbold("<dev string:x196>");
}

# /