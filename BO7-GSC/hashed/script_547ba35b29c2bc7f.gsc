/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_547ba35b29c2bc7f.gsc
**********************************************/

#using script_353e34c229ca1589;
#using script_380ce71bf263d28b;
#using script_5151aa1c43d055dc;
#using script_764cab28b23ab290;
#using scripts\mp\challenges\zombie_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\mp\matchdata;
#using scripts\mp\playerstats_interface;

#namespace namespace_e6385ecb35c7ab63;

function init() {
  if(level.ztron.var_f771214e277c6775) {
    return;
  }

  level thread function_26a48790a17d9cc3();
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_spawned", &function_f774062afd4d4906);
  level callback::add("player_match_end", &function_ec69210ff289630e);
  level thread function_85b1d326a558a74b();
}

function function_85b1d326a558a74b() {
  level endon(#"ztron_game_is_over");

  while(!level utility::flag("zm_challenges_initialized")) {
    wait 0.5;
  }

  callback::remove(#"on_ai_killed", &namespace_b645faa035c740a7::function_4dbc0f4c240c401e);
  callback::remove(#"player_item_pickup", &namespace_b645faa035c740a7::function_27fb966df3001e3);
  callback::remove("on_zombie_ai_spawned", &namespace_b645faa035c740a7::on_zombie_ai_spawned);
  callback::remove("on_rapid_kill_counted", &namespace_b645faa035c740a7::function_c67ef634ef9b96d3);
  callback::remove("on_soldier_ai_damaged", &namespace_b645faa035c740a7::function_b5178a27f638123b);
  callback::remove("on_zombie_ai_damaged", &namespace_b645faa035c740a7::function_b5178a27f638123b);
  callback::remove(#"player_damaged", &namespace_b645faa035c740a7::on_player_damaged);
  callback::remove(#"player_laststand", &namespace_b645faa035c740a7::function_3a1defe7d6d76819);
  callback::remove(#"player_connect", &namespace_b645faa035c740a7::on_player_connect);
  callback::remove("on_player_augment_given", &namespace_b645faa035c740a7::on_player_augment_given);
}

function private function_26a48790a17d9cc3() {
  self notify(#"hash_b1302f84aafbefaf");
  self endon(#"hash_b1302f84aafbefaf");
  level endon(#"ztron_game_is_over");

  while(true) {
    result = level utility::waittill_any_return("ztron_round_over", "round_begin", "bonus_room_ready", "deactivate_bonus_room", "slayer_arena_activated", "slayer_round_finished");

    foreach(player in level.players) {
      if(player namespace_5dacfe5e65973b06::function_9abc64ef2cb9cbd()) {
        if(result == "round_begin" || result == "bonus_room_ready" || result == "slayer_arena_activated") {
          player function_a5ce47a61cb47463();
          continue;
        }

        if(result == "ztron_round_over" || result == "deactivate_bonus_room" || result == "slayer_round_finished") {
          if(result == "ztron_round_over") {
            player callback::callback("gobble_gum_on_round_end");
          }

          player function_eae07ebe937b2aa4();
        }
      }
    }
  }
}

function private function_50e29d51487471cf() {
  if(!isDefined(self.pers["telemetry"])) {
    self.pers["telemetry"] = {};
  }

  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.var_6110a1b326a0593f)) {
    telemetry.var_6110a1b326a0593f = 0;
  }

  if(!isDefined(telemetry.gems_earned)) {
    telemetry.gems_earned = 0;
  }

  if(!isDefined(telemetry.coins_earned)) {
    telemetry.coins_earned = 0;
  }

  if(!isDefined(telemetry.silverback_eliminations)) {
    telemetry.silverback_eliminations = 0;
  }
}

function private function_f774062afd4d4906(player) {
  player endon(#"disconnect");

  if(!telemetry_utils::is_valid_client(player)) {
    return;
  }

  level utility::flag_wait("begin_ztron_logic");
  player function_50e29d51487471cf();
}

function function_2b536a925758bb71(gems = 1) {
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.gems_earned)) {
    telemetry.gems_earned = 0;
  }

  telemetry.gems_earned += gems;
}

function function_b27a7475c6ee0c53(var_4258fced0c817a7c = 1) {
  telemetry = self.pers["telemetry"];

  if(!isDefined(telemetry.coins_earned)) {
    telemetry.coins_earned = 0;
  }

  telemetry.coins_earned += var_4258fced0c817a7c;
}

function function_ecefd058fb2e88d0(player) {
  if(player namespace_5dacfe5e65973b06::function_9abc64ef2cb9cbd()) {
    itemdata = level.ztron.itemdef.itemdata[self.var_8593f17418a81b6e];

    if(isDefined(itemdata.category) && itemdata.category != "treasure") {
      var_93397fb040f027a2 = player function_8cdffbbc7e34dff4();
      item_ref = itemdata.ref;
      item_category = itemdata.category;
      zone_name = function_a89782c1926824ba();
      params = ["zone_name", zone_name, "item_ref", item_ref, "item_category", item_category];

      foreach(k, v in var_93397fb040f027a2) {
        params[params.size] = k;
        params[params.size] = v;
      }

      player dlog_recordplayerevent("dlog_event_ztron_player_item_pickup", params);
    }
  }
}

function function_441ef10dd4256aee(item, cost) {
  if(namespace_5dacfe5e65973b06::function_9abc64ef2cb9cbd()) {
    if(item.itemref) {
      var_93397fb040f027a2 = function_8cdffbbc7e34dff4();
      item_ref = item.itemref;
      item_category = item.category;
      zone_name = function_a89782c1926824ba();
      cash = namespace_5dacfe5e65973b06::function_da0857c472c9dc5e();
      params = ["zone_name", zone_name, "item_ref", item_ref, "item_category", item_category, "cash", cash, "cost", cost];

      foreach(k, v in var_93397fb040f027a2) {
        params[params.size] = k;
        params[params.size] = v;
      }

      self dlog_recordplayerevent("dlog_event_ztron_player_purchase", params);
    }
  }
}

function private function_36ba7d4c593d252b() {
  if(level.ztron.var_821569a51a0437ae) {
    return 5;
  }

  if(level.ztron.var_371903e5801e0e08) {
    if(getdvarint(@ "hash_12202845e7a09a61", 0) == 1) {
      return 4;
    }

    return 3;
  }

  if(level.ztron.var_95d8c7a469393957) {
    return 2;
  }

  if(getdvarint(@ "hash_12202845e7a09a61", 0) == 1) {
    return 1;
  }

  return 0;
}

function private function_a6aea2432416eb30() {
  var_26f130d59db084d7 = namespace_609fd939f61b7ae1::function_4da200e9b8d58a3c();

  if(var_26f130d59db084d7 == 5) {
    return "slayer";
  }

  if(var_26f130d59db084d7 == 3) {
    return "bonus_room";
  }

  if(level.ztron.var_ad78e65ee5b822cd) {
    return ("challenge_" + level.ztron.var_ad78e65ee5b822cd);
  }

  return "arena";
}

function function_7458ce8ed1b1205c(var_5113c2cc9cba8b82) {
  if(!isDefined(self.pers["telemetry"])) {
    self.pers["telemetry"] = {};
  }

  telemetry = self.pers["telemetry"];
  telemetry.saveddata = var_5113c2cc9cba8b82.telemetry;

  if(!isDefined(telemetry.var_efd960f3c3cf6f19)) {
    telemetry.var_efd960f3c3cf6f19 = {};
  }

  telemetry.var_efd960f3c3cf6f19.var_d5e7b4081071bd31 = telemetry.saveddata.timeplayed;
}

function function_46543842b0ef2739() {
  var_93397fb040f027a2 = function_8cdffbbc7e34dff4();
  playerstats = function_357d643daa9d1ba0();
  saveddata = spawnStruct();
  saveddata.timeplayed = playerstats["time_played"];
  saveddata.gemsEarned = playerstats["gems_earned"];
  saveddata.coinsEarned = playerstats["coins_earned"];
  saveddata.silverbackEliminations = playerstats["silverback_eliminations"];
  saveddata.var_f745ee6944b463f2 = var_93397fb040f027a2["initial_match_id"];
  return saveddata;
}

function private function_9aa52cc0f736ef79() {
  return level.ztron.var_9b6f9b0f3846ad94.name ?? "unknown";
}

function private function_a89782c1926824ba() {
  zonename = "arena_" + function_9aa52cc0f736ef79();

  if(isDefined(level.ztron.var_8a9067aa4cd65369.name)) {
    zonename = "event_" + level.ztron.var_8a9067aa4cd65369.name;
  } else if(isDefined(level.ztron.slayer.var_9b6f9b0f3846ad94.name)) {
    zonename = "slayer_" + level.ztron.slayer.var_9b6f9b0f3846ad94.name;
  }

  return zonename;
}

function private function_8cdffbbc7e34dff4() {
  if(!isDefined(self.pers["telemetry"])) {
    self.pers["telemetry"] = {};
  }

  telemetry = self.pers["telemetry"];
  playlist_id = 0;
  playlist_name = "";

  if(game_utility_mp::matchmakinggame()) {
    playlist_id = getplaylistid();
    playlist_name = getplaylistname();
  }

  ztron_type = function_36ba7d4c593d252b();
  reload_flag = isDefined(telemetry.saveddata);
  round_number = level.ztron.roundnumber;
  var_b3bfbfee5a13278 = level.ztron.var_b3bfbfee5a13278 ?? level.players.size;
  is_solo_match = namespace_52aba2f352ef9408::function_5ba0edd1761596a2() || var_b3bfbfee5a13278 == 1;
  initial_match_id = getonlinematchid();

  if(reload_flag) {
    saveddata = telemetry.saveddata;
    initial_match_id = saveddata.var_f745ee6944b463f2 ?? initial_match_id;
  }

  var_93397fb040f027a2 = [];
  var_93397fb040f027a2["playlist_id"] = playlist_id;
  var_93397fb040f027a2["playlist_name"] = playlist_name;
  var_93397fb040f027a2["ztron_type"] = ztron_type;
  var_93397fb040f027a2["reload_flag"] = reload_flag;
  var_93397fb040f027a2["round_number"] = round_number;
  var_93397fb040f027a2["is_solo_match"] = is_solo_match;
  var_93397fb040f027a2["initial_match_id"] = initial_match_id;
  var_93397fb040f027a2["locked_team_size"] = var_b3bfbfee5a13278;
  return var_93397fb040f027a2;
}

function private function_357d643daa9d1ba0() {
  if(!isDefined(self.pers["telemetry"])) {
    self.pers["telemetry"] = {};
  }

  telemetry = self.pers["telemetry"];
  time_played = matchdata::gettimefrommatchstart(gettime());
  time_played = int(clamp(time_played, 0, 2147483647) / 1000);
  eliminations = self.ztron.score.kills ?? 0;
  gems_earned = telemetry.gems_earned ?? 0;
  coins_earned = telemetry.coins_earned ?? 0;
  score = int(max(self.ztron.score.points ?? 0, self.ztron.score.var_256625ef0a71943a ?? 0));
  silverback_eliminations = telemetry.silverback_eliminations ?? 0;
  deaths = self.pers["deaths"] ?? 0;
  reload_flag = isDefined(telemetry.saveddata);

  if(reload_flag) {
    saveddata = telemetry.saveddata;
    time_played += saveddata.timeplayed;
    gems_earned += saveddata.gemsEarned;
    coins_earned += saveddata.coinsEarned;
    silverback_eliminations += saveddata.silverbackEliminations;
  }

  playerstats = [];
  playerstats["time_played"] = time_played;
  playerstats["eliminations"] = eliminations;
  playerstats["gems_earned"] = gems_earned;
  playerstats["coins_earned"] = coins_earned;
  playerstats["score"] = score;
  playerstats["silverback_eliminations"] = silverback_eliminations;
  playerstats["deaths"] = deaths;

  if(level.ztron.var_821569a51a0437ae) {
    var_157e208e8005c0a4 = 0;

    if(isDefined(self.ztron.var_821569a51a0437ae) && isDefined(self.ztron.var_821569a51a0437ae.breakdown)) {
      var_157e208e8005c0a4 = self.ztron.var_821569a51a0437ae.breakdown.var_30e0e22993cf04e7;
    }

    playerstats["blitz_final_time_ms"] = var_157e208e8005c0a4;
    playerstats["blitz_mode_success"] = self.ztron.var_821569a51a0437ae.breakdown.success;
  }

  return playerstats;
}

function function_a5ce47a61cb47463() {
  if(!telemetry_utils::is_valid_client(self)) {
    return;
  }

  var_93397fb040f027a2 = function_8cdffbbc7e34dff4();
  var_3352915a415800e1 = function_357d643daa9d1ba0();
  telemetry = self.pers["telemetry"];
  telemetry.var_6110a1b326a0593f = level.ztron.roundnumber;
  telemetry.var_3352915a415800e1 = var_3352915a415800e1;
  zone_name = function_a89782c1926824ba();
  challenge_name = function_a6aea2432416eb30();
  params = ["zone_name", zone_name, "challenge_name", challenge_name];

  foreach(k, v in var_93397fb040f027a2) {
    params[params.size] = k;
    params[params.size] = v;
  }

  foreach(k, v in var_3352915a415800e1) {
    params[params.size] = k;
    params[params.size] = v;
  }

  self dlog_recordplayerevent("dlog_event_ztron_player_round_start", params);
}

function function_eae07ebe937b2aa4() {
  if(!telemetry_utils::is_valid_client(self)) {
    return;
  }

  var_93397fb040f027a2 = function_8cdffbbc7e34dff4();
  var_bee8222ff3efc23a = function_357d643daa9d1ba0();
  telemetry = self.pers["telemetry"];
  telemetry.var_6110a1b326a0593f = level.ztron.roundnumber;
  var_5f5b05fc8128e8e0 = [];

  foreach(k, v in var_bee8222ff3efc23a) {
    var_5f5b05fc8128e8e0[k] = v - (telemetry.var_3352915a415800e1[k] ?? 0);
  }

  zone_name = function_a89782c1926824ba();
  challenge_name = function_a6aea2432416eb30();
  params = ["zone_name", zone_name, "challenge_name", challenge_name];

  foreach(k, v in var_93397fb040f027a2) {
    params[params.size] = k;
    params[params.size] = v;
  }

  foreach(k, v in var_5f5b05fc8128e8e0) {
    params[params.size] = k;
    params[params.size] = v;
  }

  self dlog_recordplayerevent("dlog_event_ztron_player_round_end", params);
}

function function_9442ee0d8c2c551c() {
  if(!telemetry_utils::is_valid_client(self)) {
    return;
  }

  var_93397fb040f027a2 = function_8cdffbbc7e34dff4();
  playerstats = function_357d643daa9d1ba0();
  telemetry = self.pers["telemetry"];

  if(isDefined(telemetry.var_a754d9fa0b54559a)) {
    return;
  }

  reached_match_end = telemetry.reached_match_end ?? 0;
  zone_name = function_a89782c1926824ba();
  params = ["reached_match_end", reached_match_end, "zone_name", zone_name];

  foreach(k, v in var_93397fb040f027a2) {
    params[params.size] = k;
    params[params.size] = v;
  }

  foreach(k, v in playerstats) {
    params[params.size] = k;
    params[params.size] = v;
  }

  self dlog_recordplayerevent("dlog_event_ztron_player_match_end", params);
  telemetry.var_a754d9fa0b54559a = 1;
}

function function_3af7980e4d4914d5() {
  var_6ffcb5b60fe56a5c = playerstats_interface::getplayerstat("ztronPlayerStats", "highestCurrencyEarned", undefined, undefined, undefined, "zm");

  if((self.ztron.var_71483ab64fc14eb4 ?? 0) > var_6ffcb5b60fe56a5c) {
    playerstats_interface::setplayerstat(self.ztron.var_71483ab64fc14eb4, "ztronPlayerStats", "highestCurrencyEarned", undefined, undefined, undefined, "zm");
  }
}

function function_52edb271c9650b89() {
  var_c3657c8c2be2a352 = playerstats_interface::getplayerstat("ztronPlayerStats", "highestScore", undefined, undefined, undefined, "zm");

  if((self.ztron.score.var_256625ef0a71943a ?? 0) > var_c3657c8c2be2a352) {
    playerstats_interface::setplayerstat(self.ztron.score.var_256625ef0a71943a, "ztronPlayerStats", "highestScore", undefined, undefined, undefined, "zm");
  }
}

function function_354bf0980d3919d6() {
  var_6d64c19185d3c0b8 = playerstats_interface::getplayerstat("ztronPlayerStats", "highestRound", undefined, undefined, undefined, "zm");

  if(level.ztron.roundnumber > var_6d64c19185d3c0b8) {
    playerstats_interface::setplayerstat(level.ztron.roundnumber, "ztronPlayerStats", "highestRound", undefined, undefined, undefined, "zm");
  }

  var_8b53ebc6ca15ade9 = !level.ztron.var_95d8c7a469393957 && !level.ztron.var_371903e5801e0e08;

  if(var_8b53ebc6ca15ade9) {
    var_6d64c19185d3c0b8 = playerstats_interface::getplayerstat("ztronPlayerStats", "standModeHighestRound", undefined, undefined, undefined, "zm");

    if(level.ztron.roundnumber > var_6d64c19185d3c0b8) {
      playerstats_interface::setplayerstat(level.ztron.roundnumber, "ztronPlayerStats", "standModeHighestRound", undefined, undefined, undefined, "zm");
    }
  }

  function_3af7980e4d4914d5();
  function_52edb271c9650b89();

  if(level.ztron.var_821569a51a0437ae) {
    function_ae729132259b12d();
  }
}

function function_4d149c1493a48f12() {
  var_6d64c19185d3c0b8 = playerstats_interface::getplayerstat("ztronPlayerStats", "advancedSoloHighestRound", undefined, undefined, undefined, "zm");

  if(level.ztron.roundnumber > var_6d64c19185d3c0b8) {
    playerstats_interface::setplayerstat(level.ztron.roundnumber, "ztronPlayerStats", "advancedSoloHighestRound", undefined, undefined, undefined, "zm");
  }

  function_3af7980e4d4914d5();
}

function function_ae729132259b12d() {
  if(!isDefined(self.ztron.var_821569a51a0437ae) || !isDefined(self.ztron.var_821569a51a0437ae.breakdown) || !self.ztron.var_821569a51a0437ae.breakdown.success) {
    return;
  }

  var_30e0e22993cf04e7 = self.ztron.var_821569a51a0437ae.breakdown.var_30e0e22993cf04e7;
  var_a67d6a9d3359194b = playerstats_interface::getplayerstat("ztronPlayerStats", "blitzBestTime", undefined, undefined, undefined, "zm");

  if(var_a67d6a9d3359194b == 0 || var_30e0e22993cf04e7 < var_a67d6a9d3359194b) {
    playerstats_interface::setplayerstat(var_30e0e22993cf04e7, "ztronPlayerStats", "blitzBestTime", undefined, undefined, undefined, "zm");
  }
}

function function_ec69210ff289630e(data) {
  player = data.player;

  if(player namespace_5dacfe5e65973b06::function_9abc64ef2cb9cbd()) {
    player function_9442ee0d8c2c551c();
    player function_354bf0980d3919d6();
    return;
  }

  if(level.ztron.var_ae731d68b2dededc) {
    player function_4d149c1493a48f12();
  }
}