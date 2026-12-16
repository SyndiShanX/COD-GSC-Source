/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54a05cbb2455bc6f.gsc
**********************************************/

#using script_26449e17ccb5e71b;
#using script_27f04264fa1bb0cd;
#using script_2b3f8b011222f912;
#using script_318bf1750f5608d0;
#using script_31ee2a173f3499b7;
#using script_4ce55cfc81c444ad;
#using script_678806a161fee2b3;
#using script_6d87e612fb874e64;
#using script_764cab28b23ab290;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\objidpoolmanager;

#namespace namespace_8ab6993a2b4bab2;

function private autoexec __init__system__() {
  system::register(#"hash_ccbd2c2000dc3015", #"hash_9d3ff2c6636edcdc", undefined, &init);
}

function init() {
  level.var_2360311f94f5882d = spawnStruct();
  level.var_2360311f94f5882d.var_16e0539cc53af155 = utility::getStructArray("room_of_fate_player_spawnpoint", "targetname");
  level.var_2360311f94f5882d.var_bc1b3f41ff926460 = utility::getStructArray("room_of_fate_origin", "targetname");
  level.var_2360311f94f5882d.defs = [];
  level.var_2360311f94f5882d.rocks = [];
  namespace_c6844df2197438db::function_4ac735395b173fe("fate_rock_impact_OS", "evt_ztron_roomoffate_rock_impact");
  namespace_c6844df2197438db::function_4ac735395b173fe("fate_rock_activated_OS", "evt_ztron_roomoffate_touch_rock");
  namespace_c6844df2197438db::function_4ac735395b173fe("fate_fate_awarded_OS", "evt_ztron_roomoffate_power_given");

  function_cbf8ec997d112380();
}

function function_4b268a9ddf9d18b4(var_57bdbf087c8aa0fc, name, var_448981510ad4c5fe, var_42b93a5756b3a03d, var_33da339199c5b005, var_493e81007b96124c, sndalias, var_8333bad7b6193183 = 1) {
  assert(isDefined(var_33da339199c5b005), "<dev string:x24>");
  assert(isDefined(var_493e81007b96124c), "<dev string:x52>");
  Fate = spawnStruct();
  Fate.type = var_57bdbf087c8aa0fc;
  Fate.name = name;
  Fate.var_448981510ad4c5fe = var_448981510ad4c5fe;
  Fate.var_42b93a5756b3a03d = var_42b93a5756b3a03d;
  Fate.var_33da339199c5b005 = var_33da339199c5b005;
  Fate.var_493e81007b96124c = var_493e81007b96124c;
  Fate.var_8333bad7b6193183 = var_8333bad7b6193183;
  Fate.sndalias = sndalias;
  level.var_2360311f94f5882d.defs[var_57bdbf087c8aa0fc] = Fate;
  var_e932ba5418b9f26 = namespace_bf36a39c10a995db::function_71e133b37011bee6(var_33da339199c5b005);
  type = getscriptbundlefieldvalue(var_e932ba5418b9f26, #"hash_19d96f2896a51b3");
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(type, #"use", &function_7579619b39c53b6a);
  namespace_bf36a39c10a995db::function_5844a9c240f7dc8d(type, #"hash_7e229a719d57bfe1", &function_727d21daded00935);

  function_87f4c10c33065d6(Fate);
}

function private function_ecedada7175a772c(itemref) {
  foreach(var_19730c7b1b05a5fc in level.var_2360311f94f5882d.defs) {
    if(var_19730c7b1b05a5fc.spawnitem == itemref) {
      return var_19730c7b1b05a5fc.type;
    }
  }

  return 0;
}

function private function_7579619b39c53b6a(params) {
  ref = level.ztron.itemdef.itemdata[params.scriptable.var_8593f17418a81b6e].ref;
  var_57bdbf087c8aa0fc = function_cc146592f948e7da(ref);
  assert(var_57bdbf087c8aa0fc != 0, "<dev string:x82>");
  self.ztron.var_9576a9b0cd868e6e = 1;
  thread function_cfbe4f58c8652fc(var_57bdbf087c8aa0fc);
  namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("ztron_happy"));
}

function function_cfbe4f58c8652fc(var_57bdbf087c8aa0fc) {
  self notify(#"hash_86828e203f63d64e");
  self endon(#"hash_86828e203f63d64e");
  self endon(#"disconnect");
  namespace_c6844df2197438db::function_877f67a87f79e14d("fate_rock_activated_OS", self.origin);
  function_3eee572c160b94e8(var_57bdbf087c8aa0fc, 0);
  self.ztron.var_b11b66f5583f1049 = var_57bdbf087c8aa0fc;
  self.ztron.var_9576a9b0cd868e6e = undefined;
}

function private function_727d21daded00935(params) {
  if(isDefined(self.ztron.var_b11b66f5583f1049)) {
    return false;
  }

  if(self.ztron.var_9576a9b0cd868e6e) {
    return false;
  }

  return true;
}

function function_88bf17dbb3480c1b() {
  return level.ztron.var_95d8c7a469393957 ? 1 : 3;
}

function private function_cc146592f948e7da(var_f356f1009683a5f4) {
  foreach(var_19730c7b1b05a5fc in level.var_2360311f94f5882d.defs) {
    if(var_19730c7b1b05a5fc.var_33da339199c5b005 == var_f356f1009683a5f4) {
      return var_19730c7b1b05a5fc.type;
    }
  }

  return 0;
}

function function_ae31dc85d3cf758(time) {
  if(isDefined(self.ztron.var_930cb6796e836ff7)) {
    time *= self.ztron.var_930cb6796e836ff7;
    self.ztron.var_930cb6796e836ff7 = undefined;
  }

  if(!function_6fcf7828e56ddf78(2)) {
    return time;
  }

  if(function_c93d5c389d532c34(2, 4)) {
    return int(time * 2.25);
  }

  return int(time * 1.8);
}

function function_6ddf81aedfabc3d6(time) {
  if(!function_6fcf7828e56ddf78(5)) {
    return time;
  }

  return int(time * 1.6);
}

function function_a7aeaa00437cf945() {
  var_49447cf7bffb51dd = 0;

  foreach(var_19730c7b1b05a5fc in level.var_2360311f94f5882d.defs) {
    if(function_6fcf7828e56ddf78(var_19730c7b1b05a5fc.type)) {
      var_49447cf7bffb51dd += 1;
    }
  }

  return var_49447cf7bffb51dd;
}

function function_3eee572c160b94e8(type, delay = 0, banner = 1, timeout, var_c212e444d7586acd = 1, var_1708c64d31d3fe94 = 0, var_f75a378d34a18294 = 0) {
  if(delay > 0) {
    wait delay;
  }

  assert(isDefined(self.ztron.var_290c2b52df1be224));
  var_19730c7b1b05a5fc = level.var_2360311f94f5882d.defs[type];
  assert(var_19730c7b1b05a5fc, "<dev string:x97>" + (type ?? "<dev string:xc7>"));

  if(banner) {
    namespace_a9612201fa22447e::function_65167952d8c180ac(var_19730c7b1b05a5fc.name);

    if(isDefined(timeout)) {
      namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("player_fate_limited"));
    }
  }

  if(var_c212e444d7586acd) {
    if(utility::issharedfuncdefined(var_19730c7b1b05a5fc.name, #"hash_444bf0b29ca3427f")) {
      var_493e81007b96124c = utility::callsharedfunc(var_19730c7b1b05a5fc.name, #"hash_444bf0b29ca3427f", var_19730c7b1b05a5fc);
    } else {
      var_493e81007b96124c = utility::spawn_model(var_19730c7b1b05a5fc.var_493e81007b96124c, self.origin + (0, 0, 1500));
    }

    var_493e81007b96124c thread function_b25b58251fb02a5e(self, 0, 3.5);
    var_493e81007b96124c utility::waittill_any_timeout(3.5, "bombsAway");
    var_493e81007b96124c delete();
  }

  playfxontagforclients(utility::getfx("ztron_protal_radial_burst"), self, "tag_origin", self);
  namespace_c6844df2197438db::function_877f67a87f79e14d("fate_fate_awarded_OS", self.origin);
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(var_19730c7b1b05a5fc.sndalias);
  self notify("killRemoveFateInTimeout" + type);

  if(!isDefined(timeout) && !var_f75a378d34a18294) {
    callback::callback(#"hash_6c71d319dc089c27", {
      #player: self, #event: #"sat_doa_foreverfated"});
  }

  if(function_6fcf7828e56ddf78(type) && !isDefined(self.ztron.var_130ebab449bd0aec[type])) {
    return;
  }

  waitframe();

  if(!isDefined(self)) {
    return;
  }

  self.ztron.var_290c2b52df1be224 |= 1 << type;

  if(isDefined(var_19730c7b1b05a5fc.var_448981510ad4c5fe)) {
    self[[var_19730c7b1b05a5fc.var_448981510ad4c5fe]](var_1708c64d31d3fe94);
  }

  if(isDefined(timeout)) {
    thread function_2c3a33a2c066f7aa(type, timeout);
  }
}

function function_2c3a33a2c066f7aa(type, timeout) {
  self endon(#"disconnect");

  if(!isDefined(self.ztron.var_130ebab449bd0aec)) {
    self.ztron.var_130ebab449bd0aec = [];
  }

  self.ztron.var_130ebab449bd0aec[type] = timeout;
  var_517759010fc21177 = "killRemoveFateInTimeout" + type;

  while(self.ztron.var_130ebab449bd0aec[type] > 0) {
    msg = utility::waittill_any_timeout(60, var_517759010fc21177);

    if(msg == var_517759010fc21177) {
      break;
    }

    self.ztron.var_130ebab449bd0aec[type] -= 60;
  }

  self.ztron.var_130ebab449bd0aec[type] = undefined;
  thread function_ff095f8444baf059(type);

  if(msg != var_517759010fc21177) {
    namespace_2dd658552b1714b4::function_927bb94feca983e8(getxhash("player_fate_expired"));
  }
}

function function_82e3fd31de411edf(type) {
  if(!isDefined(self.ztron.var_130ebab449bd0aec)) {
    return false;
  }

  if(isDefined(self.ztron.var_130ebab449bd0aec[type])) {
    return true;
  }

  return false;
}

function function_3e597b414cec37ea() {
  var_4d01bfa75973b4de = [];

  if(function_6fcf7828e56ddf78(4) && !function_82e3fd31de411edf(4)) {
    if(!function_c93d5c389d532c34(4, 1)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_feet_upgrade_1";
    }

    if(!function_c93d5c389d532c34(4, 2)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_feet_upgrade_2";
    }
  }

  if(function_6fcf7828e56ddf78(1) && !function_82e3fd31de411edf(1)) {
    if(!function_c93d5c389d532c34(1, 1)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_fire_upgrade_1";
    }

    if(!function_c93d5c389d532c34(1, 2)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_fire_upgrade_2";
    }
  }

  if(function_6fcf7828e56ddf78(3) && !function_82e3fd31de411edf(3)) {
    if(!function_c93d5c389d532c34(3, 1)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_friend_upgrade_1";
    }

    if(function_c93d5c389d532c34(3, 1) && !function_c93d5c389d532c34(3, 2)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_friend_upgrade_2";
    }

    if(!function_c93d5c389d532c34(3, 3)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_friend_upgrade_3";
    }

    if(!function_c93d5c389d532c34(3, 4)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_friend_upgrade_4";
    }
  }

  if(function_6fcf7828e56ddf78(2) && !function_82e3fd31de411edf(2)) {
    if(!function_c93d5c389d532c34(2, 1) && level.ztron.var_95d8c7a469393957) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_fortune_upgrade_1";
    }

    if(!function_c93d5c389d532c34(2, 2)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_fortune_upgrade_2";
    }

    if(!function_c93d5c389d532c34(2, 3)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_fortune_upgrade_3";
    }

    if(!function_c93d5c389d532c34(2, 4)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_fortune_upgrade_4";
    }

    if(!function_c93d5c389d532c34(2, 5)) {
      var_4d01bfa75973b4de[var_4d01bfa75973b4de.size] = "ztron_store_fate_fortune_upgrade_5";
    }
  }

  return var_4d01bfa75973b4de;
}

function function_2106022388ab40d(event = 0) {
  var_c2e3cf4d5b6bde83 = [];

  if(event == 0) {
    return var_c2e3cf4d5b6bde83;
  }

  if(event == 2) {
    var_406d79bb77c58eb = ["ztron_store_fate_devine_shield", "ztron_store_fate_devine_chalice"];
  } else if(event == 1) {
    var_406d79bb77c58eb = function_3e597b414cec37ea();

    if(function_6fcf7828e56ddf78(3)) {
      var_406d79bb77c58eb = arrayremove(var_406d79bb77c58eb, "ztron_store_fate_friend_upgrade_1");

      if(!arraycontains(var_406d79bb77c58eb, "ztron_store_fate_fortune_upgrade_2")) {
        if(!function_c93d5c389d532c34(3, 2)) {
          var_406d79bb77c58eb[var_406d79bb77c58eb.size] = "ztron_store_fate_friend_upgrade_2";
        }
      }
    }

    if(function_6fcf7828e56ddf78(2)) {
      var_406d79bb77c58eb = arrayremove(var_406d79bb77c58eb, "ztron_store_fate_fortune_upgrade_2");
      var_406d79bb77c58eb = arrayremove(var_406d79bb77c58eb, "ztron_store_fate_fortune_upgrade_3");
    }
  }

  foreach(itemref in var_406d79bb77c58eb) {
    item = namespace_ddd5a5669abed3a6::function_714b4f935c8d2f0c(itemref);

    if(isDefined(item)) {
      var_c2e3cf4d5b6bde83[var_c2e3cf4d5b6bde83.size] = item;
    }
  }

  return var_c2e3cf4d5b6bde83;
}

function function_9181381444523b30(timeout, eventtype = 0) {
  var_ba5237719d033edf = function_2106022388ab40d(eventtype);

  if(var_ba5237719d033edf.size) {
    namespace_a9612201fa22447e::function_f3f27f759044ef63(var_ba5237719d033edf, timeout);
  }
}

function function_8702f386a2296415(timeout) {
  self notify(#"hash_54f9e7ffd7014ef2");
  self endon(#"hash_54f9e7ffd7014ef2");
  level utility::flag_set("arena_hold_teleporter");
  level.ztron.var_3678ff7453f3c5cf = "ztron_fate_upgrade_choices_finished";
  msg = level utility::waittill_any_timeout(timeout, "ztron_fate_upgrade_choices_finished");

  if(msg == "timeout") {
    level notify(level.ztron.var_3678ff7453f3c5cf);
  }

  level.ztron.var_3678ff7453f3c5cf = undefined;
  level utility::flag_clear("arena_hold_teleporter");
}

function private function_8915330bdef27255() {
  foreach(player in level.players) {
    if(player function_6fcf7828e56ddf78(5) || player function_6fcf7828e56ddf78(6)) {
      return true;
    }
  }

  return false;
}

function private function_499673ff6d3ab43f() {
  var_1da05fb4df3a47c = 0;

  foreach(player in level.players) {
    if(player.ztron.var_a7ff3b68a39475e6 != 0) {
      for(type = 1; type <= 5; type++) {
        if((player.ztron.var_a7ff3b68a39475e6 & 1 << type) != 0) {
          var_1da05fb4df3a47c++;
        }
      }

      break;
    }
  }

  return var_1da05fb4df3a47c;
}

function private function_3dc0e1a32c672d7a(min, max, params) {
  var_1b11263a3449786a = 0;

  if(params.var_f7cf03ba4027bf0e) {
    if(level.ztron.roundnumber > max) {
      return var_1b11263a3449786a;
    }

    if(level.ztron.roundnumber >= min) {
      if(params.type == 2 && function_8915330bdef27255()) {
        return var_1b11263a3449786a;
      }

      if(params.type == 1) {
        var_d9ebfd868c1d9ed7 = function_499673ff6d3ab43f();

        if(var_d9ebfd868c1d9ed7 >= params.var_3d3250931d3c65e) {
          return var_1b11263a3449786a;
        }
      }

      min = level.ztron.roundnumber;
    }
  }

  var_a2d5ef4dbe3e90fb = 1;
  var_91b0186e88a1188a = 80;
  var_1b6ce20075b9aa20 = 4;
  var_da517768b626f34a = [];

  for(i = min; i <= max; i++) {
    if(params.var_5a0dfbec1c00a3a0) {
      if(i % var_91b0186e88a1188a != 1 && i % var_1b6ce20075b9aa20 == var_a2d5ef4dbe3e90fb) {
        continue;
      }
    }

    var_da517768b626f34a = arraycombineunique(var_da517768b626f34a, [i]);
  }

  if(var_da517768b626f34a.size > 0) {
    return utility::array_random(var_da517768b626f34a);
  }

  return 0;
}

function function_18f662f900ff4485() {
  self notify(#"hash_a6f21fd8095888d5");
  self endon(#"hash_a6f21fd8095888d5");

  if(!getdvarint(@ "hash_9c736d34fd856b43", 1)) {
    return;
  }

  level endon(#"game_over");
  utility::flag_wait("ztron_restore_finished");
  params = spawnStruct();
  params.var_5a0dfbec1c00a3a0 = 1;
  params.var_f7cf03ba4027bf0e = level.ztron.var_cccdb0a426251ee0;

  if(params.var_f7cf03ba4027bf0e) {
    level waittill(#"round_about_to_start");
  }

  params.type = 2;
  var_539b69b075422e76 = function_3dc0e1a32c672d7a(40, 50, params);
  params.type = 1;
  params.var_3d3250931d3c65e = 1;
  var_e1b3b8eef7a2d474 = function_3dc0e1a32c672d7a(55, 70, params);
  params.var_3d3250931d3c65e = 2;
  var_dd65c51ba95a52e2 = function_3dc0e1a32c672d7a(81, 90, params);
  var_d721b73a87aecf91 = 0;

  if(getdvarint(@ "hash_8f7bc8d890573580", 0) == 1) {
    var_539b69b075422e76 = 1;
    var_e1b3b8eef7a2d474 = 2;
    var_dd65c51ba95a52e2 = 3;
  }

  namespace_9b1aa3bb57fcf203::debugmsg("presentFateChoicEventWatcher on Round: " + var_539b69b075422e76 + ", Round: " + var_e1b3b8eef7a2d474 + ", Round: " + var_dd65c51ba95a52e2);

  while(true) {
    level waittill(#"round_begin");

    if(level.ztron.roundnumber == var_e1b3b8eef7a2d474) {
      var_d721b73a87aecf91 = 1;
    } else if(level.ztron.roundnumber == var_dd65c51ba95a52e2) {
      var_d721b73a87aecf91 = 1;
    } else if(level.ztron.roundnumber == var_539b69b075422e76) {
      var_d721b73a87aecf91 = 2;
    }

    if(level.ztron.var_ad78e65ee5b822cd) {
      continue;
    }

    if(var_d721b73a87aecf91) {
      namespace_a9612201fa22447e::function_37aad40e39a9fdfe("slayer_boss_coming_zursa", "zursa");
      namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f(level.ztron.dialogues["DOA_Slayer_Boss_Zursa"]);
      wait 5;
      spots = level.ztron.var_9b6f9b0f3846ad94.var_e509f4c9504d1f09;
      spot = spots[randomint(spots.size)];
      spots = arrayremove(spots, spot);
      var_55c5e0aac479c166 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("zursa");
      Zursa = namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_55c5e0aac479c166, 1, spot.origin, 0, undefined, undefined, undefined, undefined, undefined, undefined, 1, 1);

      if(isDefined(Zursa)) {
        Zursa ztron_ai_zombie::function_c2855d9e890d2005(25000 + level.players.size * 6000);
        Zursa.var_63c94fe1b2260b34 = 1;
      }

      if(level.players.size > 2) {
        wait 3;
        spot = spots[randomint(spots.size)];
        Zursa = namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_55c5e0aac479c166, 1, spot.origin, 0, undefined, undefined, undefined, undefined, undefined, undefined, 1, 1);

        if(isDefined(Zursa)) {
          Zursa ztron_ai_zombie::function_c2855d9e890d2005(25000 + (level.players.size + 2) * 6000);
          Zursa.var_63c94fe1b2260b34 = 1;
        }
      }

      level waittill(#"round_over");
      timeout = 60;
      level thread function_8702f386a2296415(timeout);

      foreach(player in level.players) {
        player thread function_9181381444523b30(timeout, var_d721b73a87aecf91);
      }

      var_d721b73a87aecf91 = 0;
    }
  }
}

function function_42606f145c609140(itemref) {
  switch (itemref) {
    case #"hash_d8436ae2b569ef05":
      thread function_3eee572c160b94e8(5);
      return true;
    case #"hash_cb4853e4be395a71":
      thread function_3eee572c160b94e8(6);
      return true;
  }

  return false;
}

function function_3a560377b08e2c42(itemref) {
  switch (itemref) {
    case #"hash_1dc3aab5b9855a57":
      function_618da6e0e827b49c(4, 1);
      return true;
    case #"hash_1dc3abb5b9855bea":
      function_618da6e0e827b49c(4, 2);
      return true;
    case #"hash_535788bd9a24441f":
      function_618da6e0e827b49c(1, 1);
      return true;
    case #"hash_535789bd9a2445b2":
      function_618da6e0e827b49c(1, 2);
      return true;
    case #"hash_c6447a4b4b9a1b53":
      function_618da6e0e827b49c(3, 1);
      return true;
    case #"hash_c6447b4b4b9a1ce6":
      function_618da6e0e827b49c(3, 2);
      return true;
    case #"hash_c6447c4b4b9a1e79":
      function_618da6e0e827b49c(3, 3);
      return true;
    case #"hash_c6447d4b4b9a200c":
      function_618da6e0e827b49c(3, 4);
      return true;
    case #"hash_3b17410b9d77382":
      function_618da6e0e827b49c(2, 1);
      return true;
    case #"hash_3b17310b9d771ef":
      function_618da6e0e827b49c(2, 2);
      return true;
    case #"hash_3b17210b9d7705c":
      function_618da6e0e827b49c(2, 3);
      return true;
    case #"hash_3b17110b9d76ec9":
      function_618da6e0e827b49c(2, 4);
      return true;
    case #"hash_3b17010b9d76d36":
      function_618da6e0e827b49c(2, 5);
      return true;
  }

  return false;
}

function function_6fcf7828e56ddf78(type) {
  if(!isPlayer(self) || !isDefined(self.ztron.var_290c2b52df1be224)) {
    return false;
  }

  if(type == 0) {
    return false;
  }

  return (self.ztron.var_290c2b52df1be224 & 1 << type) != 0;
}

function function_a0f4e201932db40e() {
  foreach(var_19730c7b1b05a5fc in level.var_2360311f94f5882d.defs) {
    function_ff095f8444baf059(var_19730c7b1b05a5fc.type);
  }

  self.ztron.var_290c2b52df1be224 = 0;
  self.ztron.var_a7ff3b68a39475e6 = 0;
}

function function_ff095f8444baf059(type) {
  var_19730c7b1b05a5fc = level.var_2360311f94f5882d.defs[type];
  assert(var_19730c7b1b05a5fc, "<dev string:xd1>");

  if(!function_6fcf7828e56ddf78(type)) {
    return;
  }

  self notify("killRemoveFateInTimeout" + type);
  self.ztron.var_290c2b52df1be224 &= ~(1 << type);

  if(isDefined(var_19730c7b1b05a5fc.var_42b93a5756b3a03d)) {
    self[[var_19730c7b1b05a5fc.var_42b93a5756b3a03d]]();
  }

  playfxontagforclients(utility::getfx("ztron_fate_removal"), self, "tag_origin", self);
}

function function_6b69ec848417cf3b(mask, clear = 1, var_c212e444d7586acd = 1, var_1708c64d31d3fe94 = 0) {
  if(clear) {
    function_a0f4e201932db40e();
  }

  foreach(var_19730c7b1b05a5fc in level.var_2360311f94f5882d.defs) {
    type = var_19730c7b1b05a5fc.type;

    if((mask & 1 << type) != 0) {
      thread function_3eee572c160b94e8(type, 0, 0, undefined, var_c212e444d7586acd, var_1708c64d31d3fe94);
    }
  }
}

function roomOfFate() {
  self notify(#"hash_f246a0e98912b8b8");
  self endon(#"hash_f246a0e98912b8b8");
  level endon(#"hash_11154ceb670f032");
  level thread function_2e0f020e838fe559();
  namespace_a9612201fa22447e::function_58681cbec0799512();

  foreach(player in level.players) {
    player val::set("ztron_room_of_fate", "allow_movement", 0);
  }

  wait 1;
  namespace_c6844df2197438db::function_ac1e49175da7897d("gameEvent", "roomOfFate");
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("fate_start");
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4sbchrofi");
  namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4rofch", 2);
  wait 5.5;
  var_bb078c96df45952 = "fate_tribute_full";

  if(!level.ztron.var_d1004540ba0cd3ff) {
    var_bb078c96df45952 = "fate_tribute_fail";
  }

  namespace_a9612201fa22447e::function_37aad40e39a9fdfe(var_bb078c96df45952);
  level thread function_85fdcabf23104c3d(level.ztron.var_d1004540ba0cd3ff);
  wait 1.5;

  foreach(player in level.players) {
    player val::reset_all("ztron_room_of_fate");
  }
}

function function_2e0f020e838fe559() {
  self notify(#"hash_aeb06ea90e583daf");
  self endon(#"hash_aeb06ea90e583daf");
  var_8d1f606531959b2d = 0;
  timeout = gettime() + 60000;
  var_65b7044029c59d61 = gettime() + 40000;
  var_1cdc0adb355a38bf = 0;

  while(!var_8d1f606531959b2d) {
    nowtime = gettime();

    if(gettime() > timeout) {
      break;
    }

    if(!var_1cdc0adb355a38bf && nowtime > var_65b7044029c59d61) {
      namespace_a9612201fa22447e::function_37aad40e39a9fdfe("fate_hurry");
      namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4hry");
      var_1cdc0adb355a38bf = 1;
    }

    wait 1;
    var_8d1f606531959b2d = 1;

    foreach(player in level.players) {
      if(!isDefined(player.ztron.var_b11b66f5583f1049)) {
        var_8d1f606531959b2d = 0;
        break;
      }
    }
  }

  function_7884b9559cbe6227();
}

function function_7884b9559cbe6227() {
  function_bf0b887e847b6ea7();
  namespace_a9612201fa22447e::function_37aad40e39a9fdfe("fate_decided");

  foreach(player in level.players) {
    player namespace_52aba2f352ef9408::function_40ad6a6cc144aa3f("dx_zm_ztr4_anno_anz4_d4rofdn");
    player val::reset_all("ztron_room_of_fate");
  }

  wait 4;
  level notify(#"hash_11154ceb670f032");
}

function function_85fdcabf23104c3d(var_59f962715b46d69b) {
  self notify(#"hash_90f7724543b9b221");
  self endon(#"hash_90f7724543b9b221");
  level endon(#"hash_11154ceb670f032");
  var_8a8c2d8683ad2f85 = function_f457cde738de3145();
  spawnpoints = arrayrandomize(level.var_2360311f94f5882d.var_bc1b3f41ff926460);
  var_8a8c2d8683ad2f85 = arrayrandomize(var_8a8c2d8683ad2f85);

  for(i = 0; i < var_8a8c2d8683ad2f85.size && i < spawnpoints.size; i++) {
    rock = function_6aed78eb7ea46ed2(var_8a8c2d8683ad2f85[i], spawnpoints[i].origin, undefined, var_59f962715b46d69b);
    level.var_2360311f94f5882d.rocks[level.var_2360311f94f5882d.rocks.size] = rock;
  }
}

function function_f457cde738de3145() {
  var_8a8c2d8683ad2f85 = [];

  foreach(var_2360311f94f5882d in level.var_2360311f94f5882d.defs) {
    if(!var_2360311f94f5882d.var_8333bad7b6193183) {
      continue;
    }

    var_8a8c2d8683ad2f85[var_8a8c2d8683ad2f85.size] = var_2360311f94f5882d.type;
  }

  return var_8a8c2d8683ad2f85;
}

function function_6aed78eb7ea46ed2(type, origin, offset = 0, var_59f962715b46d69b) {
  var_19730c7b1b05a5fc = level.var_2360311f94f5882d.defs[type];
  assert(isDefined(var_19730c7b1b05a5fc.var_33da339199c5b005), "<dev string:xe8>");
  var_ba4127a17011b0ae = namespace_bf36a39c10a995db::function_71e133b37011bee6(var_19730c7b1b05a5fc.var_33da339199c5b005);
  params = spawnStruct();
  params.overridelifetime = 9999;
  params.var_5325ac948384b241 = 0;

  if(!var_59f962715b46d69b) {
    params.overridestate = "model_unpaid";
  }

  rock = level namespace_bf36a39c10a995db::spawnitem(var_ba4127a17011b0ae, origin, offset, undefined, params);
  var_f4e37d290b097139 = var_59f962715b46d69b ? "start_falldown" : "start_falldown_unpaid";
  rock setscriptablepartstate(rock.type, var_f4e37d290b097139);
  rock thread function_46a14a6b4a245ac7(origin);
  return rock;
}

function function_46a14a6b4a245ac7(origin) {
  level endon(#"ztron_game_is_over");
  self endon(#"death");
  wait 1.2;

  if(isDefined(self)) {
    objectiveindex = objidpoolmanager::requestobjectiveid();

    if(objectiveindex != -1) {
      var_37871f69fcddf182 = (0, 0, 80);
      objidpoolmanager::objective_add_objective(objectiveindex, "current", origin + var_37871f69fcddf182, "ui_icon_ztron_question_mark");
      objidpoolmanager::update_objective_setbackground(objectiveindex, 1);
      objidpoolmanager::update_objective_setneutrallabel(objectiveindex, &"ztron_hud/fate_rock");
      objidpoolmanager::objective_playermask_showtoall(objectiveindex);
      objidpoolmanager::objective_showdistance(objectiveindex, 0);
      self.objectiveindex = objectiveindex;
      thread function_7e08ba77cf0c6448();
    }
  }
}

function function_7e08ba77cf0c6448() {
  level endon(#"ztron_game_is_over");
  self waittill(#"death");

  if(isDefined(self.objectiveindex)) {
    objidpoolmanager::returnobjectiveid(self.objectiveindex);
    self.objectiveindex = undefined;
  }
}

function function_bf0b887e847b6ea7() {
  foreach(rock in level.var_2360311f94f5882d.rocks) {
    if(isDefined(rock)) {
      namespace_bf36a39c10a995db::function_80170eb99c373718(rock);
    }
  }

  level.var_2360311f94f5882d.rocks = [];
}

function private function_b25b58251fb02a5e(player, height = 1200, time = 2) {
  self endon(#"death");
  self.origin += (0, 0, height);
  var_99a5b6cb282f661e = gettime() + time * 1000;

  while(isDefined(self) && isDefined(player)) {
    nowtime = gettime();

    if(nowtime >= var_99a5b6cb282f661e) {
      break;
    }

    if(self.origin[2] < player.origin[2]) {
      self.origin = player.origin;
      break;
    }

    self.origin = (player.origin[0], player.origin[1], self.origin[2] - 32);
    waitframe();
  }

  self notify(#"bombsaway");
}

function function_d244c31ca9622810() {
  return self.ztron.var_a7ff3b68a39475e6 != 0;
}

function function_c93d5c389d532c34(type, upgradetype) {
  if(!isPlayer(self) || !isDefined(self.ztron.var_a7ff3b68a39475e6)) {
    return false;
  }

  if(function_6fcf7828e56ddf78(type) == 0) {
    return false;
  }

  if(function_82e3fd31de411edf(type)) {
    return false;
  }

  return (self.ztron.var_a7ff3b68a39475e6 & 1 << upgradetype) != 0;
}

function function_618da6e0e827b49c(var_57bdbf087c8aa0fc, upgradetype) {
  assert(function_6fcf7828e56ddf78(var_57bdbf087c8aa0fc), "<dev string:x113>");
  assert(upgradetype > 0 && upgradetype <= 5);

  if(!isDefined(self.ztron.var_a7ff3b68a39475e6)) {
    self.ztron.var_a7ff3b68a39475e6 = 0;
  }

  self.ztron.var_a7ff3b68a39475e6 |= 1 << upgradetype;
}

function function_87f4c10c33065d6(var_bc5dbe36921ff0c5) {
  devgui::function_9082edeb5db93280("<dev string:x13e>");
  devgui::function_cd4e263c1f3018ae(getxhashsourcename(var_bc5dbe36921ff0c5.name), "<dev string:x14c>" + var_bc5dbe36921ff0c5.type, &function_e573ed3c22ff8a5e);
  devgui::function_77df7fe7dd273e10();
}

function function_e573ed3c22ff8a5e(params) {
  type = isDefined(params[0]) ? int(params[0]) : undefined;

  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_3eee572c160b94e8(type);
      player.ztron.var_63a2c00323be75ea = player function_2106022388ab40d();
    }
  }
}

function function_cbf8ec997d112380() {
  devgui::function_9082edeb5db93280("<dev string:x13e>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x15e>", "<dev string:x174>", &function_4187960516cf6f2f);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x190>", "<dev string:x1a8>", &function_d354afd9c54be255);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1c5>", "<dev string:x1dc>", &function_a884b021f3da3de);

  for(index = 1; index <= 5; index++) {
    devgui::function_cd4e263c1f3018ae("<dev string:x1fb>" + index, "<dev string:x20b>" + index, &function_30aa5670a21ab9e0);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_30aa5670a21ab9e0(params) {
  upgradetype = int(params[0]);

  foreach(player in level.players) {
    player.ztron.var_a7ff3b68a39475e6 |= 1 << upgradetype;
  }
}

function function_a884b021f3da3de() {
  foreach(player in level.players) {
    player.ztron.var_a7ff3b68a39475e6 = 0;
  }
}

function function_d354afd9c54be255() {
  foreach(player in level.players) {
    player.ztron.var_a7ff3b68a39475e6 = 255;
  }
}

function function_4187960516cf6f2f() {
  foreach(player in level.players) {
    if(isDefined(player)) {
      player function_a0f4e201932db40e();
    }
  }
}

# /