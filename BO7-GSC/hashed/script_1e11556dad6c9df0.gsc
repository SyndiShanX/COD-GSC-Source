/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e11556dad6c9df0.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_354b7d73ef5d4ead;
#using scripts\mp\loot\common_kiosk.gsc;
#using script_3c8ea7f78632414c;
#using scripts\mp\music_br.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_62f2f17deb39ce40;
#using script_74530594ba110aa8;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\ui;
#using scripts\common\utility;
#using scripts\mp\gamelogic;
#using scripts\mp\hud_message;
#using scripts\mp\hud_util;
#using scripts\mp\loot\common_item;
#using scripts\mp\poi;

#namespace namespace_70c4296a886e21fb;

function private autoexec main() {
  if(getdvarint(@ "hash_1e394b7a0baecf06", 0)) {
    function_1a53dad9009e4810();
    return;
  }

  utility::registersharedfunc(#"hash_da46e3937970eaef", #"hash_ca8e3ea9749d04d2", &function_67dabcf7451cc01e);
}

function function_67dabcf7451cc01e() {
  if(self.varianttag == "black_market_recon") {
    return false;
  }

  return true;
}

function function_1a53dad9009e4810() {
  setDvar(@ "hash_857a007fa5beea3f", 1);
  setDvar(@ "hash_f17a96e9014e216", 250);
  ui::lui_registercallback("br_black_market_kiosk", &function_c17e6856aed46e51);
  utility::registersharedfunc(#"hash_da46e3937970eaef", #"setup_black_market_dom_point", &function_8418b61ad3b319ae);
  function_f7bf9c1231267bb6();
  level._effect["black_market_nuke_explosion"] = loadfxasset("vfx_saw_br_gameplay_daisy_radiation_zone_nuke_01");

  if(!isDefined(level.var_a91372bf2ae4d5a7)) {
    level.var_a91372bf2ae4d5a7 = getxhash(level game_utility::getbasegametype());
  }

  init_vo();
  level callback::add(#"player_item_pickup", &on_item_pickup);
  level callback::add(#"hash_de2a1126daab1985", &function_e90e8fcdf6edc4b8);
  level thread function_2597cb7fcb304b82();

  debug_init();
}

function function_e98a42ce1084203f(player) {
  if(!level.var_ab06be8f65123f71.var_a2607957386432f7) {
    common_kiosk::function_b1b75e4a51094d62(common_kiosk::function_9d041619b6fccf18("saw_sm_island_shadowlink_t1"));
    common_kiosk::function_b1b75e4a51094d62(common_kiosk::function_9d041619b6fccf18("saw_sm_island_shadowlink_t2"));
    common_kiosk::function_b1b75e4a51094d62(common_kiosk::function_9d041619b6fccf18("saw_sm_island_shadowlink_t3"));
    init_activities();
    level.var_ab06be8f65123f71.var_a2607957386432f7 = 1;
  }

  team = teams::getteamdata(player.team, "players");

  if(isDefined(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[player.team])) {
    return;
  }

  foreach(teammate in team) {
    teammate setclientomnvar("ui_buy_station_global_enabled", 1);
    teammate setclientomnvar("ui_black_market_tier", 1);
    teammate.index = level.var_ab06be8f65123f71.kioskindex;
    teammate.overrideindex = common_kiosk::function_9d041619b6fccf18("saw_sm_island_shadowlink_t1");

    if(!teammate callback::exists(#"hash_2c631dc23e0ee99b", &function_9f1cb37b09388eaf)) {
      teammate callback::add(#"hash_2c631dc23e0ee99b", &function_9f1cb37b09388eaf);
    }

    if(!teammate callback::exists(#"hash_8daeabb90e45c6bc", &function_91d1ef0e8a7cb47)) {
      teammate callback::add(#"hash_8daeabb90e45c6bc", &function_91d1ef0e8a7cb47);
    }

    if(teammate playerads() == 0) {
      teammate weapon_utility::giveandfireoffhandreliable(makeweapon("ks_gesture_shadowlink_sat_wz"), undefined);
    }

    teammate dlog_recordplayerevent("dlog_event_br_shadowlink_acquired", ["time_from_match_start_ms", gettime()]);
  }

  level.var_ab06be8f65123f71.var_ecea9a714729f7e2[player.team] = 1;
  level.var_ab06be8f65123f71.var_6c70feef73807c5e[player.team] = level.var_ab06be8f65123f71.kioskindex;
  level.var_ab06be8f65123f71.TeamObjectives[player.team] = [];
  level.var_ab06be8f65123f71.var_603ef34f57ab1318[player.team] = [];
  level.var_ab06be8f65123f71.var_b5bbd449f3715bb1[player.team] = [];
  level.var_ab06be8f65123f71.kioskindex++;
  function_d0ce10fed55911e2(player.team, "Gained access to black market.");
}

function private function_9f1cb37b09388eaf(params) {
  switch (params.itemdata.ref) {
    case #"hash_9e3716fdd37732ac":
      function_9cb58a86a350723c(level.var_ab06be8f65123f71.var_b9ca7ed059dcda9d.hitlistactivitylist, 3, 300, 1);

      foreach(teammate in teams::getteamdata(self.team, "players")) {
        teammate dlog_recordplayerevent("dlog_event_br_shadowlink_hitlist_started", ["tier", 1, "time_from_match_start_ms", gettime()]);
      }

      function_a6e814bae308291a(self, "Purchased hitlist tier 1.");
      break;
    case #"hash_9e3719fdd3773765":
      function_9cb58a86a350723c(level.var_ab06be8f65123f71.var_b9ca7bd059dcd404.hitlistactivitylist, 2, 420, 2);

      foreach(teammate in teams::getteamdata(self.team, "players")) {
        teammate dlog_recordplayerevent("dlog_event_br_shadowlink_hitlist_started", ["tier", 2, "time_from_match_start_ms", gettime()]);
      }

      function_a6e814bae308291a(self, "Purchased hitlist tier 2.");
      break;
    case #"hash_faf9d2753c8134bb":
      thread function_dcbf9ec353719ee2();
      break;
  }
}

function private function_91d1ef0e8a7cb47(params) {
  if(isDefined(params.kiosk.overrideindex) && isDefined(params.kiosk.team)) {
    if(params.kiosk.overrideindex == function_904c2d5d738a9585(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[params.kiosk.team])) {
      if(params.itemdata.ref == "wz_consumable_self_revive_advanced") {
        self setclientomnvar("ui_self_revive_advanced_acquired", 1);
      }

      self dlog_recordplayerevent("dlog_event_br_shadowlink_item_purchased", ["item_purchased", params.itemdata.entryref, "cost", params.cost, "time_from_match_start_ms", gettime()]);
      function_a6e814bae308291a(self, "Player purchased " + string(params.itemdata.entryref) + " from Tier " + string(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[self.team]) + " black market.");
    }
  }
}

function private function_f7bf9c1231267bb6() {
  level.var_ab06be8f65123f71 = spawnStruct();

  if(!isDefined(level.var_ab06be8f65123f71.var_ecea9a714729f7e2)) {
    level.var_ab06be8f65123f71.var_ecea9a714729f7e2 = [];
  }

  if(!isDefined(level.var_ab06be8f65123f71.var_6c70feef73807c5e)) {
    level.var_ab06be8f65123f71.var_6c70feef73807c5e = [];
  }

  if(!isDefined(level.var_ab06be8f65123f71.TeamObjectives)) {
    level.var_ab06be8f65123f71.TeamObjectives = [];
  }

  if(!isDefined(level.var_ab06be8f65123f71.var_603ef34f57ab1318)) {
    level.var_ab06be8f65123f71.var_603ef34f57ab1318 = [];
  }

  level.var_ab06be8f65123f71.kioskindex = 900;
  level.var_ab06be8f65123f71.var_b9ca7ed059dcda9d = getscriptbundle("hitlistactivitylist" + ":" + "hitlistactivities_t1");
  level.var_ab06be8f65123f71.var_b9ca7bd059dcd404 = getscriptbundle("hitlistactivitylist" + ":" + "hitlistactivities_t2");
  level.var_ab06be8f65123f71.var_a2607957386432f7 = 0;
  level.var_ab06be8f65123f71.var_5ca087daf5b05e49 = [];
  level.var_ab06be8f65123f71.activitylist = [];
  level.var_ab06be8f65123f71.var_d1c27291e22160d2 = [];
  level.var_ab06be8f65123f71.var_5f0a261bdae1f6e6 = [];

  if(!getdvarint(@ "hash_ff633d2e0bc7c34d", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_kills"] = "black_market_kills_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_kills"] = "wz_sat_activity_black_market_kills";
  }

  if(!getdvarint(@ "hash_9fba8c3764c10871", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_cash"] = "black_market_cash_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_cash"] = "wz_sat_activity_black_market_cash";
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_cash_t2"] = "black_market_cash_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_cash_t2"] = "wz_sat_activity_black_market_cash_t2";
    level.var_ab06be8f65123f71.var_d1c27291e22160d2["black_market_cash"] = "black_market_cash_t2";
  }

  if(!getdvarint(@ "hash_64b68ea0b1734701", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_caches"] = "black_market_caches_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_caches"] = "wz_sat_activity_black_market_caches";
  }

  if(!getdvarint(@ "hash_5e4c7aaed3f1c8a2", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_mark_targets"] = "black_market_mark_targets_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_mark_targets"] = "wz_sat_activity_black_market_mark_targets";
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_mark_targets_t2"] = "black_market_mark_targets_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_mark_targets_t2"] = "wz_sat_activity_black_market_mark_targets_t2";
    level.var_ab06be8f65123f71.var_d1c27291e22160d2["black_market_mark_targets"] = "black_market_mark_targets_t2";
  }

  if(!getdvarint(@ "hash_b52008cdf9519943", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_contracts"] = "black_market_contracts_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_contracts"] = "wz_sat_activity_black_market_contracts";
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_contracts_t2"] = "black_market_contracts_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_contracts_t2"] = "wz_sat_activity_black_market_contracts_t2";
    level.var_ab06be8f65123f71.var_d1c27291e22160d2["black_market_contracts"] = "black_market_contracts_t2";
  }

  if(!getdvarint(@ "hash_adfbe3ae23200bce", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_deposit"] = "black_market_deposit_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_deposit"] = "wz_sat_activity_black_market_deposit";
  }

  if(!getdvarint(@ "hash_e55c665fe37fcc08", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_kills_execution_t2"] = "black_market_kills_execution_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_kills_execution_t2"] = "wz_sat_activity_black_market_kills_execution_t2";
    level.var_ab06be8f65123f71.var_5f0a261bdae1f6e6["black_market_kills_execution_t2"] = "black_market_kills_melee_t2";
  }

  if(!getdvarint(@ "hash_108f3036378c09b8", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_kills_handcannon_t2"] = "black_market_kills_handcannon_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_kills_handcannon_t2"] = "wz_sat_activity_black_market_kills_handcannon_t2";
  }

  if(!getdvarint(@ "hash_81e9ad566930edce", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_kills_melee_t2"] = "black_market_kills_melee_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_kills_melee_t2"] = "wz_sat_activity_black_market_kills_melee_t2";
    level.var_ab06be8f65123f71.var_5f0a261bdae1f6e6["black_market_kills_melee_t2"] = "black_market_kills_execution_t2";
  }

  if(!getdvarint(@ "hash_8e7c93fd5a146dc9", 0)) {
    level.var_ab06be8f65123f71.var_5ca087daf5b05e49["black_market_kills_explosive_t2"] = "black_market_kills_explosive_complete";
    level.var_ab06be8f65123f71.activitylist["black_market_kills_explosive_t2"] = "wz_sat_activity_black_market_kills_explosive_t2";
  }
}

function private init_activities() {
  foreach(variant in getarraykeys(level.var_ab06be8f65123f71.var_5ca087daf5b05e49)) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(level.var_ab06be8f65123f71.activitylist[variant], variant);
  }
}

function private init_vo() {
  game["dialog"]["black_market_hitlist_start"] = "mpsh_bmde_bmhl";
  game["dialog"]["black_market_hitlist_fail"] = "mpsh_bmde_bmhf";
  game["dialog"]["black_market_hitlist_success"] = "mpsh_bmde_bmhs";
  game["dialog"]["black_market_item_pickup"] = "mpsh_bmde_bmls";
}

function private function_9cb58a86a350723c(var_947629bd08afc33e, objectivecount, duration, tier) {
  function_f544cd21e2c401c8(self.team);
  activities = [];

  foreach(index, objective in var_947629bd08afc33e) {
    if(!isDefined(level.var_ab06be8f65123f71.var_5ca087daf5b05e49[objective.variant])) {
      continue;
    }

    if(tier == 2 && function_f02c63b99c9614c9(level.var_ab06be8f65123f71.var_d1c27291e22160d2, objective.variant)) {
      continue;
    }

    activities[index] = objective;
    activities[index].listindex = index;
  }

  foreach(var_912997ed1f2589d5 in level.var_ab06be8f65123f71.var_603ef34f57ab1318[self.team]) {
    foreach(activity in activities) {
      if(var_912997ed1f2589d5.varianttag == activity.variant) {
        activities = arrayremove(activities, activity);
        break;
      }
    }
  }

  if(tier == 1) {
    level.var_ab06be8f65123f71.var_b5bbd449f3715bb1[self.team] = [];
  }

  var_fa3c7acdb3992e66 = [];
  var_1bdf3db0d54ddd73 = 0;
  var_66bb0001cfdcca3b = arrayrandomize(activities);

  foreach(objective in var_66bb0001cfdcca3b) {
    callback = level.var_ab06be8f65123f71.var_5ca087daf5b05e49[objective.variant];

    if(!isDefined(callback)) {
      continue;
    }

    if(arraycontains(var_fa3c7acdb3992e66, objective.variant)) {
      continue;
    }

    if(isDefined(level.var_ab06be8f65123f71.var_5f0a261bdae1f6e6[objective.variant])) {
      var_fa3c7acdb3992e66 = arraycombineunique(var_fa3c7acdb3992e66, [level.var_ab06be8f65123f71.var_5f0a261bdae1f6e6[objective.variant]]);
    }

    if(tier == 1 && isDefined(level.var_ab06be8f65123f71.var_d1c27291e22160d2[objective.variant])) {
      if(level.var_ab06be8f65123f71.var_b5bbd449f3715bb1[self.team].size >= level.var_ab06be8f65123f71.var_d1c27291e22160d2.size - 1) {
        continue;
      }

      level.var_ab06be8f65123f71.var_b5bbd449f3715bb1[self.team][level.var_ab06be8f65123f71.var_b5bbd449f3715bb1[self.team].size] = objective.variant;
    }

    activity = function_387ed7d0fa84d633(objective.variant, callback, var_1bdf3db0d54ddd73, objective.listindex);

    if(isDefined(activity) && isDefined(activity.var_e31e2f92f674112e)) {
      level.var_ab06be8f65123f71.TeamObjectives[self.team] = arrayremove(level.var_ab06be8f65123f71.TeamObjectives[self.team], activity);
      level.var_ab06be8f65123f71.var_603ef34f57ab1318[self.team][level.var_ab06be8f65123f71.var_603ef34f57ab1318[self.team].size] = activity;
      function_d0ce10fed55911e2(self.team, "Failed to start objective " + string(activity.varianttag) + ".");
      continue;
    }

    foreach(player in teams::getteamdata(self.team, "players")) {
      player dlog_recordplayerevent("dlog_event_br_shadowlink_objective_started", ["objective_name", activity.varianttag, "time_from_match_start_ms", gettime()]);
    }

    function_d0ce10fed55911e2(self.team, "Given objective " + string(activity.varianttag) + ".");
    var_1bdf3db0d54ddd73++;

    if(var_1bdf3db0d54ddd73 >= objectivecount) {
      if(tier == 2) {
        function_8dc086a910655543(var_1bdf3db0d54ddd73);
      }

      level thread function_f5740edf7dd9131(self.team, duration);
      level thread br_public::brleaderdialogteam("black_market_hitlist_start", self.team, 1, 0.5, undefined, "dx_br_brsa_", undefined, 1);
      return;
    }
  }

  assertmsg("<dev string:x24>");
  function_d0ce10fed55911e2(self.team, "Failed to give 3 valid objectives.");
  level thread function_f5740edf7dd9131(self.team, duration);
  level thread br_public::brleaderdialogteam("black_market_hitlist_start", self.team, 1, 0.5, undefined, "dx_br_brsa_", undefined, 1);
}

function private function_387ed7d0fa84d633(activityvariant, var_22a9c219c2481d20, var_1bdf3db0d54ddd73, activityindex) {
  team = teams::getteamdata(self.team, "players");
  properties = namespace_9085ae059032a84f::function_9129cd8075c85c09(namespace_9085ae059032a84f::getactivitydefinition(activityvariant));
  var_867fe3815fd7afc3 = activity_instance_common::createactivityinstance(properties.activitytype, activityvariant);
  activity_participation::function_fb0ec90aaf6d4c61(var_867fe3815fd7afc3, team);
  var_867fe3815fd7afc3.team = self.team;
  var_867fe3815fd7afc3.objectiveindex = activityindex;
  var_867fe3815fd7afc3.var_f118922d6f1d1e00 = var_1bdf3db0d54ddd73 + 1;
  var_867fe3815fd7afc3.var_22a9c219c2481d20 = var_22a9c219c2481d20;
  activity_instance_common::function_852865f5a195559f(var_867fe3815fd7afc3);

  if(!level callback::exists(var_22a9c219c2481d20, &on_objective_complete)) {
    level callback::add(var_22a9c219c2481d20, &on_objective_complete);
  }

  level.var_ab06be8f65123f71.TeamObjectives[self.team][level.var_ab06be8f65123f71.TeamObjectives[self.team].size] = var_867fe3815fd7afc3;
  return var_867fe3815fd7afc3;
}

function private function_8dc086a910655543(var_1bdf3db0d54ddd73) {
  var_7d0c29c314634c78 = [];

  foreach(var_17beda621d3a35cc, var_17bedd621d3a3c65 in level.var_ab06be8f65123f71.var_d1c27291e22160d2) {
    if(!arraycontains(level.var_ab06be8f65123f71.var_b5bbd449f3715bb1[self.team], var_17beda621d3a35cc)) {
      var_7d0c29c314634c78[var_7d0c29c314634c78.size] = var_17bedd621d3a3c65;
    }
  }

  if(var_7d0c29c314634c78.size == 0) {
    return;
  }

  var_f32b2e445d0d23b6 = utility::array_random(var_7d0c29c314634c78);
  callback = level.var_ab06be8f65123f71.var_5ca087daf5b05e49[var_f32b2e445d0d23b6];

  if(!isDefined(callback)) {
    return;
  }

  listindex = -1;

  foreach(index, objective in level.var_ab06be8f65123f71.var_b9ca7bd059dcd404.hitlistactivitylist) {
    if(objective.variant == var_f32b2e445d0d23b6) {
      listindex = index;
      break;
    }
  }

  activity = function_387ed7d0fa84d633(var_f32b2e445d0d23b6, callback, var_1bdf3db0d54ddd73, listindex);

  foreach(player in teams::getteamdata(self.team, "players")) {
    player dlog_recordplayerevent("dlog_event_br_shadowlink_objective_started", ["objective_name", activity.varianttag, "time_from_match_start_ms", gettime()]);
  }

  function_d0ce10fed55911e2(self.team, "Given objective " + string(activity.varianttag) + ".");
}

function private function_904c2d5d738a9585(tier) {
  switch (tier) {
    case 1:
      return common_kiosk::function_9d041619b6fccf18("saw_sm_island_shadowlink_t1");
    case 2:
      return common_kiosk::function_9d041619b6fccf18("saw_sm_island_shadowlink_t2");
    case 3:
      return common_kiosk::function_9d041619b6fccf18("saw_sm_island_shadowlink_t3");
  }
}

function function_c17e6856aed46e51(value) {
  if(value > 0) {
    thread common_kiosk::_runpurchasemenu(self);

    if(level.var_ab06be8f65123f71.TeamObjectives[self.team].size > 0) {
      self setclientomnvar("ui_hit_list_active", 1);
    }
  }
}

function on_item_pickup(params) {
  if(params.itembundle.ref == "wz_consumable_quest_black_market") {
    function_e98a42ce1084203f(params.player);
    level thread br_public::brleaderdialogteam("black_market_item_pickup", params.player.team, 1, 0.5, undefined, "dx_br_brsa_", undefined, 1);
  }
}

function function_e90e8fcdf6edc4b8(params) {
  if(params.contract.varianttag == "black_market_recon") {
    function_e98a42ce1084203f(params.players[0]);
    level.var_ab06be8f65123f71.var_a331f8bef65610b3 = arrayremove(level.var_ab06be8f65123f71.var_a331f8bef65610b3, self.var_b25418214626adee);
  }
}

function on_objective_complete(params) {
  if(level.var_ab06be8f65123f71.TeamObjectives[params.team]) {
    level.var_ab06be8f65123f71.TeamObjectives[params.team] = arrayremove(level.var_ab06be8f65123f71.TeamObjectives[params.team], params.activity);
    team = teams::getteamdata(params.team, "players");

    foreach(teammate in team) {
      teammate thread points::doscoreevent(#"hash_385e36e9ab31811c");
      teammate playsoundevent("uin_br_black_maket_obj_complete");
      teammate dlog_recordplayerevent("dlog_event_br_shadowlink_objective_completed", ["objective_name", params.activity.varianttag, "success", 1, "time_from_match_start_ms", gettime()]);
    }

    function_d0ce10fed55911e2(params.team, string(params.activity.varianttag) + " objective complete");

    if(level.var_ab06be8f65123f71.TeamObjectives[params.team].size == 0) {
      level.var_ab06be8f65123f71.var_ecea9a714729f7e2[params.team]++;

      foreach(teammate in team) {
        teammate thread points::doscoreevent(#"hash_f5bdc5edea9f18a2");
        teammate playsoundevent("uin_br_black_maket_hitlist_complete");
        teammate thread hud_message::showsplash("hit_list_success", undefined, undefined, undefined, undefined, "splash_list_br_black_market");
        teammate.overrideindex = function_904c2d5d738a9585(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[params.team]);
        teammate setclientomnvar("ui_hit_list_timer", 0);
        teammate setclientomnvar("ui_black_market_tier", level.var_ab06be8f65123f71.var_ecea9a714729f7e2[params.team]);
        teammate thread function_8e6982b6b4f62505();
        teammate dlog_recordplayerevent("dlog_event_br_shadowlink_hitlist_completed", ["tier", level.var_ab06be8f65123f71.var_ecea9a714729f7e2[params.team], "success", 1, "time_from_match_start_ms", gettime()]);
      }

      level notify("stop_hitlist_timer_" + params.team);
      level thread br_public::brleaderdialogteam("black_market_hitlist_success", params.team, 1, 2, undefined, "dx_br_brsa_", undefined, 1);
      function_d0ce10fed55911e2(params.team, "Hit list complete. Team is now tier " + string(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[params.team]));

      if(getdvarint(@ "hash_f742c29832022740", 1)) {
        function_9a8915f0d7342749(params.team);
      }
    }
  }
}

function function_2597cb7fcb304b82() {
  utility::flag_wait("create_script_initialized");
  level.var_ab06be8f65123f71.var_9806c23721298384 = [];
  level.var_ab06be8f65123f71.var_a331f8bef65610b3 = [];
  var_4499bd59f652cd8f = utility::getStructArray("intel_upload_station", "targetname");

  foreach(uploadstruct in var_4499bd59f652cd8f) {
    if(uploadstruct.script_noteworthy == "shadowlink") {
      level.var_ab06be8f65123f71.var_9806c23721298384[level.var_ab06be8f65123f71.var_9806c23721298384.size] = uploadstruct;
    }
  }
}

function function_8418b61ad3b319ae(var_ca369031b554da2f) {
  availablenodes = [];

  foreach(node in level.var_ab06be8f65123f71.var_9806c23721298384) {
    if(!arraycontains(level.var_ab06be8f65123f71.var_a331f8bef65610b3, node)) {
      availablenodes[availablenodes.size] = node;
    }
  }

  node = namespace_b1cf6bc97b7960f3::function_8aabe8488ceb5c2f(self.var_1103806baee402d5, self.var_332f929de1894b2b, availablenodes);

  if(!isDefined(node)) {
    assertmsg("<dev string:x6b>");
    return;
  }

  v_origin = getgroundposition(node.origin, 1);
  var_2a21be5f74f73c3d = node.angles ?? (0, 0, 0);
  node.angles = var_2a21be5f74f73c3d;
  payload = [#"teamselect", var_ca369031b554da2f.team];

  if(!isDefined(self.domflag)) {
    self.domflag = spawnscriptable(self.var_332f929de1894b2b.domscriptable, v_origin, var_2a21be5f74f73c3d, undefined, payload);
  }

  self.domflag.script_poi = poi::poi_findpoioriginisin(node.origin, 1);
  domradius = int(node.radius) ?? 168;
  self.domflag.trigger = spawn("trigger_radius", node.origin, 0, int(domradius), self.var_332f929de1894b2b.var_1e35088397af1053);
  self.domflag.radius = domradius;
  self.domflag.trigger utility::trigger_on();
  self.domflag.playersintrigger = [];
  self.domflag.activity_instance = self;
  self.domflag.task = self;
  node.setup = 1;
  node.domflag = self.domflag;
  self.domflag.node = node;

  foreach(player in level.players) {
    self.domflag disablescriptableplayeruse(player);
  }

  self.domflag thread namespace_b52a40a0de3ec90a::domflag_watchtrigger();
  self.var_b25418214626adee = node;
  level.var_ab06be8f65123f71.var_a331f8bef65610b3[level.var_ab06be8f65123f71.var_a331f8bef65610b3.size] = node;
}

function function_ddf1721f0c3ff96d(var_f118922d6f1d1e00, objectiveindex, currentprogress, maxprogress, var_2516b6d6589de6b7) {
  foreach(player in teams::getteamdata(self.team, "players")) {
    player setclientomnvar("ui_hit_list_obj_id_" + var_f118922d6f1d1e00, objectiveindex);
    player setclientomnvar("ui_hit_list_obj_progress_" + var_f118922d6f1d1e00, currentprogress);
    player setclientomnvar("ui_hit_list_obj_max_progress_" + var_f118922d6f1d1e00, maxprogress);

    if(isDefined(var_2516b6d6589de6b7)) {
      player setclientomnvar("ui_hit_list_obj_desc_data_index_" + var_f118922d6f1d1e00, var_2516b6d6589de6b7);
    }
  }
}

function function_f544cd21e2c401c8(team) {
  foreach(player in teams::getteamdata(team, "players")) {
    for(var_f118922d6f1d1e00 = 1; var_f118922d6f1d1e00 <= 3; var_f118922d6f1d1e00++) {
      player setclientomnvar("ui_hit_list_obj_id_" + var_f118922d6f1d1e00, -1);
      player setclientomnvar("ui_hit_list_obj_progress_" + var_f118922d6f1d1e00, -1);
      player setclientomnvar("ui_hit_list_obj_max_progress_" + var_f118922d6f1d1e00, -1);
      player setclientomnvar("ui_hit_list_obj_desc_data_index_" + var_f118922d6f1d1e00, -1);
    }
  }
}

function function_538557e757f948f0(var_f118922d6f1d1e00, currentprogress) {
  if(!isDefined(var_f118922d6f1d1e00) && !isDefined(currentprogress)) {
    return;
  }

  foreach(player in teams::getteamdata(self.team, "players")) {
    player setclientomnvar("ui_hit_list_obj_progress_" + var_f118922d6f1d1e00, currentprogress);
    player playsoundevent("saw_black_market_ui_hitlist_tick");
  }
}

function function_8e6982b6b4f62505() {
  wait 3;
  self setclientomnvar("ui_hit_list_active", 0);
}

function function_f5740edf7dd9131(team, duration) {
  level endon(#"game_ended");
  level endon(#"disconnect");
  level endon("stop_hitlist_timer_" + team);
  starttime = gettime();

  foreach(player in teams::getteamdata(team, "players")) {
    player setclientomnvar("ui_hit_list_active", 1);
    player setclientomnvar("ui_hit_list_timer", duration * 1000 + starttime);
    player thread hud_message::showsplash("hit_list_started", undefined, undefined, undefined, undefined, "splash_list_br_black_market");
  }

  wait duration;
  function_2c2e771a62d9a3cc(team);
}

function function_2c2e771a62d9a3cc(team) {
  teammates = teams::getteamdata(team, "players");
  level thread br_public::brleaderdialogteam("black_market_hitlist_fail", team, 1, 2, undefined, "dx_br_brsa_", undefined, 1);

  foreach(teammate in teammates) {
    teammate setclientomnvar("ui_hit_list_timer", 0);
    teammate setclientomnvar("ui_hit_list_active", 0);
    teammate thread hud_message::showsplash("hit_list_failed", undefined, undefined, undefined, undefined, "splash_list_br_black_market");
    teammate dlog_recordplayerevent("dlog_event_br_shadowlink_hitlist_completed", ["tier", level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team], "success", 0, "time_from_match_start_ms", gettime()]);
  }

  var_100ebc075bdd7a78 = level.var_ab06be8f65123f71.TeamObjectives[team];

  foreach(objective in var_100ebc075bdd7a78) {
    activity_instance_common::endactivity(objective, 0);
    level.var_ab06be8f65123f71.TeamObjectives[team] = arrayremove(level.var_ab06be8f65123f71.TeamObjectives[team], objective);
  }

  function_f9dcb00da5756876(team);
  level notify("stop_hitlist_timer_" + team);
  function_d0ce10fed55911e2(team, "Hitlist tier " + string(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]) + " failed.");
}

function function_f9dcb00da5756876(team) {
  teammates = teams::getteamdata(team, "players");

  if(teammates.size == 0) {
    return;
  }

  kiosk = teammates[0];
  itemstock = level.var_7fb7160d09d1ef50[kiosk.index].stock;
  var_dc86cc9fb0bd3bc9 = getarraykeys(itemstock);

  if(arraycontains(var_dc86cc9fb0bd3bc9, "saw_sm_island_shadowlink_hitlist_1")) {
    itemstock["saw_sm_island_shadowlink_hitlist_1"] = 1;
    return;
  }

  if(arraycontains(var_dc86cc9fb0bd3bc9, "saw_sm_island_shadowlink_hitlist_2")) {
    itemstock["saw_sm_island_shadowlink_hitlist_2"] = 1;
    return;
  }
}

function function_9a8915f0d7342749(team) {
  teammates = teams::getteamdata(team, "players");

  foreach(teammate in teammates) {
    if(!isDefined(teammate.firesaleforplayers)) {
      teammate.firesaleforplayers = [teammate];
    }

    if(!arraycontains(teammate.firesaleforplayers, teammate)) {
      teammate.firesaleforplayers[teammate.firesaleforplayers.size] = teammate;
    }

    if(teammate.common_kiosk == teammate) {
      namespace_c1eb57f703cec4be::function_8c37d124818e1233(teammate, "black_market");
    }
  }
}

function private function_dcbf9ec353719ee2() {
  level endon(#"game_ended");
  level endon(#"disconnect");
  points::doscoreevent(#"ss_nuke_deployed");
  var_54a3cc7eee03047e = 10;
  setomnvar("ui_nuke_timer_type", 0);
  setomnvar("ui_nuke_countdown_active", 1);
  setomnvar("ui_nuke_player_id", self getentitynumber());
  level thread function_eccdf38a6677d307(var_54a3cc7eee03047e);
  level thread function_431e3311dc37ae00(var_54a3cc7eee03047e);
  wait 9;
  level thread function_c895a95332827754((-13980, 14097, 6000), (-201, -7966, 44));
  wait 3;
  level thread nuke_deathblur();
  wait 2;
  nuke_explosion((-201, -7966, 44));
  wait 3;
  level thread function_cf31c9e72de21e97();
  wait 0.3;
  level thread nuke_death(self);
  wait 3;
  level thread function_982fb2743014a601(self);
}

function function_eccdf38a6677d307(traveltime) {
  level endon(#"game_ended");
  level endon(#"disconnect");
  level endon(#"nuke_cancelled");
  level endon(#"nuke_death");
  var_d83f0fd6ab64c192 = int(traveltime * 1000 + gettime());
  setomnvar("ui_nuke_end_milliseconds", var_d83f0fd6ab64c192);
  level waittill(#"host_migration_begin");
  timepassed = 0;

  if(utility::issharedfuncdefined(#"nuke", #"hash_606343dbc5c2ee8a")) {
    timepassed = [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]]();
  }

  if(timepassed > 0) {
    setomnvar("ui_nuke_end_milliseconds", var_d83f0fd6ab64c192 + timepassed);
  }
}

function private function_431e3311dc37ae00(delay) {
  level endon(#"nuke_cancelled");

  if(delay > 0) {
    wait delay;
  }

  function_fbd83ac3c8000c91();
}

function function_fbd83ac3c8000c91() {
  setomnvar("ui_nuke_countdown_active", -1);
}

function function_c895a95332827754(var_2801f7da37580e7e, baseexplosionpoint) {
  level endon(#"game_ended");
  dronemodel = "veh9_mil_air_large_drone_mp";
  drone = spawn("script_model", var_2801f7da37580e7e);
  drone setModel(dronemodel);
  drone setCanDamage(0);
  drone.angles = vectortoangles((baseexplosionpoint[0], baseexplosionpoint[1], 0) - (var_2801f7da37580e7e[0], var_2801f7da37580e7e[1], 0));
  drone setscriptablepartstate(#"engine", #"on", 0);
  drone moveTo(baseexplosionpoint + (0, 0, var_2801f7da37580e7e[2]) + anglesToForward(drone.angles) * 120000, 20);
}

function nuke_explosion(where) {
  playfxanydistance(utility::getfx("black_market_nuke_explosion"), where);
  earthquake(0.8, 5, where, 150000);
}

function nuke_deathblur() {
  foreach(character in level.characters) {
    if(isPlayer(character)) {
      if(player::isreallyalive(character)) {
        character visionsetnakedforplayer("nuke_deathblur", 4);
      }
    }
  }
}

function nuke_vision() {
  visionsetnaked("nuke_global_flash", 0.05);
  setDvar(@ "hash_d18838f3e4b65d16", 0);

  if(utility::issharedfuncdefined(#"nuke", #"hash_f4ef4debbc3f9f35")) {
    [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]](0.5);
  }

  level thread function_5c04b3eec5073e8e(1, 2);
  level waittill(#"nuke_death");
  wait 1;

  if(!level.var_4389235061115e3a) {
    foreach(player in level.players) {
      if(!isDefined(player)) {
        continue;
      }

      player setclientomnvar("ui_world_fade", 1);
      level thread game_utility::fadetoblackforplayer(player, 0, 0.25);
    }
  }

  level.nukeinfo.visioninprogress = 0;
}

function function_5c04b3eec5073e8e(var_d174c51744023a2f, var_f1056821009d3dce) {
  if(utility::issharedfuncdefined(#"nuke", #"hash_f4ef4debbc3f9f35")) {
    [[utility::getsharedfunc(#"nuke", #"hash_f4ef4debbc3f9f35")]](var_d174c51744023a2f);
  }

  visionsetnaked("", var_f1056821009d3dce);
}

function function_cf31c9e72de21e97() {
  setomnvarforallclients("post_game_state", 11);

  foreach(player in level.players) {
    var_947bb4706c5ccfaa = player hud_util::function_cd054751d2d5b5c5("white");
    var_947bb4706c5ccfaa thread hud_util::function_d69ae82e9a4716aa(player, 0.3, 10, 2, 1);
  }
}

function nuke_death(owner) {
  level endon(#"game_ended");
  level notify(#"nuke_death");

  foreach(character in level.characters) {
    if(isPlayer(character)) {
      character.nuked = 1;

      if(player::isreallyalive(character)) {
        character dodamage(999999, (-201, -7966, 44), owner, undefined, "MOD_EXPLOSIVE", undefined, "none");
      }
    }
  }

  wait 1;

  if(utility::issharedfuncdefined(#"nuke", #"destroyactiveobjects")) {
    [[utility::getsharedfunc(#"nuke", #"destroyactiveobjects")]]();
  }
}

function function_982fb2743014a601(winner) {
  winning_team = winner.team;
  level thread function_b9689ae0ce27fae5();

  foreach(player in level.players) {
    player.br_spectatorinitialized = 1;
  }

  music_br::function_a7fb040e884f8833(level.players);
  gamelogic_mp::endgame(winning_team, game["end_reason"]["Warzone Victory"], game["end_reason"]["Warzone Victory"]);
}

function function_b9689ae0ce27fae5() {
  if(getdvarint(@ "scr_br_winners_circle_enabled", 0)) {
    wait 6;
    level.br_circle.dangercircleent delete();
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:xa3>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xb4>", "<dev string:xcc>", &function_a18177285d64ee5a);
  devgui::function_502a7d5e4d9dfa5b("<dev string:xef>", "<dev string:x104>", &function_da8e0a0c8e53d7d8);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x12c>", "<dev string:x141>", &function_c8753fa20fe58a30);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x169>", "<dev string:x17c>", &function_2e504a3ef4e0ffe6);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1a2>", "<dev string:x1bb>", &function_57a297379a347c56);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1da>", "<dev string:x1f5>", &function_7658df49485205a1);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x216>", "<dev string:x228>", &function_9bb13e0646fdde04);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x24d>", "<dev string:x25d>", &function_1296b318072a1b85);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x280>", "<dev string:x28d>", &function_985e3d4fa70acb90);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x2ad>", "<dev string:x2b9>", &function_dcc1a2d1725a4f7f);
  devgui::function_77df7fe7dd273e10();
}

function function_a18177285d64ee5a() {
  foreach(dompoint in level.var_ab06be8f65123f71.var_9806c23721298384) {
    sphere(dompoint.origin, 80, (0, 1, 0), 0, 5000);
    payload = [#"teamselect", level.players[0].team];
    dompoint = spawnscriptable("<dev string:x2d8>", dompoint.origin, dompoint.angles, undefined, payload);
    dompoint setscriptablepartstate("<dev string:x2e5>", "<dev string:x2f0>");
  }
}

function function_da8e0a0c8e53d7d8() {
  team = level.players[0].team;
  level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]++;

  if(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team] > 3) {
    level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team] = 3;
  }

  foreach(teammate in teams::getteamdata(team, "<dev string:x2f7>")) {
    teammate.overrideindex = function_904c2d5d738a9585(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]);
    teammate setclientomnvar("<dev string:x2ff>", level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]);
  }
}

function function_c8753fa20fe58a30() {
  team = level.players[0].team;
  level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]--;

  if(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team] < 1) {
    level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team] = 1;
  }

  foreach(teammate in teams::getteamdata(team, "<dev string:x2f7>")) {
    teammate.overrideindex = function_904c2d5d738a9585(level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]);
    teammate setclientomnvar("<dev string:x2ff>", level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]);
  }
}

function function_2e504a3ef4e0ffe6() {
  v_spawn_pos = devgui::function_97024c0a6d1256a6();
  bundle = common_item::function_cf68ad18114498b2("<dev string:x314>");
  spawn_options = common_item::function_bc5ff2958b71a708(v_spawn_pos);
  spawn_options.critical = 1;
  common_item::function_61c2c0251e742ffd(bundle, 1, spawn_options);
}

function function_57a297379a347c56() {
  function_e98a42ce1084203f(level.players[0]);
}

function function_7658df49485205a1() {
  level.players[0] setclientomnvar("<dev string:x335>", 0);
  level.players[0] setclientomnvar("<dev string:x2ff>", 0);
  level.players[0].index = 0;
  level.players[0].overrideindex = 0;
  level.var_ab06be8f65123f71.var_ecea9a714729f7e2[level.players[0].team] = undefined;
  level.var_ab06be8f65123f71.var_6c70feef73807c5e[level.players[0].team] = undefined;
  level.var_ab06be8f65123f71.TeamObjectives[level.players[0].team] = undefined;
  level.var_ab06be8f65123f71.var_603ef34f57ab1318[level.players[0].team] = undefined;
}

function function_9bb13e0646fdde04() {
  team = level.players[0].team;
  function_2c2e771a62d9a3cc(team);

  switch (level.var_ab06be8f65123f71.var_ecea9a714729f7e2[team]) {
    case 1:
      level.players[0] function_9cb58a86a350723c(level.var_ab06be8f65123f71.var_b9ca7ed059dcda9d.hitlistactivitylist, 3, 300, 1);
      break;
    case 2:
      level.players[0] function_9cb58a86a350723c(level.var_ab06be8f65123f71.var_b9ca7bd059dcd404.hitlistactivitylist, 2, 420, 2);
      break;
  }
}

function function_1296b318072a1b85() {
  function_f9dcb00da5756876(level.players[0].team);
}

function function_985e3d4fa70acb90() {
  function_2c2e771a62d9a3cc(level.players[0].team);
}

function function_dcc1a2d1725a4f7f() {
  level.players[0] thread function_dcbf9ec353719ee2();
}

function function_d0ce10fed55911e2(team, string) {
  teamnames = [];

  foreach(teammate in teams::getteamdata(team, "players")) {
    teamnames[teamnames.size] = teammate.name;
  }

  if(getdvarint(@ "hash_8e7a88d531169f40", 0)) {
    logstring("[SHADOWLINK][TEAM: " + string(team) + " - " + string(teamnames) + "] " + string);
  }
}

function function_a6e814bae308291a(player, string) {
  if(getdvarint(@ "hash_8e7a88d531169f40", 0)) {
    logstring("[SHADOWLINK][TEAM: " + string(player.team) + "]" + "[PLAYER: " + player.name + "] " + string);
  }
}

function function_89707e63629ff7e6(team, varianttag, string) {
  if(getdvarint(@ "hash_8e7a88d531169f40", 0)) {
    logstring("[SHADOWLINK][TEAM: " + string(team) + "]" + "[" + string(varianttag) + "] " + string);
  }
}