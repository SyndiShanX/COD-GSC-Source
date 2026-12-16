/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4cbc77054fb47f6c.gsc
**********************************************/

#using script_27f04264fa1bb0cd;
#using script_4ce55cfc81c444ad;
#using script_764cab28b23ab290;
#using scripts\common\utility;

#namespace namespace_76c71286a169eb9e;

function function_b18e5953164335be(spot) {
  if(isDefined(spot)) {
    var_e846398495b093b5 = utility::spawn_model("sat_zm_ztron_props_tutorial_crab", spot.origin, spot.angles);
    var_e846398495b093b5.ztron = spawnStruct();
    var_e846398495b093b5.ztron.var_56487cc65efa0bb5 = 0;

    if(randomint(100) > 50) {
      sword = utility::spawn_model("sat_zm_ztron_props_crab_pirate_sword", spot.origin, spot.angles);
      sword enablelinkTo();
      sword thread namespace_52aba2f352ef9408::function_f7544bfa701db406(var_e846398495b093b5);
      sword linkTo(var_e846398495b093b5, "tag_origin", (23, -26, -12), (0, -12, 0));
    }
  }

  return var_e846398495b093b5;
}

function function_4c5b1b7fd5fb2b4e() {
  if(isdedicatedserver() && !namespace_52aba2f352ef9408::function_5ba0edd1761596a2()) {
    return;
  }

  var_37aacad232935b20 = utility::getStruct(self.name + "_tutorial", "targetname");
  self.var_9106b444de83c96d = function_b18e5953164335be(var_37aacad232935b20);

  if(isDefined(self.var_9106b444de83c96d)) {
    self.var_9106b444de83c96d thread function_61ced05b7339509f();
    self.var_9106b444de83c96d thread function_4de0204b510df457();
  }
}

