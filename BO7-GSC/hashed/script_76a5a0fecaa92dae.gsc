/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_76a5a0fecaa92dae.gsc
**********************************************/

#using script_2ed4478111b4ea41;
#using scripts\mp\killstreaks\killstreakdeploy.gsc;
#using scripts\anim\utility;
#using scripts\common\ae_utility;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\mp\challenges;
#using scripts\mp\hud_message;
#using scripts\mp\laststand;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\loot;
#using scripts\mp\utility\player;

#namespace bgb;

function private autoexec __init__system__() {
  system::register(#"bgb", undefined, &__init__, &__main__);
}

function private __init__() {
  if(getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return;
  }

  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"player_spawned", &on_player_spawned);
  callback::add("on_round_end", &on_round_end);
  callback::add("zm_exfil_success", &function_a55f38733486b25e);
  callback::add("on_exfil_complete_timeout", &function_a55f38733486b25e);
  callback::add(#"hash_66c054d5a487b8bf", &function_cd90e15d5b0ebe77);
  level._effect["bgb_bubble_blow"] = loadfxasset("vfx_t10_gameplay_zm_bgb_bubble_blow_zmb");
  level.bgb = [];
  level.var_60ef36d37839ce06 = [];
  function_8bdcfbc2728e00d4();
  laststand::function_b734119dc28cca1a("last_stand_bgb", 0, 0);
  utility::registersharedfunc(#"bgb", #"hash_115aa98d3b2427aa", &function_818710eb09fefc5b);
  utility::registersharedfunc(#"bgb", #"hash_906f42b697e67e35", &function_72e29aa5298bfe16);
  utility::registersharedfunc(#"bgb", #"hash_e47d9b7a1bc28040", &function_3f4197e347068219);
  utility::registersharedfunc(#"bgb", #"is_enabled", &is_enabled);
}

function private __main__() {
  if(getdvarint(@ "hash_294f374ff45e6632") || getmatchrulesdata("zmData", "disableBGB")) {
    return;
  }

  function_9ace8dcf9a05142c();
}

function private function_8bdcfbc2728e00d4() {
  level.gobblegums = [];
  gobblegumlist = level.gametypebundle.gobblegumlist ?? level.gamemodebundle.gobblegumlist ?? level.projectbundle.gobblegumlist;

  if(isDefined(gobblegumlist)) {
    var_f7205f1247721cd9 = getscriptbundle(gobblegumlist);

    foreach(var_253c404357e1dc1b in var_f7205f1247721cd9.gobblegums) {
      if(isDefined(var_253c404357e1dc1b.gobblegum)) {
        bundle = getscriptbundle(var_253c404357e1dc1b.gobblegum);
        var_14df6600b6ec8c05 = bundle;
        var_14df6600b6ec8c05.index = function_43b5ed5a14a56573(#"hash_120bc81327da6f59", var_253c404357e1dc1b.gobblegum);
        level.gobblegums[bundle.ref] = var_14df6600b6ec8c05;
      }
    }
  }

  level.var_d530db481b62eed2 = level.gobblegums[#"empty"].index ?? 0;
}

function private on_player_connect(params) {
  function_c9f648e2e5e129c2();
  thread function_711d178811abe36c();
  thread function_a9baee584ca65cf3();
  thread function_54437483c30aecc9();
  thread function_6d4f6cd2be3a684c();

  thread setup_devgui();
}

function private on_player_spawned(params) {
  self.var_a0b1f41aaeb1ce10 = undefined;
  var_fcccc3d2a616b1c7 = 0;

  if(utility::issharedfuncdefined(#"zombie", #"hash_e1eecff22a023276")) {
    var_fcccc3d2a616b1c7 = utility::callsharedfunc(#"zombie", #"hash_e1eecff22a023276");
  }

  if(var_fcccc3d2a616b1c7) {
    callback::add(#"hash_79b197636e7199f", &function_2c6edf42c0de1e95);
    return;
  }

  thread function_11ccc1392899956b();
}

function private function_711d178811abe36c() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  utility::flag_wait("begin_round_logic");

  while(true) {
    self waittill(#"luinotifyserver", channel, value);
    println("<dev string:x24>" + value);

    switch (channel) {
      case #"hash_e5e9edbf93074d95":
        value = int(clamp(value, 1, 3));

        if(function_e63e41fec073642d(value)) {
          if(self.var_f1dccd054c74a27e[value] || !function_f88abb570e486ee7(self.var_b02f6e7abbbc8a84[value], value) || is_enabled(self.var_b02f6e7abbbc8a84[value])) {
            self playlocalsound(#"hash_d8d9c4eb514390a7");
            continue;
          }

          thread function_60937e6f9fe071c5(value);
        }

        break;
      case #"hash_cfd489dbc870e8c6":
        value = int(clamp(value, 1, 3));
        var_f654f27feebfbaa5 = getdvarint(@ "hash_8f346cd186641d5", 1);

        if(function_e63e41fec073642d(value) && var_f654f27feebfbaa5) {
          if(self.var_f1dccd054c74a27e[value] || !function_59449da4704f08db(self.var_b02f6e7abbbc8a84[value], value) || is_enabled(self.var_b02f6e7abbbc8a84[value])) {
            self playlocalsound(#"hash_d8d9c4eb514390a7");
            continue;
          }

          println("<dev string:x3e>" + value);

          if(utility::issharedfuncdefined(#"bgb", #"hash_349f74e0fc3395e7")) {
            self.var_5784e9f8a9abbabf[value] = 1;
            utility::callsharedfunc(#"bgb", #"hash_349f74e0fc3395e7", value);
            self.var_5784e9f8a9abbabf[value] = 0;
          }
        }

        break;
    }
  }
}

function private function_a9baee584ca65cf3() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  level utility::flag_wait("begin_round_logic");

  while(true) {
    self waittill(#"luinotifyserver", channel, value);

    if(channel == "gobblegum_converted") {
      println("<dev string:x3e>" + value);
    }
  }
}

function private function_54437483c30aecc9() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", channel, value);

    if(channel == "gobblegum_selected_pack_in_game") {
      var_ad51538d36de61f4 = value;
      params = {
        #var_ad51538d36de61f4: var_ad51538d36de61f4
      };
      callback::callback("gobblegum_selected_pack_changed", params);

      if(level.onlinegame) {
        function_315a16e087454c6f(var_ad51538d36de61f4);
      }
    }
  }
}

function function_33235233d252ed79(var_20b3c15331b195df = 0) {
  if(var_20b3c15331b195df) {
    if(self getclientomnvar("ui_gobblegum_expand_list")) {
      return;
    }
  }

  var_66221021ec64ec12 = undefined;

  for(x = 3; x >= 1; x--) {
    if(!isDefined(self.var_b02f6e7abbbc8a84[x])) {
      var_66221021ec64ec12 = x;
      continue;
    }

    var_66cc4d3d21a0ce0d = self.var_b02f6e7abbbc8a84[x];

    if(isDefined(var_66221021ec64ec12) && !is_enabled(var_66cc4d3d21a0ce0d)) {
      function_76185e3ffb3e8133(x);
      function_c068e36660508e7c(var_66cc4d3d21a0ce0d);
      var_66221021ec64ec12 = undefined;
    }
  }
}

function private function_818710eb09fefc5b() {
  if(isDefined(level.var_8e3d9df005542454)) {
    return self[[level.var_8e3d9df005542454]]();
  }

  var_de48a70a55b51b66 = [#"", #"", #"", #"", #""];

  if(self hasplayerdata()) {
    index = self getplayerdata(level.loadoutsgroup, "equippedPackIndex");

    if(index >= 5) {
      println("<dev string:x64>" + index + "<dev string:xa7>");
      return var_de48a70a55b51b66;
    }

    var_37dc0376726efd20 = function_72e29aa5298bfe16(index);
    return var_37dc0376726efd20;
  }

  return var_de48a70a55b51b66;
}

function private function_72e29aa5298bfe16(index) {
  if(isDefined(level.var_62bb99225010cdf3)) {
    return self[[level.var_62bb99225010cdf3]](index);
  }

  var_37dc0376726efd20 = [];
  var_37dc0376726efd20[0] = self getplayerdata(level.loadoutsgroup, "packs", index, "gumRefs", 0);
  var_37dc0376726efd20[1] = self getplayerdata(level.loadoutsgroup, "packs", index, "gumRefs", 1);
  var_37dc0376726efd20[2] = self getplayerdata(level.loadoutsgroup, "packs", index, "gumRefs", 2);
  var_37dc0376726efd20[3] = self getplayerdata(level.loadoutsgroup, "packs", index, "gumRefs", 3);
  var_37dc0376726efd20[4] = self getplayerdata(level.loadoutsgroup, "packs", index, "gumRefs", 4);
  return var_37dc0376726efd20;
}

function private function_40685d3eedc7c99a() {
  self endon(#"disconnect");

  if(self.pers[#"hash_2d068f36cafc5193"]) {
    return;
  } else {
    self.pers[#"hash_2d068f36cafc5193"] = 1;
  }

  var_6f9b00680ed002d8 = level.var_6f9b00680ed002d8;
  n_count = 0;
  var_f23ff753f2a97d28 = getdvarint(@ "hash_92e178598a3de1c", 128);

  for(var_c5e59046df518a67 = 0; var_c5e59046df518a67 < var_f23ff753f2a97d28; var_c5e59046df518a67++) {
    self setplayerdata(var_6f9b00680ed002d8, "milestoneAcquiredGums", var_c5e59046df518a67, "milestoneDifferentGumsAmount", 0);

    for(var_a498c3cf3afbf992 = 0; var_a498c3cf3afbf992 < 6; var_a498c3cf3afbf992++) {
      self setplayerdata(var_6f9b00680ed002d8, "milestoneAcquiredGums", var_c5e59046df518a67, "milestoneAcquiredGumsData", var_a498c3cf3afbf992, "lootID", 0);
      self setplayerdata(var_6f9b00680ed002d8, "milestoneAcquiredGums", var_c5e59046df518a67, "milestoneAcquiredGumsData", var_a498c3cf3afbf992, "amount", 0);
    }

    if(n_count >= 3) {
      n_count = 0;
      waitframe();
    }

    n_count++;
  }

  self setplayerdata(var_6f9b00680ed002d8, "gobblegumMilestoneReached", 0);
}

function private function_c9f648e2e5e129c2() {
  self endon(#"disconnect");

  if(isDefined(self.var_cde87e02d2e3970f)) {
    return;
  }

  self.bgb = "none";
  self.var_71280c614e54bce2 = 0;
  self.var_94750b503029583c = 1;
  self.var_cde87e02d2e3970f = [];
  self.var_f1dccd054c74a27e = [];
  self.var_5784e9f8a9abbabf = [];

  for(x = 1; x <= 3; x++) {
    self.var_f1dccd054c74a27e[x] = 0;
    self.var_5784e9f8a9abbabf[x] = 0;
  }

  var_37dc0376726efd20 = function_818710eb09fefc5b();
  var_84fc1f816ce3d604 = [];
  keys = getarraykeys(level.bgb);

  foreach(bgb in var_37dc0376726efd20) {
    foreach(var_66cc4d3d21a0ce0d in keys) {
      if(getxhash(var_66cc4d3d21a0ce0d) === bgb && !level.bgb[var_66cc4d3d21a0ce0d].banned) {
        var_84fc1f816ce3d604[var_84fc1f816ce3d604.size] = var_66cc4d3d21a0ce0d;
      }
    }
  }

  var_b997400033c51296 = [];
  keys = getarraykeys(level.bgb);

  if(!level.onlinegame) {
    var_b997400033c51296 = utility::array_random_slice(keys, 5);
  } else {
    var_37dc0376726efd20 = utility::array_randomize(var_37dc0376726efd20);
    keys = getarraykeys(level.bgb);

    foreach(bgb in var_37dc0376726efd20) {
      foreach(var_66cc4d3d21a0ce0d in keys) {
        if(getxhash(var_66cc4d3d21a0ce0d) === bgb && !level.bgb[var_66cc4d3d21a0ce0d].banned) {
          var_b997400033c51296[var_b997400033c51296.size] = var_66cc4d3d21a0ce0d;
        }
      }
    }
  }

  var_ea92f88903bc485 = 0;

  if(utility::issharedfuncdefined(#"zombie", #"hash_8b52dcc4e869e5e5")) {
    var_ea92f88903bc485 = utility::callsharedfunc(#"zombie", #"hash_8b52dcc4e869e5e5");
  }

  if(utility::issharedfuncdefined(#"zombie", #"hash_c2f3b4bd5b181dd0")) {
    var_ea92f88903bc485 |= utility::callsharedfunc(#"zombie", #"hash_c2f3b4bd5b181dd0");
  }

  if(isDefined(level.var_dc9372ef3dd40240)) {
    var_b997400033c51296 = level.var_dc9372ef3dd40240;
    var_84fc1f816ce3d604 = level.var_dc9372ef3dd40240;
  }

  if(getdvarint(@ "hash_a7dd6191064a0709", 1) && !var_ea92f88903bc485 && level.onlinegame) {
    self.var_cde87e02d2e3970f = var_84fc1f816ce3d604;
  } else {
    self.var_cde87e02d2e3970f = var_b997400033c51296;
  }

  self.var_3435b1427f82ce41 = [];
  self.var_b02f6e7abbbc8a84 = [];
  self.var_8d1d0d504c72cca3 = [];
  self.var_48081f882523254d = [];

  foreach(bgb in keys) {
    if(bgb == "weapon_null") {
      continue;
    }

    if(!level.bgb[bgb].consumable) {
      continue;
    }

    self.var_48081f882523254d[bgb] = spawnStruct();
    self.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08 = function_98f70e1140f279a2(bgb);

    if(!level.onlinegame) {
      self.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08 = randomintrange(0, 5);
    }

    if(isDefined(level.var_cf8d14596f3d42d6)) {
      self.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08 = level.var_cf8d14596f3d42d6;
    }

    self.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b = 0;
  }

  thread function_40685d3eedc7c99a();
  self.var_71280c614e54bce2 = 0;
  function_716ca22c40cfb70f();

  for(i = 1; i <= 3; i++) {
    function_76185e3ffb3e8133(i);
  }

  thread function_e1263310b13f9536();
  thread function_5eaa69d9f11fab2e();
  thread function_3c3187481b92e6ab();

  if(getdvarint(@ "hash_a7dd6191064a0709", 1) && !var_ea92f88903bc485) {
    for(x = 0; x < 3; x++) {
      if(self.var_48081f882523254d[self.var_cde87e02d2e3970f[x]].var_842e3f6ee3ebdb08) {
        function_c068e36660508e7c(self.var_cde87e02d2e3970f[x]);
      }
    }
  }
}

function private function_9e1a713b9554d08a(var_efdddc3673779613) {
  for(i = 1; i <= 3; i++) {
    function_76185e3ffb3e8133(i);
  }

  var_e9e5d9306e67f873 = 3;

  for(x = 0; x < 3; x++) {
    var_66cc4d3d21a0ce0d = var_efdddc3673779613[x];

    if(!function_e2d5ed5687ea5bc2(var_66cc4d3d21a0ce0d)) {
      continue;
    }

    self.var_b02f6e7abbbc8a84[var_e9e5d9306e67f873] = var_66cc4d3d21a0ce0d;
    var_c2afe1a671205584 = getxhash(var_66cc4d3d21a0ce0d);
    index = level.gobblegums[var_c2afe1a671205584].index;

    if(!isDefined(index)) {
      self.var_b02f6e7abbbc8a84[var_e9e5d9306e67f873] = undefined;
      continue;
    }

    self setclientomnvar(function_468266c28a9047cc(var_e9e5d9306e67f873), index);
    self setclientomnvar("ui_focused_gobblegum_slot_index", var_e9e5d9306e67f873);
    var_e9e5d9306e67f873 -= 1;

    if(var_e9e5d9306e67f873 == 0) {
      return;
    }
  }
}

function private function_315a16e087454c6f(var_ad51538d36de61f4) {
  var_d3d4373c3cad87ae = function_72e29aa5298bfe16(var_ad51538d36de61f4);
  var_7772181955d357a5 = [];
  keys = getarraykeys(level.bgb);

  foreach(bgb in var_d3d4373c3cad87ae) {
    foreach(var_66cc4d3d21a0ce0d in keys) {
      if(getxhash(var_66cc4d3d21a0ce0d) === bgb && !level.bgb[var_66cc4d3d21a0ce0d].banned) {
        var_7772181955d357a5[var_7772181955d357a5.size] = var_66cc4d3d21a0ce0d;
      }
    }
  }

  self.var_cde87e02d2e3970f = utility::array_randomize(var_7772181955d357a5);
  self.var_3435b1427f82ce41 = [];

  if(self.var_94750b503029583c && !arraycontains(self.var_f1dccd054c74a27e ?? [], 1) && !arraycontains(self.var_5784e9f8a9abbabf ?? [], 1)) {
    function_9e1a713b9554d08a(var_7772181955d357a5);
  }
}

function function_2c6edf42c0de1e95(params) {
  thread function_11ccc1392899956b();
  callback::remove(#"hash_79b197636e7199f", &function_2c6edf42c0de1e95);
}

function private function_11ccc1392899956b() {
  level endon(#"game_ended");
  self endon(#"disconnect", #"hash_3dad25c07d2f05d4");

  if(!self.var_94750b503029583c) {
    return;
  }

  telemetry = self.pers["telemetry"];
  var_ab8b6e740ffdd457 = 0;
  var_d12557dbb4a7bff2 = isDefined(telemetry.var_efd960f3c3cf6f19);

  if(var_d12557dbb4a7bff2) {
    saveddata = telemetry.var_efd960f3c3cf6f19;
    var_ab8b6e740ffdd457 = saveddata.var_d5e7b4081071bd31 ?? 0;
  }

  var_da01e208f5f1946a = 180 - var_ab8b6e740ffdd457;

  if(var_da01e208f5f1946a < 0) {
    self.var_94750b503029583c = 0;
    return;
  }

  wait var_da01e208f5f1946a;
  self.var_94750b503029583c = 0;
}

function private function_5eaa69d9f11fab2e() {
  self endon(#"disconnect");

  if(!level utility::flag_exist("consumables_reported")) {
    level utility::flag_init("consumables_reported");
  }

  utility::ent_flag_init("finished_reporting_consumables");
  self waittill(#"report_bgb_consumption");

  foreach(bgb in self.var_cde87e02d2e3970f) {
    if(!isDefined(self.var_48081f882523254d[bgb]) || !self.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b) {
      continue;
    }

    level utility::flag_set("consumables_reported");
  }

  utility::ent_flag_set("finished_reporting_consumables");
}

function private function_9ace8dcf9a05142c() {
  var_47ced4d655aeb462 = getscriptbundle("gobblegumlist:" + "cer_gobblegums");
  test = getscriptbundle("gobblegum:" + "kill_joy");
  keys = getarraykeys(level.bgb);

  for(i = 0; i < keys.size; i++) {
    bundle = getscriptbundle("gobblegum:" + keys[i]);
    level.bgb[keys[i]].rarity = bundle.rarity;
    level.bgb[keys[i]].consumable = 1;
    level.bgb[keys[i]].banned = 0;
    level.bgb[keys[i]].var_aa64f59314a90422 = bundle.var_97d2ae71a2f702e5;
    level.bgb[keys[i]].hint = bundle.machineprompt;
    level.bgb[keys[i]].var_ccd141e069cb1c03 = bundle.var_163fa699d13ea8c;

    foreach(var_ba39b89925cb2697 in level.bgb[keys[i]].var_aa64f59314a90422) {
      if(game_utility::getgametype() == var_ba39b89925cb2697.var_cfce22d4b21b82be) {
        level.bgb[keys[i]].banned = 1;
        level.var_85c21b354abbcadd = 1;
      }
    }
  }
}

function private function_e1263310b13f9536() {
  self endon(#"disconnect");

  while(true) {
    str_return = level utility::waittill_any_return("bgb_round_end", "restart_round");

    if(isDefined(level.var_e4577a5017e4f03e)) {
      if(!self[[level.var_e4577a5017e4f03e]]()) {
        continue;
      }
    }

    if(!level.var_10c8ad612d031d9) {
      self notify(#"hash_ebc09e8558d2c7d7");
    }

    self.var_71280c614e54bce2 = 0;
  }
}

function function_701b66d2240de5a4(count = 1) {
  if(count > 3) {
    assertmsg("<dev string:xc7>" + count);
    return;
  }

  aeeventname = #"zm_grant_whimsical";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"value")] = count;

  if(isDefined(aeeventid)) {
    self function_2e45314624fdfdb8(aeeventid, eventparams);
  }
}

function private setup_devgui() {
  self endon(#"disconnect");
  wait 2;
  var_39702b88f0f04345 = 6;

  if(!isDefined(level.var_d314737a0d08ce04)) {
    level.var_d314737a0d08ce04 = 0;
  }

  if(level.var_d314737a0d08ce04 > var_39702b88f0f04345) {
    return;
  }

  level.var_d314737a0d08ce04 += 1;
  var_45f07a83b517548 = "<dev string:x11d>";
  var_85cc4ceee30acd7f = self.name;
  keys = getarraykeys(level.bgb);

  foreach(key in keys) {
    devgui::function_9082edeb5db93280("<dev string:x132>" + var_85cc4ceee30acd7f + "<dev string:x13a>");
    devgui::function_cd4e263c1f3018ae("<dev string:x13c>" + key, "<dev string:x14f>" + key + "<dev string:x164>" + var_85cc4ceee30acd7f, &function_616c10efe98ee629);
    devgui::function_cd4e263c1f3018ae("<dev string:x166>" + key, "<dev string:x179>" + key + "<dev string:x164>" + var_85cc4ceee30acd7f, &function_18b849efb434e8a3);
    devgui::function_cd4e263c1f3018ae("<dev string:x18e>" + key, "<dev string:x1a1>" + key + "<dev string:x164>" + var_85cc4ceee30acd7f, &function_2b87f7d8d7531279);
    devgui::function_77df7fe7dd273e10();
  }
}

function private function_75b9b8979367760b() {
  for(;;) {
    var_4129b526397c5f18 = getDvar(@ "hash_96487b6d70903c69");

    if(var_4129b526397c5f18) {
      function_9d420d811c62ca43(var_4129b526397c5f18);
    }

    setDvar(@ "hash_96487b6d70903c69", "<dev string:x1b8>");
    wait 0.5;
  }
}

function private function_9d420d811c62ca43(var_857d41afdbb921d5) {
  playerid = getdvarint(@ "hash_de99de3ccd19b3fe");
  players = level.players;

  for(i = 0; i < players.size; i++) {
    if(playerid != -1 && playerid != i) {
      continue;
    }

    if("<dev string:x1b9>" == var_857d41afdbb921d5) {
      players[i] thread take();
      continue;
    }

    players[i] thread function_a5d37b16547199e4(var_857d41afdbb921d5, 0);
  }
}

function private function_3c3187481b92e6ab() {
  self.var_e31fa44d3f590f81 = newclienthudelem(self);
  self.var_e31fa44d3f590f81.elemtype = "<dev string:x1be>";
  self.var_e31fa44d3f590f81.font = "<dev string:x1c3>";
  self.var_e31fa44d3f590f81.fontscale = 1.8;
  self.var_e31fa44d3f590f81.horzalign = "<dev string:x1cd>";
  self.var_e31fa44d3f590f81.vertalign = "<dev string:x1d4>";
  self.var_e31fa44d3f590f81.alignx = "<dev string:x1cd>";
  self.var_e31fa44d3f590f81.aligny = "<dev string:x1d4>";
  self.var_e31fa44d3f590f81.sort = 2;
  self.var_e31fa44d3f590f81.color = (1, 1, 1);
  self.var_e31fa44d3f590f81.alpha = 1;
  self.var_e31fa44d3f590f81.hidewheninmenu = 1;
}

function private function_1cbb7c4779626c18(name, var_b25d6408b605808) {
  self notify("db6639dac0c6a361");
  self endon("db6639dac0c6a361");
}

function function_7ab4edfd391b3f7f(a_params) {
  var_66cc4d3d21a0ce0d = a_params[0];
  player = function_fdfae7e5048bf698(a_params[1]);
  player function_a5d37b16547199e4(var_66cc4d3d21a0ce0d, 0);
}

function function_8befd331d0a539e0(a_params) {
  var_e97a4f4962bc3f25 = int(a_params[0]);
  player = function_fdfae7e5048bf698(a_params[1]);

  if(isDefined(player.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25])) {
    iprintlnbold("<dev string:x20f>" + getxhashsourcename(player.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25]) + "<dev string:x216>" + var_e97a4f4962bc3f25 + "<dev string:x227>" + player.name);
    player function_60937e6f9fe071c5(var_e97a4f4962bc3f25);
    return;
  }

  iprintlnbold("<dev string:x22d>" + var_e97a4f4962bc3f25 + "<dev string:x227>" + player.name + "<dev string:x23e>");
}

function function_616c10efe98ee629(a_params) {
  var_66cc4d3d21a0ce0d = a_params[0];
  player = function_fdfae7e5048bf698(a_params[1]);
  player function_d9c0fbf34ae14706(1, var_66cc4d3d21a0ce0d, 1, 1);
}

function function_18b849efb434e8a3(a_params) {
  var_66cc4d3d21a0ce0d = a_params[0];
  player = function_fdfae7e5048bf698(a_params[1]);
  player function_d9c0fbf34ae14706(2, var_66cc4d3d21a0ce0d, 1, 1);
}

function function_2b87f7d8d7531279(a_params) {
  var_66cc4d3d21a0ce0d = a_params[0];
  player = function_fdfae7e5048bf698(a_params[1]);
  player function_d9c0fbf34ae14706(3, var_66cc4d3d21a0ce0d, 1, 1);
}

function function_fdfae7e5048bf698(str_name) {
  foreach(player in level.players) {
    if(player.name == str_name) {
      return player;
    }
  }
}

function function_97d3d4488aa16e89(bgb) {
  println(bgb + "<dev string:x251>" + self.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08);
  println(bgb + "<dev string:x26b>" + self.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b);
  var_5416af710ee23d6c = self.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08 - self.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b;
  println(bgb + "<dev string:x280>" + var_5416af710ee23d6c);
}

function private function_b112ae0371a28800(bgb) {
  if(!isDefined(self.var_48081f882523254d[bgb]) || !level.bgb[bgb].consumable) {
    return 0;
  }

  return 1;
}

function function_4818e19472b65502(bgb, var_e97a4f4962bc3f25, var_6ebba5d0f50ca3c4) {
  if(!function_b112ae0371a28800(bgb)) {
    return;
  }

  if(isDefined(level.bgb[bgb].var_d6005f172f4657bd) && ![[level.bgb[bgb].var_d6005f172f4657bd]]()) {
    return;
  }

  self.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b++;
  utility::ent_flag_set("used_consumable");

  if(level utility::flag_exist("first_consumables_used")) {
    level utility::flag_set("first_consumables_used");
  }

  xuid = function_fffbd405b1911268(self getxuid());
  level.var_60ef36d37839ce06[xuid][bgb] = undefined;
  gametype = challenges::function_9edd00e9e48c0821();
  gamemode = challenges::getchallengegamemode();
  var_c2afe1a671205584 = getxhash(bgb);
  index = level.gobblegums[var_c2afe1a671205584].index;
  rarity = level.gobblegums[var_c2afe1a671205584].rarity;
  aeeventname = #"zm_gobblegum_activated";
  aeeventid = ae_utility::function_8645a430dc4bffb9(aeeventname);
  var_7b18849d31624573 = function_2fe03a0eefe63230(rarity);
  lootid = loot::getlootidfromref(bgb);
  eventparams = [];
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"version")] = 1;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gamemode")] = gamemode;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"gametype")] = gametype;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"loot_id")] = lootid;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"value")] = var_e97a4f4962bc3f25;
  eventparams[ae_utility::function_70b8bc68f3d8031e(aeeventname, #"zm_rarity")] = var_7b18849d31624573;
  var_3776f7611c433549 = function_34fe46bbb524c496(bgb);

  if(isDefined(aeeventid) && var_3776f7611c433549) {
    self function_2e45314624fdfdb8(aeeventid, eventparams);
  }

  var_46993e9f6a989d94 = var_6ebba5d0f50ca3c4.var_46993e9f6a989d94;
  params = {
    #var_46993e9f6a989d94: var_46993e9f6a989d94, #rarity: rarity, #name: bgb
  };
  callback::callback("on_gobblegum_consumed", params);
  params.event = #"hash_de82c9f3af2aef6e";
  callback::callback(#"hash_6c71d319dc089c27", params);

  function_97d3d4488aa16e89(bgb);
}

function function_34fe46bbb524c496(bgb) {
  if(getdvarint(@ "hash_6e123915112954c", 0)) {
    return false;
  }

  if(isDefined(self.var_4317de3baf10e68d) && self.var_4317de3baf10e68d[0] === bgb) {
    self.var_4317de3baf10e68d = undefined;
    return false;
  }

  return true;
}

function function_e2d5ed5687ea5bc2(bgb) {
  if(!isDefined(self.var_48081f882523254d[bgb]) || !level.bgb[bgb].consumable) {
    return true;
  }

  var_1a5ca312de3c35df = self.var_48081f882523254d[bgb].var_842e3f6ee3ebdb08;
  var_8746e07bf52b6830 = self.var_48081f882523254d[bgb].var_d2ccdc3b4353d23b;
  var_a69066f372ada233 = var_1a5ca312de3c35df - var_8746e07bf52b6830;
  return 0 < var_a69066f372ada233;
}

function private function_d4d79c2a7099a82d(bgb, var_81cf250ddaa311c, var_e97a4f4962bc3f25) {
  if(!level.bgb[bgb].var_f201d6c52dcc7908) {
    return;
  }

  val::set("bgb", "damage", 0);
  utility::waittill_any_timeout(2.5, "bgb_bubble_blow_complete" + var_e97a4f4962bc3f25);
  wait 0.6;

  if(isDefined(self)) {
    val::reset("bgb", "damage");
  }
}

function function_a5d37b16547199e4(bgb, var_81cf250ddaa311c, var_e97a4f4962bc3f25) {
  self endon(#"disconnect");
  level endon(#"end_game");

  if(var_81cf250ddaa311c) {
    thread function_d4d79c2a7099a82d(bgb, var_81cf250ddaa311c, var_e97a4f4962bc3f25);
    self.var_44c8fd4fb28eb652 = bgb;
  }

  while(self isswitchingweapon()) {
    waitframe();
  }

  thread function_d527e80e3a3527e9(bgb, var_81cf250ddaa311c);
  evt = utility::waittill_any_timeout(3, "death", "last_stand_enter", "gesture_stopped", "disconnect", "weapon_gesture_failed");
  succeeded = 0;

  if(evt != "death" && evt != "last_stand_enter" && evt != "disconnect") {
    if(evt == "timeout" && var_81cf250ddaa311c) {
      return succeeded;
    }

    succeeded = 1;

    if(var_81cf250ddaa311c) {
      if(!isDefined(var_e97a4f4962bc3f25)) {
        if(bgb == "mr_peeks") {
          self setscriptablepartstate("bgb_bubble_pop_fx", "bgb_bubble_pop_white_negative");
        }

        return;
      }

      if(level.bgb[bgb].var_2835271953fa6c93 || function_f88abb570e486ee7(bgb, var_e97a4f4962bc3f25)) {
        switch (level.bgb[bgb].var_882452eafdaa1626) {
          case #"hash_4f89286e3448ad44":
          case #"hash_d80a36cf43c842b8":
            function_b62ba460d1b3dac9(bgb);
            break;
          case #"hash_d9a7b65f9477385c":
            self notify(#"bgb_gumball_anim_activate", bgb);
            function_1ab5a545e01943e5(var_e97a4f4962bc3f25);
            thread function_eee93a5975c3c02b(bgb, var_e97a4f4962bc3f25);
            break;
        }
      } else {
        self playlocalsound(#"hash_d8d9c4eb514390a7");
        self.var_44c8fd4fb28eb652 = undefined;
        succeeded = 0;
      }
    } else {
      self notify(#"bgb_gumball_anim_give", bgb);
      function_c068e36660508e7c(bgb);
      health = 0;

      if(isDefined(self.health)) {
        health = self.health;
      }
    }
  }

  self.var_44c8fd4fb28eb652 = undefined;
  return succeeded;
}

function function_eee93a5975c3c02b(bgb, var_e97a4f4962bc3f25, var_a2ed71268b4ffd14 = 0) {
  self endon(#"disconnect");
  function_bcbff0270055a8e5(1, var_e97a4f4962bc3f25);

  if(!var_a2ed71268b4ffd14) {
    function_b62ba460d1b3dac9(bgb);
  }

  self notify("bgb_bubble_blow_complete" + var_e97a4f4962bc3f25);
  self[[level.bgb[bgb].var_eeaed1eb223197cd]]();
  function_bcbff0270055a8e5(0, var_e97a4f4962bc3f25);
  activation_complete(var_e97a4f4962bc3f25);
  var_c2afe1a671205584 = getxhash(bgb);
  params = spawnStruct();
  params.name = bgb;
  params.var_e97a4f4962bc3f25 = var_e97a4f4962bc3f25;
  params.rarity = level.gobblegums[var_c2afe1a671205584].rarity;
  callback::callback("on_gobblegum_activated", params);
}

function private function_8e7259c2100d0096(bgb, var_81cf250ddaa311c) {
  if(var_81cf250ddaa311c) {
    return ("cer_zm_vm_ges_bgb_grab_" + level.bgb[bgb].name);
  }

  return "cer_zm_vm_ges_bgb_hold_" + level.bgb[bgb].name;
}

function private function_d527e80e3a3527e9(bgb, var_81cf250ddaa311c) {
  gesture = function_8e7259c2100d0096(bgb, var_81cf250ddaa311c);

  if(isDefined(gesture)) {
    utility::function_72b6372d2d8c997(gesture, 1, 1);

    if(var_81cf250ddaa311c) {
      self notify(#"hash_e3518a6a7669d89b");
    }
  }
}

function private function_c6350c3d46b0c910(var_e97a4f4962bc3f25) {
  self notify("bgb_limit_monitor" + var_e97a4f4962bc3f25);
  self notify("bgb_activation_monitor" + var_e97a4f4962bc3f25);
  self.var_d0aba4df93e5778c = undefined;
  function_fbd83ac3c8000c91();
}

function private bgb_limit_monitor(bgb, var_e97a4f4962bc3f25, var_c450843d2b407dde) {
  self endon(#"disconnect");
  self endon("bgb_update" + var_e97a4f4962bc3f25);
  self notify("bgb_limit_monitor" + var_e97a4f4962bc3f25);
  self endon("bgb_limit_monitor" + var_e97a4f4962bc3f25);
  var_6123eea429d6e467 = function_bc8c83873f4039ba(var_e97a4f4962bc3f25);
  var_3bd60cc6edafb960 = function_aa94462478309658(var_e97a4f4962bc3f25);

  switch (level.bgb[bgb].var_882452eafdaa1626) {
    case #"hash_d9a7b65f9477385c":
      thread bgb_activation_monitor(bgb, var_e97a4f4962bc3f25);
      self setclientomnvar(var_3bd60cc6edafb960, 1);
      xuid = function_fffbd405b1911268(self getxuid());

      if(!isDefined(level.var_60ef36d37839ce06[xuid][bgb])) {
        level.var_60ef36d37839ce06[xuid][bgb] = 0;
      }

      level.var_60ef36d37839ce06[xuid][bgb] += 1;

      for(i = level.bgb[bgb].limit; i > 0; i--) {
        level.bgb[bgb].var_d73386f2fd32c0f0 = i;

        if(level.bgb[bgb].var_31c35a24cb99c2bb) {
          function_e85f3060612125f1();
        } else {
          function_617295e701ea7630(i, level.bgb[bgb].limit);
        }

        thread function_1cbb7c4779626c18(bgb, i);

        while(function_ac908f1b9fcec331(var_e97a4f4962bc3f25)) {
          waitframe();
        }
      }

      level.bgb[bgb].var_d73386f2fd32c0f0 = 0;
      self playsoundtoplayer(#"hash_1c75f6c0e0690a9f", self);
      function_617295e701ea7630(0, level.bgb[bgb].limit);

      while(self.var_3d6f7510b53d3eee[var_e97a4f4962bc3f25]) {
        waitframe();
      }

      break;
    case #"hash_4f89286e3448ad44":
      thread function_1cbb7c4779626c18(bgb);
      thread function_e4cf4f6a0ade874d(level.bgb[bgb].limit, var_6123eea429d6e467, var_c450843d2b407dde);
      wait_time = var_c450843d2b407dde ?? level.bgb[bgb].limit;
      self.var_8d1d0d504c72cca3[bgb] = spawnStruct();
      self.var_8d1d0d504c72cca3[bgb].start_time = gettime();
      self.var_8d1d0d504c72cca3[bgb].var_9880e9f171632314 = wait_time;
      xuid = function_fffbd405b1911268(self getxuid());

      if(!isDefined(level.var_60ef36d37839ce06[xuid][bgb])) {
        level.var_60ef36d37839ce06[xuid][bgb] = 0;
      }

      level.var_60ef36d37839ce06[xuid][bgb] += 1;
      var_1ce73cbe393a22ad = utility::waittill_any_timeout(wait_time, "bgb_end_type_time_limit" + var_6123eea429d6e467);

      if(var_1ce73cbe393a22ad != "timeout") {
        self setclientomnvar(var_6123eea429d6e467, 0);
      }

      self playsoundtoplayer(#"hash_1c75f6c0e0690a9f", self);
      self.var_8d1d0d504c72cca3 = function_a5c1175d3ea3c25a(self.var_8d1d0d504c72cca3, self.var_8d1d0d504c72cca3[bgb]);
      break;
    case #"hash_d80a36cf43c842b8":
      thread function_1cbb7c4779626c18(bgb);
      self.var_8d1d0d504c72cca3[bgb] = spawnStruct();
      count = var_c450843d2b407dde ?? level.bgb[bgb].limit;
      self.var_8d1d0d504c72cca3[bgb].var_6190868f929cedfd = count;
      self setclientomnvar(var_3bd60cc6edafb960, 1);

      for(i = 0; i < count; i++) {
        level waittill(#"bgb_round_end");
        self.var_8d1d0d504c72cca3[bgb].var_6190868f929cedfd--;
      }

      self playsoundtoplayer(#"hash_1c75f6c0e0690a9f", self);
      self.var_8d1d0d504c72cca3 = function_a5c1175d3ea3c25a(self.var_8d1d0d504c72cca3, self.var_8d1d0d504c72cca3[bgb]);
      break;
    case #"hash_a77aa76e7d308f7f":
      thread function_1cbb7c4779626c18(bgb);
      self.var_8d1d0d504c72cca3[bgb] = spawnStruct();
      self setclientomnvar(var_3bd60cc6edafb960, 1);
      self setclientomnvar(var_6123eea429d6e467, 1);
      self[[level.bgb[bgb].limit]]();
      self playsoundtoplayer(#"hash_1c75f6c0e0690a9f", self);
      self.var_8d1d0d504c72cca3 = function_a5c1175d3ea3c25a(self.var_8d1d0d504c72cca3, self.var_8d1d0d504c72cca3[bgb]);
      self setclientomnvar(var_6123eea429d6e467, 0);
      break;
    default:
      assert(0, "<dev string:x28d>" + bgb + "<dev string:x2ad>" + level.bgb[bgb].var_882452eafdaa1626 + "<dev string:x2bd>");
      break;
  }

  waitframe();
  self setclientomnvar(var_3bd60cc6edafb960, 0);
  self setclientomnvar("ui_gobblegum_effect_finished", gettime());
  function_279d7169a70211bd(0);
  function_4818e19472b65502(bgb, var_e97a4f4962bc3f25);
  thread take(var_e97a4f4962bc3f25);
}

function private bgb_activation_monitor(bgb, var_e97a4f4962bc3f25) {
  self endon(#"disconnect");
  self notify("bgb_activation_monitor" + var_e97a4f4962bc3f25);
  self endon("bgb_activation_monitor" + var_e97a4f4962bc3f25);

  if("activated" != level.bgb[bgb].var_882452eafdaa1626) {
    return;
  }

  for(;;) {
    self waittill(#"bgb_activation_request", index);

    if(!function_f88abb570e486ee7(bgb, var_e97a4f4962bc3f25)) {
      continue;
    }

    if(function_a5d37b16547199e4(bgb, 1)) {
      self notify("bgb_activation" + var_e97a4f4962bc3f25, bgb);

      if(isDefined(index)) {
        self.var_b02f6e7abbbc8a84[index] = undefined;
      }
    }
  }
}

function function_f88abb570e486ee7(bgb, var_e97a4f4962bc3f25) {
  var_1022428e5bb5e58c = isDefined(level.bgb[bgb].var_866744e27c70eb1c) && !self[[level.bgb[bgb].var_866744e27c70eb1c]]();
  var_2d5943b2b10cebab = isDefined(level.var_23378cc637cedbd7) && !self[[level.var_23378cc637cedbd7]](bgb);
  weapon = self getcurrentweapon();

  if(self.var_eeb6ebe322e71cd1 || self.var_3d6f7510b53d3eee[var_e97a4f4962bc3f25] || level.var_eeb6ebe322e71cd1 || self.insertingarmorplate || player::isinlaststand(self) || self isonladder() || self isonascender() || self.var_d1c4c78b9fb7d153 || self.is_crafting || self isgestureplaying() && !self isswimming() || self isoffhandweaponreadytothrow() || self isthrowinggrenade() || player::isreviving() || self ismantling() || self isswitchingweapon() || self issprintsliding() || self isdiving() || self ismeleeing() || self isspectatinganyone() || vehicle::is_in_vehicle() || killstreakdeploy::function_9670f0716ada309b(weapon.basename) || killstreak_utility::iskillstreakdeployweapon(weapon) || utility::isusingremote() || self.var_70b59a1dc2f563d2.pulledout || var_1022428e5bb5e58c || var_2d5943b2b10cebab) {
    return false;
  }

  return true;
}

function function_59449da4704f08db(bgb, var_e97a4f4962bc3f25) {
  weapon = self getcurrentweapon();

  if(self.var_eeb6ebe322e71cd1 || self.var_3d6f7510b53d3eee[var_e97a4f4962bc3f25] || level.var_eeb6ebe322e71cd1 || self.insertingarmorplate || player::isinlaststand(self) || self isonladder() || self isonascender() || self.var_d1c4c78b9fb7d153 || self.is_crafting || self isgestureplaying() && !self isswimming() || self isoffhandweaponreadytothrow() || self isthrowinggrenade() || player::isreviving() || self ismantling() || self isswitchingweapon() || self issprintsliding() || self isdiving() || self ismeleeing() || self isspectatinganyone() || vehicle::is_in_vehicle() || killstreakdeploy::function_9670f0716ada309b(weapon.basename) || killstreak_utility::iskillstreakdeployweapon(weapon) || utility::isusingremote() || self.var_70b59a1dc2f563d2.pulledout) {
    return false;
  }

  return true;
}

function function_8d73c875d02279fe(bgb, var_e97a4f4962bc3f25) {
  if(level.bgb[bgb].var_4ae3d6dfa67edc69 && level.players.size == 1) {
    return true;
  }

  return false;
}

function function_261c0d1e0b3e6771(n_value) {
  self setactionslot(2, "");
  self.var_d0aba4df93e5778c = 1;
}

function function_ea6de616e1137cf6(n_value) {
  self.var_d0aba4df93e5778c = undefined;
}

function function_31c35a24cb99c2bb(name) {
  level.bgb[name].var_31c35a24cb99c2bb = 1;
}

function function_b62ba460d1b3dac9(str_name) {
  if(!utility::ispointinwater(self.origin)) {
    switch (level.bgb[str_name].rarity) {
      case #"hash_56dca9558042f91d":
        self setscriptablepartstate("bgb_bubble_pop_fx", "bgb_bubble_pop_blue", 0);
        break;
      case #"hash_9f79c9fc1aa660aa":
        self setscriptablepartstate("bgb_bubble_pop_fx", "bgb_bubble_pop_orange", 0);
        break;
      case #"hash_c81e81c97be2c6a8":
        self setscriptablepartstate("bgb_bubble_pop_fx", "bgb_bubble_pop_purple", 0);
        break;
      case #"hash_ca3e413b1500d035":
        self setscriptablepartstate("bgb_bubble_pop_fx", "bgb_bubble_pop_red", 0);
        break;
      case #"hash_b8ce55e0f7e8f868":
        var_35a7e90f80366839 = utility::array_random(["bgb_bubble_pop_green", "bgb_bubble_pop_red", "bgb_bubble_pop_purple", "bgb_bubble_pop_orange", "bgb_bubble_pop_blue", "bgb_bubble_pop_white"]);
        self setscriptablepartstate("bgb_bubble_pop_fx", var_35a7e90f80366839, 0);
        break;
    }
  }
}

function private function_1ab5a545e01943e5(var_e97a4f4962bc3f25) {
  self.var_3d6f7510b53d3eee[var_e97a4f4962bc3f25] = 1;
}

function private activation_complete(var_e97a4f4962bc3f25) {
  self.var_3d6f7510b53d3eee[var_e97a4f4962bc3f25] = 0;
  self notify("activation_complete" + var_e97a4f4962bc3f25);
}

function private function_bcbff0270055a8e5(b_is_active, var_e97a4f4962bc3f25) {
  self.var_cc25c471a4d7eca0[var_e97a4f4962bc3f25] = b_is_active;
}

function function_ac908f1b9fcec331(var_e97a4f4962bc3f25) {
  return istrue(self.var_cc25c471a4d7eca0[var_e97a4f4962bc3f25]);
}

function is_active(name) {
  for(x = 1; x <= 3; x++) {
    if(self.var_b02f6e7abbbc8a84[x] === name && self.var_cc25c471a4d7eca0[x]) {
      return true;
    }
  }

  return false;
}

function function_89df17d611e82ac1() {
  var_b2fa4a54a00ba5ac = [];

  for(x = 1; x <= 3; x++) {
    if(isDefined(self.var_b02f6e7abbbc8a84[x]) && self.var_cc25c471a4d7eca0[x]) {
      return 1;
    }
  }

  return var_b2fa4a54a00ba5ac;
}

function function_447feb302f24fc1(name) {
  foreach(player in level.players) {
    if(player is_active(name)) {
      return true;
    }
  }

  return false;
}

function function_3f4197e347068219() {
  for(x = 1; x <= 3; x++) {
    if((self.var_b02f6e7abbbc8a84[x] === "anywhere_but_here" || self.var_b02f6e7abbbc8a84[x] === "nowhere_but_there") && self.var_3d6f7510b53d3eee[x]) {
      return false;
    }
  }

  return true;
}

function function_b87991eaf97e2279(name) {
  if(!isDefined(level.bgb[name])) {
    return 0;
  }

  var_98a75d53acc953b1 = level.bgb[name].var_78f0f63e7166815b;
  level.bgb[name].var_78f0f63e7166815b++;
  return var_98a75d53acc953b1;
}

function function_e46a4ef6b724b555(name) {
  if(!isDefined(level.bgb[name])) {
    return 0;
  }

  level.bgb[name].var_78f0f63e7166815b--;
  return level.bgb[name].var_78f0f63e7166815b;
}

function private function_3ccc66cb2eb3dd0b(start_time, end_time) {
  if(0 >= end_time - start_time) {
    return 0;
  }

  now = gettime();
  frac = float(end_time - now) / float(end_time - start_time);
  return clamp(frac, 0, 1);
}

function private function_14ff35e90272e0b0(var_842d61dcb6953285, percent) {
  self endon(#"disconnect");
  self endon(#"hash_6ae783a3051b411b");
  start_time = gettime();
  end_time = start_time + 1000;
  var_231d3ef032b16584 = var_842d61dcb6953285;

  while(var_231d3ef032b16584 > percent) {
    var_231d3ef032b16584 = lerp_float(percent, var_842d61dcb6953285, function_3ccc66cb2eb3dd0b(start_time, end_time));
    waitframe();
  }
}

function private function_7d36f0e011d07c4a(percent) {
  self notify(#"hash_6ae783a3051b411b");
  var_842d61dcb6953285 = 0;

  if(percent < var_842d61dcb6953285 && 0.1 <= var_842d61dcb6953285 - percent) {
    thread function_14ff35e90272e0b0(var_842d61dcb6953285, percent);
  }
}

function private function_e85f3060612125f1() {
  function_7d36f0e011d07c4a(1);
}

function function_617295e701ea7630(current, max) {
  function_7d36f0e011d07c4a(current / max);
}

function function_e4cf4f6a0ade874d(max, omnvarname, var_5af62218f2a26ed1) {
  shouldnotify = isDefined(omnvarname);
  self endon(#"death_or_disconnect");

  if(shouldnotify) {
    self notify("bgb_run_timer" + omnvarname);
    self endon("bgb_run_timer" + omnvarname);
    self endon("bgb_end_type_time_limit" + omnvarname);
  } else {
    self notify(#"bgb_run_timer");
    self endon(#"bgb_run_timer");
  }

  current = var_5af62218f2a26ed1 ?? max;
  progress = 1;

  while(current > 0) {
    function_617295e701ea7630(current, max);
    waitframe();
    current -= level.framedurationseconds;

    if(shouldnotify) {
      progress = clamp(current / max, 0, 1);
      self setclientomnvar(omnvarname, progress);
    }
  }

  if(shouldnotify) {
    self setclientomnvar(omnvarname, 0);
  }

  function_fbd83ac3c8000c91();
}

function function_dfffb969b73ce4df(omnvarname, var_4168e1b0a662402e) {
  var_ab892cae01b66f04 = clamp(1 - var_4168e1b0a662402e, 0, 1);
  self setclientomnvar(omnvarname, var_ab892cae01b66f04);
}

function function_fbd83ac3c8000c91() {
  function_7d36f0e011d07c4a(0);
  self notify(#"bgb_run_timer");
}

function register(name, var_882452eafdaa1626, limit, var_eeb9a3815362758c, var_e187252c277f51b1, var_866744e27c70eb1c, var_eeaed1eb223197cd) {
  assert(isDefined(name), "<dev string:x2d0>");
  assert("<dev string:x1b9>" != name, "<dev string:x2f6>" + "<dev string:x1b9>" + "<dev string:x318>");
  assert(isDefined(var_882452eafdaa1626), "<dev string:x34f>" + name + "<dev string:x366>");
  assert(isDefined(limit), "<dev string:x34f>" + name + "<dev string:x384>");

  switch (var_882452eafdaa1626) {
    case #"hash_d9a7b65f9477385c":
      assert(isDefined(var_eeaed1eb223197cd), "<dev string:x34f>" + name + "<dev string:x39d>" + var_882452eafdaa1626 + "<dev string:x3d1>");
    case #"hash_4f89286e3448ad44":
    case #"hash_d80a36cf43c842b8":
      assert(isint(limit), "<dev string:x34f>" + name + "<dev string:x3d3>" + limit + "<dev string:x3de>" + var_882452eafdaa1626 + "<dev string:x3d1>");
      break;
    case #"hash_a77aa76e7d308f7f":
      break;
    default:
      assert(0, "<dev string:x34f>" + name + "<dev string:x2ad>" + var_882452eafdaa1626 + "<dev string:x2bd>");
      break;
  }

  level.bgb[name] = spawnStruct();
  level.bgb[name].name = name;
  level.bgb[name].var_882452eafdaa1626 = var_882452eafdaa1626;
  level.bgb[name].limit = limit;
  level.bgb[name].var_eeb9a3815362758c = var_eeb9a3815362758c;
  level.bgb[name].var_e187252c277f51b1 = var_e187252c277f51b1;
  level.bgb[name].var_866744e27c70eb1c = var_866744e27c70eb1c;

  if("activated" == var_882452eafdaa1626) {
    level.bgb[name].var_eeaed1eb223197cd = var_eeaed1eb223197cd;
    level.bgb[name].var_31c35a24cb99c2bb = 0;
  }

  level.bgb[name].var_78f0f63e7166815b = 0;
}

function function_bc2a4a6b96b64f8c(name, var_a904d4168b913f1) {
  assert(isDefined(level.bgb[name]), "<dev string:x400>" + name + "<dev string:x42d>");
  level.bgb[name].var_a904d4168b913f1 = var_a904d4168b913f1;
}

function function_230e27d6848f8b61(name, var_3f2176afa11ea3de) {
  assert(isDefined(level.bgb[name]), "<dev string:x444>" + name + "<dev string:x42d>");
  level.bgb[name].var_3f2176afa11ea3de = var_3f2176afa11ea3de;
}

function function_ec61fd34f7dc60f1(name, var_579aec493af994ca) {
  assert(isDefined(level.bgb[name]), "<dev string:x473>" + name + "<dev string:x42d>");
  level.bgb[name].var_579aec493af994ca = var_579aec493af994ca;
}

function function_c9046bccce2a4ac8(name, var_5d573c4e09b4515, var_56978ea557d90fe9) {
  if(!isDefined(level.var_d04e159afb002fa1)) {
    level.var_d04e159afb002fa1 = [];
  }

  assert(!isDefined(level.var_d04e159afb002fa1[name]), "<dev string:x49f>" + name + "<dev string:x42d>");
  level.var_d04e159afb002fa1[name] = var_5d573c4e09b4515;
}

function function_8561b97a3490a603(name, var_1aa4a0aa96095b74, var_a8bbdb86fcca80a2) {
  assert(isDefined(level.bgb[name]), "<dev string:x4c9>" + name + "<dev string:x42d>");
  level.bgb[name].var_1aa4a0aa96095b74 = var_1aa4a0aa96095b74;
  level.bgb[name].var_a8bbdb86fcca80a2 = var_a8bbdb86fcca80a2;
}

function function_dbfbba0189f602fa(name, var_f201d6c52dcc7908) {
  assert(isDefined(level.bgb[name]), "<dev string:x4fd>" + name + "<dev string:x42d>");
  level.bgb[name].var_f201d6c52dcc7908 = var_f201d6c52dcc7908;
}

function function_ad5c8e0de4a20594(name, var_d6005f172f4657bd) {
  assert(isDefined(level.bgb[name]), "<dev string:x533>" + name + "<dev string:x42d>");
  level.bgb[name].var_d6005f172f4657bd = var_d6005f172f4657bd;
}

function function_ce86ce7072318af3(name) {
  assert(isDefined(level.bgb[name]), "<dev string:x55f>" + name + "<dev string:x42d>");
  level.bgb[name].var_2835271953fa6c93 = 1;
}

function function_ecc4426f6a3d4e88(name) {
  assert(isDefined(level.bgb[name]), "<dev string:x55f>" + name + "<dev string:x42d>");
  level.bgb[name].var_4ae3d6dfa67edc69 = 1;
}

function function_2aa03eb41ea402cc(var_e97a4f4962bc3f25, name, var_c450843d2b407dde, var_d9d37e23a7df55d9 = 1) {
  if("none" == name || "empty" == name) {
    return;
  }

  assert(isDefined(level.bgb[name]), "<dev string:x58f>" + name + "<dev string:x42d>");
  self notify("bgb_update" + var_e97a4f4962bc3f25, name);
  self notify("bgb_update_give_" + name);
  self.var_f1dccd054c74a27e[var_e97a4f4962bc3f25] = 1;

  if(var_d9d37e23a7df55d9) {
    if(isDefined(level.bgb[name].var_eeb9a3815362758c)) {
      self thread[[level.bgb[name].var_eeb9a3815362758c]]();
    }
  }

  if(name == "support_group" && var_c450843d2b407dde && isDefined(level.bgb[name].var_eeaed1eb223197cd)) {
    thread function_eee93a5975c3c02b(name, var_e97a4f4962bc3f25, 1);
    waitframe();
  }

  thread bgb_limit_monitor(name, var_e97a4f4962bc3f25, var_c450843d2b407dde);
}

function take(var_e97a4f4962bc3f25, var_ee75554ddcb57c6 = 0) {
  bgb = self.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25];

  if(!isDefined(bgb) || "none" == bgb || "empty" == bgb) {
    return;
  }

  thread function_1cbb7c4779626c18("none");

  if(isDefined(level.bgb[bgb].var_e187252c277f51b1) && !var_ee75554ddcb57c6) {
    self thread[[level.bgb[bgb].var_e187252c277f51b1]]();
  }

  function_c6350c3d46b0c910(var_e97a4f4962bc3f25);
  self notify("bgb_update" + var_e97a4f4962bc3f25, "none", bgb);
  self notify("bgb_update_take_" + bgb);
  function_76185e3ffb3e8133(var_e97a4f4962bc3f25);
  self.var_f1dccd054c74a27e[var_e97a4f4962bc3f25] = 0;
  var_d1e1920ac64d4d1a = function_bc8c83873f4039ba(var_e97a4f4962bc3f25);
  self notify("bgb_end_type_time_limit" + var_d1e1920ac64d4d1a);
  self setclientomnvar(var_d1e1920ac64d4d1a, 0);
  self.var_8d1d0d504c72cca3 = function_a5c1175d3ea3c25a(self.var_8d1d0d504c72cca3, self.var_8d1d0d504c72cca3[bgb]);
}

function function_2fe03a0eefe63230(raritystr) {
  switch (raritystr) {
    case #"hash_56dca9558042f91d":
      return 1;
    case #"hash_c81e81c97be2c6a8":
      return 2;
    case #"hash_9f79c9fc1aa660aa":
      return 3;
    case #"hash_ca3e413b1500d035":
      return 4;
    case #"hash_b8ce55e0f7e8f868":
      return 5;
  }
}

function function_ae299ca378406354() {
  return isDefined(self.var_8d1d0d504c72cca3) ? getarraykeys(self.var_8d1d0d504c72cca3) : [];
}

function is_enabled(name) {
  return isDefined(self.var_8d1d0d504c72cca3[name]);
}

function function_1f3af7c544dec322() {
  assert(isDefined(self.var_8d1d0d504c72cca3));
  return self.var_8d1d0d504c72cca3.size;
}

function function_7743e959edeca6c4(str_name) {
  foreach(player in level.players) {
    if(isDefined(player.var_8d1d0d504c72cca3[str_name])) {
      return true;
    }
  }

  return false;
}

function function_d38deee41dc2c68b(var_6616f335e5230913 = 0, var_b6081b1b6ba5e8b5 = 120) {
  powerup_origin = self.origin + anglesToForward((0, self getplayerangles()[1], 0)) * var_b6081b1b6ba5e8b5 + (0, 0, powerups::function_c6d79568fefa1f13("drop_height_offset"));

  if(var_6616f335e5230913) {
    var_313663700b9fea38 = getrandomnavpoint(powerup_origin, 32);

    if(isDefined(var_313663700b9fea38)) {
      powerup_origin = var_313663700b9fea38 + (0, 0, powerups::function_c6d79568fefa1f13("drop_height_offset"));
    }
  }

  return powerup_origin;
}

function function_9ecd75f64d86a93f(str_powerup, v_origin, safe_spawn) {
  utility::callsharedfunc(#"bgb", #"hash_6a2d092be9b7041e", str_powerup, v_origin, safe_spawn);
}

function function_8afa2c5e22cc4af4(e_powerup) {
  if(!isDefined(e_powerup)) {
    return;
  }

  e_powerup hide();
  e_powerup.clone_model = utility::spawn_model(e_powerup.model, e_powerup.origin, e_powerup.angles);
  e_powerup.clone_model linkTo(e_powerup);
  direction = e_powerup.origin;
  direction = (direction[1], direction[0], 0);

  if(direction[1] < 0 || direction[0] > 0 && direction[1] > 0) {
    direction = (direction[0], direction[1] * -1, 0);
  } else if(direction[0] < 0) {
    direction = (direction[0] * -1, direction[1], 0);
  }

  if(!e_powerup.var_d41b3208b6bce83a) {
    players = level.players;

    for(i = 0; i < players.size; i++) {
      if(isalive(players[i])) {}
    }
  }

  e_powerup.clone_model unlink();
  e_powerup.clone_model movez(60, 1, 0.25, 0.25);
  e_powerup.clone_model vibrate(direction, 1.5, 2.5, 1);
  e_powerup.clone_model waittill(#"movedone");

  if(isDefined(self.damagearea)) {
    self.damagearea delete();
  }

  if(isDefined(e_powerup.clone_model)) {
    e_powerup.clone_model delete();
  }

  if(isDefined(e_powerup)) {
    if(isDefined(e_powerup.damagearea)) {
      e_powerup.damagearea delete();
    }

    e_powerup powerups::powerup_delete();
  }
}

function function_631cb872de47f966(inflictor, attacker, damage, flags, meansofdeath, weapon, vpoint, vdir, shitloc, psoffsettime, var_34df9789ee8e27b8, surfacetype) {
  if(!level.var_bbc77801abf4d365) {
    return damage;
  }

  if(isPlayer(attacker)) {
    var_1d0011af59d73ab6 = attacker function_ae299ca378406354();

    foreach(name in var_1d0011af59d73ab6) {
      if(name != "none" && isDefined(level.bgb[name]) && isDefined(level.bgb[name].var_a904d4168b913f1)) {
        damage = [[level.bgb[name].var_a904d4168b913f1]](inflictor, attacker, damage, flags, meansofdeath, weapon, vpoint, vdir, shitloc, psoffsettime, var_34df9789ee8e27b8, surfacetype);
      }
    }
  }

  return damage;
}

function function_8e48be3ff1208ff7(einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, vpoint, vdir, shitloc, var_fb456defff49bb87, psoffsettime, var_8c00b8245a4ff9a1, modelindex, partname, var_bc5761d86882d550) {
  if(!level.var_bbc77801abf4d365) {
    return idamage;
  }

  if(isPlayer(eattacker)) {
    var_1d0011af59d73ab6 = eattacker function_ae299ca378406354();

    foreach(name in var_1d0011af59d73ab6) {
      if(name != "none" && isDefined(level.bgb[name]) && isDefined(level.bgb[name].var_3f2176afa11ea3de)) {
        idamage = [[level.bgb[name].var_3f2176afa11ea3de]](einflictor, eattacker, idamage, idflags, smeansofdeath, weapon, vpoint, vdir, shitloc, var_fb456defff49bb87, psoffsettime, var_8c00b8245a4ff9a1, modelindex, partname, var_bc5761d86882d550);
      }
    }
  }

  return idamage;
}

function function_11bbe650307af1bb(attacker) {
  if(!level.var_bbc77801abf4d365) {
    return 0;
  }

  if(isPlayer(attacker)) {
    var_1d0011af59d73ab6 = attacker function_ae299ca378406354();

    foreach(name in var_1d0011af59d73ab6) {
      if(name != "none" && isDefined(level.bgb[name]) && isDefined(level.bgb[name].var_579aec493af994ca)) {
        damage = [[level.bgb[name].var_579aec493af994ca]](attacker);
      }
    }
  }

  return damage;
}

function function_e4c9e826f4da942(perk) {
  var_66071b7285da1614 = 0;

  if(!level.var_bbc77801abf4d365) {
    return var_66071b7285da1614;
  }

  if(!self.laststand) {
    return var_66071b7285da1614;
  }

  keys = getarraykeys(level.bgb);

  for(i = 0; i < keys.size; i++) {
    name = keys[i];

    if(level.bgb[name].var_56978ea557d90fe9 && isDefined(level.bgb[name].var_5d573c4e09b4515)) {
      var_66071b7285da1614 = [[level.bgb[name].var_5d573c4e09b4515]](perk, self, undefined);

      if(var_66071b7285da1614) {
        return var_66071b7285da1614;
      }
    }
  }

  foreach(player in level.activeplayers) {
    var_1d0011af59d73ab6 = player function_ae299ca378406354();

    foreach(name in var_1d0011af59d73ab6) {
      if(name != "none" && isDefined(level.bgb[name]) && isDefined(level.bgb[name].var_5d573c4e09b4515)) {
        var_66071b7285da1614 = [[level.bgb[name].var_5d573c4e09b4515]](perk, self, player);

        if(var_66071b7285da1614) {
          return var_66071b7285da1614;
        }
      }
    }
  }

  return var_66071b7285da1614;
}

function function_ed911cdbb38c6719(var_eb8fc40490886d0a, var_18484ecb85b885be) {
  if(getmatchrulesdata("zmData", "disableBGB")) {
    return 0;
  }

  var_1d0011af59d73ab6 = function_ae299ca378406354();
  keys = getarraykeys(level.bgb);

  for(i = 0; i < keys.size; i++) {
    var_66cc4d3d21a0ce0d = keys[i];

    if(arraycontains(var_1d0011af59d73ab6, var_66cc4d3d21a0ce0d)) {
      continue;
    }

    if(level.bgb[var_66cc4d3d21a0ce0d].var_a8bbdb86fcca80a2 && isDefined(level.bgb[var_66cc4d3d21a0ce0d].var_1aa4a0aa96095b74)) {
      var_c399aed39a055d5a = [[level.bgb[var_66cc4d3d21a0ce0d].var_1aa4a0aa96095b74]](var_eb8fc40490886d0a, var_18484ecb85b885be, 0);
    }
  }

  foreach(name in var_1d0011af59d73ab6) {
    if(name != "none" && isDefined(level.bgb[name]) && isDefined(level.bgb[name].var_1aa4a0aa96095b74)) {
      var_c399aed39a055d5a = [[level.bgb[name].var_1aa4a0aa96095b74]](var_eb8fc40490886d0a, var_18484ecb85b885be, 1);
    }
  }

  if(!isDefined(var_c399aed39a055d5a)) {
    var_c399aed39a055d5a = 0;
  }

  return var_c399aed39a055d5a;
}

function function_c1f3a463f59450e4() {
  keys = utility::array_randomize(getarraykeys(level.bgb));

  for(i = 0; i < keys.size; i++) {
    if(level.bgb[keys[i]].rarity != 1) {
      continue;
    }

    if(level.bgb[keys[i]].var_f3c4afaab82ad52c > 0) {
      continue;
    }

    return keys[i];
  }
}

function function_64fa2014af44a6ca(var_5a31aca7393bf0e7, var_f1049b8a723a44d5, var_ee74f5c08773dd01, var_9d750119fbee4b60) {
  utility::callsharedfunc(#"bgb", #"player_proximity_watcher", var_5a31aca7393bf0e7, var_f1049b8a723a44d5, var_ee74f5c08773dd01, var_9d750119fbee4b60);
}

function function_c697fa83a109543f(n_distance, var_de24f5a9128dc755, var_de24f2a9128dc0bc) {
  var_2afa01df46e453cb = n_distance * n_distance;
  var_e5f1ddc85fc8ab7a = distancesquared(var_de24f5a9128dc755.origin, var_de24f2a9128dc0bc.origin);

  if(var_e5f1ddc85fc8ab7a <= var_2afa01df46e453cb) {
    return true;
  }

  return false;
}

function function_fd3efb1da17fe667() {}

function function_8bc22ace10c93961() {
  utility::flag_clear("bgb_weapon_cycling");
}

function function_fbc51506a7149d0c() {
  utility::flag_set("bgb_weapon_cycling");
}

function function_716ca22c40cfb70f() {
  if(!utility::flag_exist("bgb_weapon_cycling")) {
    utility::flag_init("bgb_weapon_cycling");
  }

  utility::flag_set("bgb_weapon_cycling");
}

function function_45c138fd8539afbe() {
  utility::flag_wait("bgb_weapon_cycling");
}

function revive_and_return_perk_on_bgb_activation(perk) {
  self notify("revive_and_return_perk_on_bgb_activation" + perk);
  self endon("revive_and_return_perk_on_bgb_activation" + perk);
  self endon(#"disconnect");
  self endon(#"last_stand_bleedout");
  self waittill(#"player_revived", var_8d52b82dc48e7dab);

  if(self.var_a0b1f41aaeb1ce10 || isDefined(var_8d52b82dc48e7dab) && is_enabled("zm_bgb_near_death_experience") || isDefined(var_8d52b82dc48e7dab.bgb) && var_8d52b82dc48e7dab is_enabled("zm_bgb_near_death_experience")) {
    waitframe();
    thread zombie_perks::give_perk(perk, 0);
  }
}

function function_cc02815a6734823c() {
  self endon(#"death_or_disconnect");
  self.var_a0b1f41aaeb1ce10 = 1;
  self waittill(#"laststand_revived");
  waitframe();

  if(self.var_a0b1f41aaeb1ce10) {
    self notify(#"bgb_revive");
    self.var_a0b1f41aaeb1ce10 = undefined;
  }
}

function lerp_float(from, to, delta) {
  return from + delta * (to - from);
}

function on_round_end(params) {
  level notify(#"bgb_round_end");
}

function function_a55f38733486b25e(params) {
  if(params.var_957e9d25e3f9e03) {
    foreach(player in params.var_957e9d25e3f9e03) {
      if(isPlayer(player)) {
        player val::set("exfil_end", "allow_scripted_bgb_use", 0);
      }
    }

    return;
  }

  level.var_eeb6ebe322e71cd1 = 1;
}

function function_f6c20f50c45b4e6b(v_origin, str_powerup) {
  return utility::callsharedfunc(#"bgb", #"hash_56f7ba41e3b2f7b8", v_origin, str_powerup, 1);
}

function function_5e53a4c5e5a4250e(var_6462a99bea0ade20) {
  return utility::callsharedfunc(#"bgb", #"hash_8f6e526f4e3003f9", var_6462a99bea0ade20);
}

function function_9c71926abe552c83() {
  level endon(#"game_ended");

  while(true) {
    wait randomintrange(20, 60);
    slot = randomintrange(0, 3);
    self.var_b02f6e7abbbc8a84[slot] = utility::array_random(self.var_cde87e02d2e3970f);
    function_60937e6f9fe071c5(slot);
  }
}

function function_e63e41fec073642d(var_e97a4f4962bc3f25) {
  if(isDefined(self.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25])) {
    return true;
  }

  return false;
}

function function_c0286238eba807() {
  for(x = 3; x >= 1; x--) {
    if(!isDefined(self.var_b02f6e7abbbc8a84[x])) {
      return x;
    }
  }
}

function function_c068e36660508e7c(var_66cc4d3d21a0ce0d) {
  xuid = function_fffbd405b1911268(self getxuid());

  if(level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d] > 2) {
    function_4818e19472b65502(var_66cc4d3d21a0ce0d);
    level.var_60ef36d37839ce06[xuid][var_66cc4d3d21a0ce0d] = undefined;
    return;
  }

  if(!isDefined(level.bgb[var_66cc4d3d21a0ce0d].name)) {
    return;
  }

  for(x = 3; x >= 1; x--) {
    if(!isDefined(self.var_b02f6e7abbbc8a84[x])) {
      self.var_b02f6e7abbbc8a84[x] = var_66cc4d3d21a0ce0d;
      var_c2afe1a671205584 = getxhash(var_66cc4d3d21a0ce0d);
      index = level.gobblegums[var_c2afe1a671205584].index;

      if(!isDefined(index)) {
        self.var_b02f6e7abbbc8a84[x] = undefined;
        return;
      }

      self setclientomnvar(function_468266c28a9047cc(x), index);
      self setclientomnvar("ui_focused_gobblegum_slot_index", x);
      function_279d7169a70211bd(x);
      return;
    }
  }
}

function function_d9c0fbf34ae14706(var_e97a4f4962bc3f25, var_66cc4d3d21a0ce0d, var_b1c06955782a4193 = 1, var_5b9e64b65e1b5b74 = 0) {
  self.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25] = var_66cc4d3d21a0ce0d;
  var_c2afe1a671205584 = getxhash(var_66cc4d3d21a0ce0d);
  index = level.gobblegums[var_c2afe1a671205584].index;

  if(!isDefined(index)) {
    self.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25] = undefined;
    return;
  }

  self setclientomnvar(function_468266c28a9047cc(var_e97a4f4962bc3f25), index);
  self setclientomnvar("ui_focused_gobblegum_slot_index", var_e97a4f4962bc3f25);

  if(var_b1c06955782a4193) {
    function_279d7169a70211bd(var_e97a4f4962bc3f25);
  }

  if(var_5b9e64b65e1b5b74) {
    lootid = level.gobblegums[var_c2afe1a671205584].lootid;
    function_94dc417dd511cefa(lootid);
  }
}

function function_494d09a33a97fefb(var_66cc4d3d21a0ce0d) {
  for(x = 1; x <= 3; x++) {
    if(self.var_b02f6e7abbbc8a84[x] === var_66cc4d3d21a0ce0d) {
      return true;
    }
  }

  return false;
}

function function_ad853cdb036bfd57(var_66cc4d3d21a0ce0d) {
  for(x = 1; x <= 3; x++) {
    if(self.var_b02f6e7abbbc8a84[x] === var_66cc4d3d21a0ce0d) {
      return x;
    }
  }
}

function function_279d7169a70211bd(var_e97a4f4962bc3f25) {
  self setclientomnvar("ui_gobblegum_slot_acquired_notify", var_e97a4f4962bc3f25);
}

function function_94dc417dd511cefa(lootid) {
  self setclientomnvar("ui_gobblegum_splash", lootid);
  self setclientomnvar("ui_gobblegum_splash_notify", gettime());
}

function function_60937e6f9fe071c5(var_e97a4f4962bc3f25) {
  self endon(#"disconnect");
  self.var_f1dccd054c74a27e[var_e97a4f4962bc3f25] = 1;
  bgb = self.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25];

  if(function_a5d37b16547199e4(bgb, 1, var_e97a4f4962bc3f25)) {
    self notify("bgb_activation" + var_e97a4f4962bc3f25, bgb);
    self.var_94750b503029583c = 0;
    self notify(#"hash_3dad25c07d2f05d4");
    callback::callback("on_gobblegum_used", {
      #var_e97a4f4962bc3f25: var_e97a4f4962bc3f25, #name: bgb
    });
    function_b0af7e10a5498433("zm_gobblegum_activated", bgb, var_e97a4f4962bc3f25);
    function_2aa03eb41ea402cc(var_e97a4f4962bc3f25, bgb);
    wait 0.15;
    return;
  }

  self.var_f1dccd054c74a27e[var_e97a4f4962bc3f25] = 0;
}

function function_76185e3ffb3e8133(var_e97a4f4962bc3f25) {
  self.var_b02f6e7abbbc8a84[var_e97a4f4962bc3f25] = undefined;
  self setclientomnvar(function_468266c28a9047cc(var_e97a4f4962bc3f25), level.var_d530db481b62eed2);
}

function private function_468266c28a9047cc(var_e97a4f4962bc3f25) {
  switch (var_e97a4f4962bc3f25) {
    case 2:
      return "ui_gobblegum_slot_2";
    case 3:
      return "ui_gobblegum_slot_3";
    default:
      return "ui_gobblegum_slot_1";
  }
}

function function_bc8c83873f4039ba(var_e97a4f4962bc3f25) {
  var_6123eea429d6e467 = undefined;

  switch (var_e97a4f4962bc3f25) {
    case 1:
      var_6123eea429d6e467 = "ui_gobblegum_slot_in_use_percent_1";
      break;
    case 2:
      var_6123eea429d6e467 = "ui_gobblegum_slot_in_use_percent_2";
      break;
    case 3:
      var_6123eea429d6e467 = "ui_gobblegum_slot_in_use_percent_3";
      break;
  }

  return var_6123eea429d6e467;
}

function function_aa94462478309658(var_e97a4f4962bc3f25) {
  var_3bd60cc6edafb960 = undefined;

  switch (var_e97a4f4962bc3f25) {
    case 1:
      var_3bd60cc6edafb960 = "ui_gobblegum_slot_in_use_1";
      break;
    case 2:
      var_3bd60cc6edafb960 = "ui_gobblegum_slot_in_use_2";
      break;
    case 3:
      var_3bd60cc6edafb960 = "ui_gobblegum_slot_in_use_3";
      break;
  }

  return var_3bd60cc6edafb960;
}

function function_98f70e1140f279a2(str_name) {
  if(!isDefined(self.gobblegumsAmount)) {
    function_6d4f6cd2be3a684c();
  }

  var_c2afe1a671205584 = getxhash(str_name);

  foreach(var_d025f0a3f61f7f2a, n_count in self.gobblegumsAmount) {
    if(var_c2afe1a671205584 == var_d025f0a3f61f7f2a) {
      return n_count;
    }
  }

  return 0;
}

function private function_6d4f6cd2be3a684c() {
  if(isDefined(self.gobblegumsAmount)) {
    return;
  }

  self.gobblegumsAmount = [];

  for(x = 0; x < 60; x++) {
    var_af6a0f3d56e28d61 = self getplayerdata(level.loadoutsgroup, "gobblegumsAmount", x, "name");

    if(!isDefined(var_af6a0f3d56e28d61) || var_af6a0f3d56e28d61 == "") {
      continue;
    }

    n_count = self getplayerdata(level.loadoutsgroup, "gobblegumsAmount", x, "amount");

    if(n_count > 0) {
      self.gobblegumsAmount[var_af6a0f3d56e28d61] = n_count;
      println("<dev string:x5a2>" + self.name + "<dev string:x5ab>" + getxhashsourcename(var_af6a0f3d56e28d61) + "<dev string:x5b9>" + n_count + "<dev string:x5cc>");
    }
  }
}

function private function_cd90e15d5b0ebe77(params) {
  if(params.var_fcb998a8bdd57c94.size) {
    foreach(consume in params.var_fcb998a8bdd57c94) {
      function_c70812c5734a296d(consume.item_id, consume.count * -1);
    }
  }

  if(params.var_3986b2a4b47dd83d.size) {
    foreach(var_bc8fc08ce65fe8cc in params.var_3986b2a4b47dd83d) {
      function_c70812c5734a296d(var_bc8fc08ce65fe8cc.item_id, var_bc8fc08ce65fe8cc.count);
    }
  }
}

function private function_c70812c5734a296d(item_id, count) {
  if(isDefined(item_id) && isDefined(count) && count != 0) {
    var_af6a0f3d56e28d61 = loot::function_f54ecb89dfab8e8c(item_id);

    if(!isDefined(var_af6a0f3d56e28d61)) {
      msg = "Error: [PlayerAchievementCustomPushMessage] Failed to get gobblegum name from loot ID [" + item_id + "]. Failed to update gobblegum amount in game and record the gobblegum dlog.";
      logstring(msg);
      assertmsg(msg);
      return;
    }

    var_dff410a0e14f6926 = isxhash(var_af6a0f3d56e28d61) ? var_af6a0f3d56e28d61 : getxhash(var_af6a0f3d56e28d61);

    if(!isDefined(self.gobblegumsAmount[var_dff410a0e14f6926])) {
      self.gobblegumsAmount[var_dff410a0e14f6926] = 0;
    }

    self.gobblegumsAmount[var_dff410a0e14f6926] += count;
    callback::callback("gobblegum_changed", {
      #var_aa835dbce8ed5712: self.gobblegumsAmount[var_dff410a0e14f6926], #count: count, #item_id: item_id, #gobblegum: var_dff410a0e14f6926
    });

    str_name = isxhash(var_af6a0f3d56e28d61) ? getxhashsourcename(var_af6a0f3d56e28d61) : var_af6a0f3d56e28d61;
    println("<dev string:x5a2>" + self.name + "<dev string:x5ab>" + str_name + "<dev string:x5cf>" + count + "<dev string:x5cc>");
  }
}

function function_b0af7e10a5498433(splashname, bgb, var_e97a4f4962bc3f25) {
  if(isDefined(level.gobblegums)) {
    index = level.gobblegums[getxhash(bgb)].index;

    if(index != level.var_d530db481b62eed2) {
      foreach(player in level.players) {
        player thread hud_message::showsplash(splashname, index, self);
      }

      self setclientomnvar("ui_gobblegum_slot_activated_notify", var_e97a4f4962bc3f25);
    }
  }
}

function function_9a379c43e82c78cd(splashname = "zm_bgb_restricted_removed") {
  if(!level.var_85c21b354abbcadd) {
    return;
  }

  foreach(player in level.players) {
    player thread hud_message::showsplash(splashname);
  }
}