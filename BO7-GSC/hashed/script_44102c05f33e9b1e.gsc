/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_44102c05f33e9b1e.gsc
**********************************************/

#using script_1ade2fa7cae9593d;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using script_239a365a92ee4476;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_2f981f68661d5e1a;
#using script_32d93a194074fa6a;
#using script_35ee5e2cef30eea2;
#using script_458ce44388c14a5f;
#using script_45e6947be98e16e3;
#using scripts\mp\br\gametypes\br_pickups.gsc;
#using script_47a7dd805c87b33f;
#using script_4bcf78b337139620;
#using script_5dfa1fb6b030bdcb;
#using script_61565a6c1fdee6ac;
#using script_b5c3028255f05a7;
#using script_c7a00602fb8e464;
#using scripts\common\utility;

#namespace namespace_44e68768d1d1a5d6;

function function_9113b00af78e55ee(tipref) {
  ftue_tip::function_c9cca7ed21647155(tipref);
  wait 20;
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_41a8ddbbb7993cdf() {
  function_9113b00af78e55ee(#"prematch");
}

function function_fa2a31ff3c992888(params) {
  return ftue_movement::function_b637614feabc055f();
}

function function_4decc5d41f685a84() {
  ftue_player::function_a0f4359c3f80d594();
  ftue_tip::function_84dafc5c5a3f97ff(#"open_parachute", 1);
  self notify(#"hash_326f272aeeb9057");
}

function function_4decc6d41f685cb7() {
  ftue_tip::function_84dafc5c5a3f97ff(#"jump_plane", 1);
  ftue_tip::function_c9cca7ed21647155(#"open_parachute");
  function_4decc5d41f685a84();
}

function function_4decc7d41f685eea() {
  ftue_tip::function_c9cca7ed21647155(#"jump_plane");
  ftue_player::function_ce94da81b25685d7(&function_4decc6d41f685cb7);
}

function function_239f1a2e516d9e97(params) {
  return ftue_player::function_53c3ebdfa4a34ea4();
}

function function_18712bf1a71f7ff3() {
  ftue_objectives::function_ecadaaabe4a83e9b(self.var_11133cb0607b498f.objectiveid);
}

function function_764a6f92fb3f1e50() {
  ftue_tip::function_c9cca7ed21647155(#"supply_cache");
  supplycache = self.var_11133cb0607b498f.var_2bf76723b5fff76;
  assert(isDefined(supplycache));
  self.var_11133cb0607b498f.objectiveid = ftue_objectives::function_518a2916085fd4f8(supplycache.origin + (0, 0, 18), &"ftue_br/open", "icon_ping_ftue_waypoint", 15, self);
  childthread ftue_utility::function_2623dccd6b2677cc(self, 60, &function_18712bf1a71f7ff3);
  self waittill(#"hash_9b7aa9f938e78248");
  ftue_utility::function_b342342ac1cbac2e(self);
  function_18712bf1a71f7ff3();
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  ftue_tip::function_c9cca7ed21647155(#"pickup_loot");
  childthread ftue_utility::function_2623dccd6b2677cc(self, 20);
  self waittill(#"self_pickedupitem");
  ftue_tip::function_84dafc5c5a3f97ff(#"pickup_loot", 1);
  self notify(#"hash_326f272aeeb9057");
}

function function_2f7e8aea3e552c46(data) {
  if(isDefined(data.player)) {
    data.player notify(#"hash_9b7aa9f938e78248");
  }
}

function function_b40e6af1bca2e1c1(params) {
  if(self.var_748dffc202f20964 && ftue_player::function_9f34f38b854e2185()) {
    lootcache = namespace_185c11f9de294b4c::function_e46704b4fc80a964(1500);
    self.var_11133cb0607b498f.var_2bf76723b5fff76 = lootcache;
    return isDefined(lootcache);
  }

  return false;
}

function function_15e8c2db227acfab() {
  ftue_tip::function_c9cca7ed21647155(#"open_inventory");
  childthread ftue_utility::function_2623dccd6b2677cc(self, 30);
  ftue_inventory::function_3fe39e89019f53d1(&function_de77cd3dee49657c);
}

function function_5a5268fd00fbd788() {
  level endon(#"game_ended");

  while(true) {
    level waittill(#"backpack_item", player, item);
    player namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(#"inventory");
  }
}

function function_de77cd3dee49657c() {
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_1c6c6e87122d0c9() {
  ftue_tip::function_c9cca7ed21647155(#"open_map");
  childthread ftue_utility::function_2623dccd6b2677cc(self, 30);
  childthread ftue_player::function_ae0296f83b974598(&function_1c6c3e87122ca30);
}

function function_1c6c3e87122ca30() {
  ftue_utility::function_b342342ac1cbac2e(self);
  childthread ftue_player::function_257c9575891b6d7d(&function_1c6c4e87122cc63);
}

function function_1c6c4e87122cc63() {
  wait 0.5;
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  function_9113b00af78e55ee(#"ping_map");
}

function function_bad2eaf0cf5510a0(params) {
  return level.br_circle.circleindex >= 1;
}

function function_ff5095cf43685906() {
  if(isDefined(self.var_11133cb0607b498f.objectiveid)) {
    ftue_objectives::function_ecadaaabe4a83e9b(self.var_11133cb0607b498f.objectiveid);
  }
}

function function_a2fadcb4852edcfd() {
  self.var_11133cb0607b498f.objectiveid = ftue_objectives::function_518a2916085fd4f8(self.var_11133cb0607b498f.var_7a972ebbd8010f53.origin, &"ftue_br/open", "icon_ping_ftue_waypoint", 40, self);
  childthread namespace_fe8733f9388310fe::function_24ecaedc04ead4df(&function_a2fad9b4852ed664);
  wait 3;

  if(!self.var_11133cb0607b498f.var_22b725df7219bcb7) {
    ftue_tip::function_c9cca7ed21647155(#"buy_station");
    childthread ftue_utility::function_2623dccd6b2677cc(self, 60, &function_ff5095cf43685906);
  }
}

function function_a2fad9b4852ed664() {
  ftue_utility::function_b342342ac1cbac2e(self);
  self.var_11133cb0607b498f.var_22b725df7219bcb7 = 1;
  function_ff5095cf43685906();
  childthread namespace_fe8733f9388310fe::function_41412941194cd7c9(&function_578cc4c7feba9c29);
}

function function_578cc4c7feba9c29() {
  wait 0.5;
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  function_9113b00af78e55ee(#"purchase_item");
}

function function_505083ed8776ba06(params) {
  if(!self.var_748dffc202f20964) {
    return false;
  }

  if(!ftue_cash::function_70958f50260d2af8(2000)) {
    return false;
  }

  if(!namespace_727c07157c884ff5::function_ab3300532cd9a40f(1500)) {
    return false;
  }

  return true;
}

function function_6007f889a2f1ca7c() {
  ftue_tip::function_c9cca7ed21647155(#"armor");
  childthread ftue_utility::function_2623dccd6b2677cc(self, 20);
  self waittill(#"hash_8f8206a1b5bfc45c");
  ftue_utility::function_b342342ac1cbac2e(self);
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_7469a2b459512969(params) {
  return namespace_727c07157c884ff5::function_76f44af8b032d0b0(params);
}

function function_8d07f4b7fb6aed11() {
  ftue_objectives::function_ecadaaabe4a83e9b(self.var_11133cb0607b498f.objectiveid);
}

function function_ecb4cfeeea0f2e66() {
  ftue_tip::function_c9cca7ed21647155(#"loadout_drop");
  loadoutdrop = self.var_11133cb0607b498f.var_32628d2694a19b8;
  assert(isDefined(loadoutdrop));
  self.var_11133cb0607b498f.objectiveid = ftue_objectives::function_518a2916085fd4f8(loadoutdrop.origin + (0, 0, 67), &"ftue_br/open", "icon_ping_ftue_waypoint", 10, self);
  self.var_11133cb0607b498f.var_9ea5acf43d8dd30 = #"loadout_drop";
  childthread ftue_loadout::function_c1609cabe21411c7(&function_9ec007675d31b979);
  wait 4;

  if(isDefined(self.var_11133cb0607b498f.var_9ea5acf43d8dd30)) {
    ftue_tip::function_e1b6c8c6f8f3dc45(1);
    ftue_tip::function_c9cca7ed21647155(#"loadout_equip");
    childthread ftue_utility::function_2623dccd6b2677cc(self, 60, &function_8d07f4b7fb6aed11);
  }
}

function function_9ec007675d31b979() {
  function_ecb4ceeeea0f2c33();
}

function function_ecb4ceeeea0f2c33() {
  childthread ftue_loadout::function_1d0412b603b07201(&function_2db75c7789f35cf3);
  self.var_11133cb0607b498f.var_9ea5acf43d8dd30 = undefined;
  ftue_utility::function_b342342ac1cbac2e(self);
}

function function_2db75c7789f35cf3(classid) {
  function_8d07f4b7fb6aed11();
  wait 0.5;
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  function_9113b00af78e55ee(#"loadout_info");
}

function function_4b7b04c28bcd5e0f(params) {
  if(!self.var_748dffc202f20964) {
    return false;
  }

  if(!namespace_727c07157c884ff5::function_40e1fe3b16a91e72(1500)) {
    return false;
  }

  return true;
}

function contractcleanup() {
  ftue_objectives::function_ecadaaabe4a83e9b(self.var_11133cb0607b498f.objectiveid);
}

function function_de7f57a58497cb73() {
  ftue_tip::function_c9cca7ed21647155(#"contract");
  tablet = self.var_11133cb0607b498f.var_97de1c9c7b4a8d85;
  self.var_11133cb0607b498f.objectiveid = ftue_objectives::function_518a2916085fd4f8(tablet.origin, &"ftue_br/pickup", "icon_ping_ftue_waypoint", 30, self);
  childthread ftue_utility::function_2623dccd6b2677cc(self, 60, &contractcleanup);
  tablet waittill(#"onTabletHidden");
  ftue_utility::function_b342342ac1cbac2e(self);
  success = 0;

  if(tablet.task.var_fe0156f1cf4e5f41 == self) {
    success = 1;
  } else {
    checkteam = self.team;

    foreach(team in tablet.task.teams) {
      if(team == checkteam) {
        success = 1;
        break;
      }
    }
  }

  contractcleanup();
  ftue_tip::function_e1b6c8c6f8f3dc45(success);
  self notify(#"hash_326f272aeeb9057");
}

function function_b390b4db4291a3e4(params) {
  if(!ftue_movement::function_b637614feabc055f() || !isDefined(level.contractmanager)) {
    return false;
  }

  tablet = br_contract_manager::function_12bf8ec6b4419503(1000000);
  self.var_11133cb0607b498f.var_97de1c9c7b4a8d85 = tablet;
  return isDefined(tablet);
}

function function_55d2c5926889dd5a() {
  function_9113b00af78e55ee(#"gas_close");
}

function function_ed5db8d44e66b0e1(params) {
  if(level.br_circle.circleindex < 0) {
    return false;
  }

  if(!ftue_movement::function_b637614feabc055f()) {
    return false;
  }

  var_36503055e0de9238 = ftue_player::function_d535c191247aa7b8();

  if(!isDefined(var_36503055e0de9238)) {
    return false;
  }

  if(var_36503055e0de9238 >= 2000) {
    return false;
  }

  return true;
}

function function_2cae950dde3c313b() {
  function_9113b00af78e55ee(#"gas_avoid");
}

function function_1cea7fac78a24de4(params) {
  if(level.br_circle.circleindex < 0) {
    return false;
  }

  if(!ftue_movement::function_b637614feabc055f()) {
    return false;
  }

  return ftue_player::function_3d0a8e295d333a2e() == 0;
}

function function_46355408a8f5b396() {
  function_9113b00af78e55ee(#"gas_mask");
}

function function_da96c8389f9e70b4() {
  self endon(#"hash_326f272aeeb9057");
  self endon(#"hash_a932d6b4760a4a5");
  ftue_tip::function_c9cca7ed21647155(#"buy_back");
  self.var_11133cb0607b498f.objectiveid = ftue_objectives::function_518a2916085fd4f8(self.var_11133cb0607b498f.var_7a972ebbd8010f53.origin, &"ftue_br/open", "icon_ping_ftue_waypoint", 40, self);
  childthread ftue_utility::function_2623dccd6b2677cc(self, 60, &function_b280a9abfc9d2aab);
  childthread namespace_fe8733f9388310fe::function_baf3585c71fae0de(&function_da96cb389f9e774d);
}

function function_da96cb389f9e774d() {
  function_b280a9abfc9d2aab();
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_b280a9abfc9d2aab() {
  ftue_objectives::function_ecadaaabe4a83e9b(self.var_11133cb0607b498f.objectiveid);
}

function function_d11df06dfc63beb1(params) {
  if(!self.var_748dffc202f20964) {
    return false;
  }

  deadally = namespace_727c07157c884ff5::function_217acc5fadb2a0aa();

  if(!isDefined(deadally)) {
    return false;
  }

  if(ftue_player::function_de7cca2ef9bc611c(self, deadally)) {
    return false;
  }

  if(!ftue_cash::function_70958f50260d2af8(3000)) {
    return false;
  }

  if(!namespace_727c07157c884ff5::function_ab3300532cd9a40f(1500)) {
    return false;
  }

  return true;
}

function function_34d363d56476b073() {
  function_9113b00af78e55ee(#"gulag_info");
}

function function_d6f4feada417e0fe(params) {
  return true;
}

function function_6a3a2553dd4806d6() {
  function_9113b00af78e55ee(#"cash_info");
}

function function_b0dfe7e288492637(alive) {
  ftue_utility::function_b342342ac1cbac2e(self);
  currenttime = gettime();
  delta = currenttime - self.var_11133cb0607b498f.var_ea7a9a5f149178ed;

  if(delta < 2000) {
    wait(2000 - delta) / 1000;
  }

  if(alive) {
    ftue_tip::function_953a5a3682bc5957();
    self notify(#"hash_a932d6b4760a4a5");
    return;
  }

  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_b0dfe8e28849286a() {
  ftue_tip::function_c9cca7ed21647155(#"enemy_downed");
  downedenemy = undefined;

  foreach(enemy in self.nearbyenemies) {
    if(enemy.inlaststand) {
      downedenemy = enemy;
      break;
    }
  }

  self.var_11133cb0607b498f.var_ea7a9a5f149178ed = gettime();
  childthread ftue_utility::function_2623dccd6b2677cc(self, 30);
  childthread ftue_player::function_364f4b1bdc00e78b(downedenemy, &function_b0dfe7e288492637);
}

function function_b6ed34fdf8814f4b(params) {
  return namespace_727c07157c884ff5::function_c04cf3b0a1df4691();
}

function function_426acdc7a58d5c37(alive) {
  ftue_utility::function_b342342ac1cbac2e(self);

  if(alive) {
    ftue_tip::function_e1b6c8c6f8f3dc45(1);
    self notify(#"hash_326f272aeeb9057");
    return;
  }

  ftue_tip::function_953a5a3682bc5957();
  self notify(#"hash_a932d6b4760a4a5");
}

function function_426acec7a58d5e6a() {
  ftue_tip::function_c9cca7ed21647155(#"revive_ally");
  reviveally = undefined;

  foreach(ally in self.nearbyallies) {
    if(ally.inlaststand) {
      reviveally = ally;
      break;
    }
  }

  childthread ftue_utility::function_2623dccd6b2677cc(self, 30);
  ftue_player::function_364f4b1bdc00e78b(reviveally, &function_426acdc7a58d5c37);
}

function function_a94d2d2d51fa7c9(params) {
  return namespace_727c07157c884ff5::function_616b36694e0a4d5();
}

function function_cc6dcd39e3bfeeb9() {
  didslide = 0;
  diddive = 0;

  while(true) {
    wait 0.5;

    if(self issprintsliding()) {
      didslide = 1;
    }

    if(self isdiving()) {
      diddive = 1;
    }

    if(didslide && diddive) {
      break;
    }
  }

  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_9fccfef2c76a3d50() {
  childthread function_9113b00af78e55ee(#"movement");
  childthread function_cc6dcd39e3bfeeb9();
}

function function_72895e0151a7e65f(params) {
  if(!self.var_748dffc202f20964) {
    return false;
  }

  if(!self issprinting()) {
    return false;
  }

  if(!ftue_movement::function_b637614feabc055f()) {
    return false;
  }

  return true;
}

function function_dfacd7df14e94d20() {
  while(true) {
    wait 1;

    if(!self isswimming()) {
      break;
    }
  }

  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_8ad2aa2207e163a8() {
  childthread function_9113b00af78e55ee(#"swimming");
  childthread function_dfacd7df14e94d20();
}

function function_512b2c1304a42d13(params) {
  if(!namespace_727c07157c884ff5::function_6471b7a984eb7e87()) {
    return false;
  }

  if(!self isswimming()) {
    return false;
  }

  return true;
}

function function_e93aeaf085511858() {
  function_9113b00af78e55ee(#"perk_pack");
}

function function_7225860b161daa0a() {
  function_9113b00af78e55ee(#"armor_vest");
}

function function_2c75a06270b84176() {
  ftue_tip::function_c9cca7ed21647155(#"false_flag");
  wait 5;
  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_3f7367749c067bb1() {
  function_9113b00af78e55ee(#"hvlz");
}

function function_e2aa62faf61d0172(params) {
  hotzones = function_e2a061fcb85d84b5();
  isonground = ftue_movement::function_b637614feabc055f();
  return isonground && hotzones.size;
}

function function_ab9c7c897605a051() {
  starttime = gettime();
  ftue_tip::function_c9cca7ed21647155(#"sprint");
  childthread ftue_utility::function_2623dccd6b2677cc(self, 20);

  while(true) {
    if(self issprinting()) {
      break;
    }

    waitframe();
  }

  currenttime = gettime();
  delta = currenttime - starttime;

  if(delta < 2000) {
    wait(2000 - delta) / 1000;
  }

  ftue_tip::function_e1b6c8c6f8f3dc45(1);
  self notify(#"hash_326f272aeeb9057");
}

function function_e74bbb2e536cec42(params) {
  if(!self.var_748dffc202f20964) {
    return false;
  }

  vel = self getvelocity();

  if(length2dsquared(vel) == 0) {
    return false;
  }

  return true;
}

function function_ac85f6b6f4b1c457() {
  function_9113b00af78e55ee(#"controls");
}

function function_ef247399120b8628(params) {
  return istrue(self.var_748dffc202f20964);
}

function function_6351cb9a97bc5363() {
  function_9113b00af78e55ee(#"train_controls");
}

function function_655dbd39bdca1172(params) {
  if(utility::callsharedfunc(#"br_movingtrain_control", #"hash_7db603b46356b014")) {
    foreach(train in level.wztrain_info.trains) {
      if(distancesquared(self.origin, train[0].origin) <= 1000000) {
        return true;
      }
    }
  }

  return false;
}

function function_4e24335ca30b4bf1() {
  function_9113b00af78e55ee(#"driving_gas");
}

function function_7068309d25365934(params) {
  return false;
}

function function_96e54646554bf124() {
  self notify(#"hash_af585851b7d481d0");
  namespace_44e8cefed76aa88e::function_3a9798f980a93566();
}

function function_8ec5da1736d6205d() {
  self endon(#"disconnect");
  self endon(#"hash_44f28431f45beba6");

  while(true) {
    self waittill(#"looted_item", lootid, quantity, bautouse);

    if(isDefined(lootid)) {
      scriptablename = loot::getscriptablefromlootid(lootid);

      if(!isDefined(scriptablename)) {
        continue;
      }

      if(br_pickups::isgasmask(scriptablename)) {
        namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(#"gasmask");
        continue;
      }

      if(br_pickups::function_d59a5b0983fff76b(scriptablename)) {
        namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(#"perkpack");
        continue;
      }

      if(br_public::function_d115f1547e28f0c6(scriptablename)) {
        namespace_44e8cefed76aa88e::function_5d5fef02540a4a39(#"armorvest");
      }
    }
  }
}

function playertriggercallback(player_action, params) {
  if(!isDefined(self.var_11133cb0607b498f)) {
    return;
  }
}