function function_4de0204b510df457() {
  level utility::waittill_any("arena_completed", "advancedStart", "ztron_game_is_over");
  self notify(#"hash_ac3ed9da18a876d8");
  namespace_52aba2f352ef9408::function_2dcb2513692d8ffa(3);
}

function function_c849d14b0658bc99(player, var_fa9a51dd119c1a34) {
  if(!isDefined(self) || !isDefined(self.ztron)) {
    return false;
  }

  if(!isDefined(level.ztron.var_9b6f9b0f3846ad94)) {
    return false;
  }

  if(level.ztron.roundnumber < var_fa9a51dd119c1a34) {
    return false;
  }

  if(self.ztron.var_ff1dfe2480e7e88e) {
    return false;
  }

  if(gettime() < self.ztron.var_56487cc65efa0bb5) {
    return false;
  }

  if(level.ztron.var_9cb1ea9ce77759) {
    return false;
  }

  if(isDefined(player) && distancesquared(self.origin, player.origin) > 90000) {
    return false;
  }

  return true;
}

function function_61ced05b7339509f(var_5e80ec29e5c291dd) {
  level endon(#"ztron_game_is_over");
  self endon(#"hash_ac3ed9da18a876d8");

  if(level.var_87d0c668ebe44c24) {
    return;
  }

  if(!isDefined(self) || level.players.size > 1) {
    return;
  }

  thread function_846b66d0a75d6d1f();
  level.ztron.var_99648006e32822f7 = [];
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_e5886f6aff2a40d;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_a274393907491deb;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_d0e1947b7397e103;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_954bb801807a5c00;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_84c1fd231d22fbf7;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_2d14cbe36a7e549c;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_a1d29e504fd5d6f3;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_1db0328a3db8b5fb;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_d32b48f0d4628b15;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_d54bd06fc2685c06;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_82349cd090a76f15;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_795b55efe9b57f1f;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_2343eeab4bd5b320;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_55d24ef73f6e962;
  level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = &function_ae6bccb5f35f6607;
  level waittill(#"round_about_to_start");
  wait 5;

  while(true) {
    foreach(var_5ece835583e760c8 in level.ztron.var_99648006e32822f7) {
      result = self[[var_5ece835583e760c8]]();

      if(isDefined(result) && result.success) {
        result.var_5ece835583e760c8 = var_5ece835583e760c8;
        break;
      }
    }

    if(result.remove) {
      level.ztron.var_99648006e32822f7 = arrayremove(level.ztron.var_99648006e32822f7, result.var_5ece835583e760c8);
    }

    if(result.var_ec8e573e0eabfd0e) {
      level.ztron.var_99648006e32822f7[level.ztron.var_99648006e32822f7.size] = result.var_5ece835583e760c8;
    }

    waittime = 1;

    if(isDefined(result.waittime)) {
      waittime = result.waittime;
    }

    wait waittime;
  }
}

function function_f857df9b57df9116() {
  if(!isDefined(self.var_8e9a11c0bb68e514)) {
    self.var_95001959593d7e21 = anglestoright(self.angles);
    self.var_8e9a11c0bb68e514 = self.origin + 13 * self.var_95001959593d7e21;
  }

  playFX(utility::getfx("crab_bubbles"), self.var_8e9a11c0bb68e514, self.var_95001959593d7e21);
}

function function_59b355957644682a(var_5bd2fa07aad9409d) {
  function_f857df9b57df9116();
  function_7b0de27d6b91ff9c();
  namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash(var_5bd2fa07aad9409d), 0, 0);
  self.ztron.var_56487cc65efa0bb5 = gettime() + 15000;
}

function function_e5313195f2ef217d(var_fa9a51dd119c1a34) {
  player = level.players[0];

  if(!player.ztron.var_8a4455464a940cd9) {
    return false;
  }

  if(function_c849d14b0658bc99(player, var_fa9a51dd119c1a34)) {
    return true;
  }

  return false;
}

function function_5e5a95692cd52333(success = 0, remove = 0, waittime = undefined, var_ec8e573e0eabfd0e = 0) {
  result = spawnStruct();
  result.success = success;
  result.remove = remove;
  result.waittime = waittime;
  result.var_ec8e573e0eabfd0e = var_ec8e573e0eabfd0e;
  return result;
}

function function_e5886f6aff2a40d() {
  profilestart();

  if(function_e5313195f2ef217d(1)) {
    function_59b355957644682a("crab_greeting");
  }

  profilestop();
  return function_5e5a95692cd52333(1, 1, 8);
}

function function_84c1fd231d22fbf7() {
  profilestart();
  self endon(#"hash_ac3ed9da18a876d8");
  level endon(#"ztron_game_is_over");
  player = level.players[0];

  if(function_e5313195f2ef217d(1) && namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80().size > 0 && player.ztron.score.var_59f1f1595961cbe > 0) {
    function_59b355957644682a("crab_boost_hint");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_2d14cbe36a7e549c() {
  profilestart();
  self endon(#"hash_ac3ed9da18a876d8");
  level endon(#"ztron_game_is_over");
  player = level.players[0];

  if(function_e5313195f2ef217d(2) && namespace_52aba2f352ef9408::function_cdd411b0cc1f9d80().size > 8 && player.ztron.score.bombs > 0) {
    function_59b355957644682a("crab_bomb_hint");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_a1d29e504fd5d6f3() {
  profilestart();
  self endon(#"hash_ac3ed9da18a876d8");
  level endon(#"ztron_game_is_over");
  player = level.players[0];
  showhint = 0;

  for(index = 0; index < 3; index++) {
    slot = index + 1;

    if(isDefined(player.var_b02f6e7abbbc8a84[slot]) && player.var_b02f6e7abbbc8a84[slot] != "none") {
      showhint = 1;
      break;
    }
  }

  if(function_e5313195f2ef217d(2) && showhint) {
    function_59b355957644682a("crab_gum_hint");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_954bb801807a5c00() {
  profilestart();
  showhint = 0;
  player = level.players[0];

  if(player.ztron.var_c5c31e76e1c42198 != player.ztron.var_41622d4a61117eb5) {
    showhint = 1;
  }

  if(showhint && function_e5313195f2ef217d(1)) {
    function_59b355957644682a("crab_hint_context_weapon");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_795b55efe9b57f1f() {
  profilestart();
  showhint = 0;
  player = level.players[0];

  if(player.ztron.var_a4c2f70bbc713f98) {
    showhint = 1;
  }

  if(showhint && function_e5313195f2ef217d(3) && !level.ztron.var_74a3707334cfe144) {
    function_59b355957644682a("crab_hint_context_firstperson");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_82349cd090a76f15() {
  profilestart();

  if(function_e5313195f2ef217d(2) && !level.ztron.var_74a3707334cfe144) {
    function_59b355957644682a("crab_hint_context_changeview");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_1db0328a3db8b5fb() {
  profilestart();
  showhint = 0;
  player = level.players[0];

  if(player.ztron.chickens.size > 0) {
    showhint = 1;
  }

  if(showhint && function_e5313195f2ef217d(1)) {
    function_59b355957644682a("crab_hint_context_chicken");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_d32b48f0d4628b15() {
  profilestart();

  if(function_e5313195f2ef217d(1)) {
    foreach(item in level.ztron.itemdef.spawneditems) {
      bundlename = namespace_bf36a39c10a995db::function_2f7a695f25056625(item);
      itemtype = getscriptbundlefieldvalue(bundlename, #"hash_19d96f2896a51b3");

      if(itemtype == #"money") {
        function_59b355957644682a("crab_hint_context_treasure");
        profilestop();
        return function_5e5a95692cd52333(1, 1, 8);
      }
    }
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_2343eeab4bd5b320() {
  profilestart();

  if(function_e5313195f2ef217d(4)) {
    function_59b355957644682a("crab_hint_context_poppy");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_a274393907491deb() {
  profilestart();
  var_dfd675191ca19e5f = level.ztron.var_9b6f9b0f3846ad94.var_dfd675191ca19e5f;

  if(var_dfd675191ca19e5f.size > 0 && function_e5313195f2ef217d(1)) {
    function_59b355957644682a("crab_hint_exit");
    profilestop();
    return function_5e5a95692cd52333(1, 0, 8);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_d0e1947b7397e103() {
  profilestart();
  var_c8a59cea321563aa = level.ztron.var_9b6f9b0f3846ad94.var_aeb6275702bb090a;

  if(isDefined(var_c8a59cea321563aa) && function_e5313195f2ef217d(4)) {
    function_59b355957644682a("crab_hint_teleporter");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8, 1);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_6e9e682693a19713(var_fa9a51dd119c1a34) {
  profilestart();

  if(isDefined(level.ztron.slayer.var_41aef428e6e941da) && function_e5313195f2ef217d(4)) {
    function_59b355957644682a("crab_hint_slayer_arena");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 8, 1);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_55d24ef73f6e962() {
  profilestart();

  if(function_e5313195f2ef217d(3)) {
    function_59b355957644682a("crab_map_hint");
    profilestop();
    return function_5e5a95692cd52333(1, 1);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_d54bd06fc2685c06() {
  profilestart();
  player = level.players[0];

  if(function_e5313195f2ef217d(1) && player.ztron.score.var_8f179ea29aa3cb71 == 1) {
    function_59b355957644682a("crab_score_hint");
    profilestop();
    return function_5e5a95692cd52333(1, 1);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function function_ae6bccb5f35f6607() {
  profilestart();

  if(function_e5313195f2ef217d(1)) {
    function_59b355957644682a("crab_rumor");
    profilestop();
    return function_5e5a95692cd52333(1, 1, 5, 1);
  }

  profilestop();
  return function_5e5a95692cd52333();
}

function private function_846b66d0a75d6d1f() {
  self notify(#"hash_190e881d7fb9fe19");
  self endon(#"hash_190e881d7fb9fe19");
  self endon(#"ztron_game_is_over");
  level.ztron.var_98b3d7b76e30093b = self;
  level.ztron.var_8d18c04616c2ee18 = self getentitynumber();
  self waittill(#"death_or_disconnect");
  level.ztron.var_98b3d7b76e30093b = undefined;
  level.ztron.var_8d18c04616c2ee18 = undefined;
  function_7b0de27d6b91ff9c();
}

function private function_92280210494314d4() {
  return level.ztron.var_8d18c04616c2ee18;
}

function private function_7b0de27d6b91ff9c() {
  var_8d18c04616c2ee18 = function_92280210494314d4();
  setomnvar("ui_ztron_crab_ent_num", var_8d18c04616c2ee18 ?? -1);
}