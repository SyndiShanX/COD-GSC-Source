/********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\telemetry_esports.gsc
********************************************/

#using script_194f8050b4a6d3a1;
#using script_353e34c229ca1589;
#using script_4f9ce8d249a99f4a;
#using scripts\common\telemetry_utils;
#using scripts\common\utility;
#using scripts\mp\codcasterclientmatchdata;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\matchdata;
#using scripts\mp\supers;

#namespace telemetry_esports;

function function_c503504596bcb24f() {
  level.var_fbd6d43fecb3ff41 = &function_40ac4040f428af7d;
  level.var_e0bc415a64765c8d = &function_a60c00e3359821f9;
  level.var_72be8d3ca548cbce = spawnStruct();
  level.var_72be8d3ca548cbce.var_5b4ad9edebb7d6bc = &function_aa99b9d0fed2a15;
  level.var_72be8d3ca548cbce.var_b268f3a70632843e = &function_8fb612b690c9567b;
  level.var_1fac80395abbf9c1 = spawnStruct();
  level.var_1fac80395abbf9c1.dlog_name = "dlog_event_esports_player_match_end_koth";
  level.var_1fac80395abbf9c1.data_function = &function_24b5b46f3e9be1d7;
  level.var_39bd08c9860c78a = spawnStruct();
  level.var_39bd08c9860c78a.data_function = &function_1174927903961532;
}

function function_b53b4fc58a8135a6() {
  level.var_fbd6d43fecb3ff41 = &function_3a2ccfbed85e8208;
  level.var_e0bc415a64765c8d = &function_d0c1af468197682e;
  level.var_72be8d3ca548cbce = spawnStruct();
  level.var_72be8d3ca548cbce.var_5b4ad9edebb7d6bc = &function_620853502d57df2e;
  level.var_72be8d3ca548cbce.var_b268f3a70632843e = &function_326fc38bab75ea2e;
  level.var_39bd08c9860c78a = spawnStruct();
  level.var_39bd08c9860c78a.data_function = &function_ac76dacbd31ecc61;
  level.var_1fac80395abbf9c1 = spawnStruct();
  level.var_1fac80395abbf9c1.dlog_name = "dlog_event_esports_player_match_end_sd";
  level.var_1fac80395abbf9c1.data_function = &function_4e78d42e032f294c;
  level.var_b4b9c66cafed6a82 = spawnStruct();
  level.var_b4b9c66cafed6a82.dlog_name = "dlog_event_esports_player_round_end_sd";
  level.var_b4b9c66cafed6a82.data_function = &function_44036b1b53db17a3;
}

function function_48faceae50d85db1() {
  level.var_fbd6d43fecb3ff41 = &function_3a2ccfbed85e8208;
  level.var_e0bc415a64765c8d = &function_d0c1af468197682e;
  level.var_72be8d3ca548cbce = spawnStruct();
  level.var_72be8d3ca548cbce.var_5b4ad9edebb7d6bc = &function_620853502d57df2e;
  level.var_72be8d3ca548cbce.var_b268f3a70632843e = &function_326fc38bab75ea2e;
  level.var_39bd08c9860c78a = spawnStruct();
  level.var_39bd08c9860c78a.data_function = &function_ac76dacbd31ecc61;
  level.var_1fac80395abbf9c1 = spawnStruct();
  level.var_1fac80395abbf9c1.dlog_name = "dlog_event_player_match_end_counter_op";
  level.var_1fac80395abbf9c1.data_function = &function_4e78d42e032f294c;
  level.var_b4b9c66cafed6a82 = spawnStruct();
  level.var_b4b9c66cafed6a82.dlog_name = "dlog_event_player_round_end_counter_op";
  level.var_b4b9c66cafed6a82.data_function = &function_44036b1b53db17a3;
}

function function_e567fb422c8a2942() {
  level.var_e0bc415a64765c8d = &function_368d5e29c77d08a2;
  level.var_72be8d3ca548cbce = spawnStruct();
  level.var_72be8d3ca548cbce.var_5b4ad9edebb7d6bc = &function_3016f77c168fbcc2;
  level.var_72be8d3ca548cbce.var_b268f3a70632843e = &function_ffc3f5e8c25644e2;
  level.var_1fac80395abbf9c1 = spawnStruct();
  level.var_1fac80395abbf9c1.dlog_name = "dlog_event_esports_player_match_end_control";
  level.var_1fac80395abbf9c1.data_function = &function_b231d86a35a94e02;
  level.var_b4b9c66cafed6a82 = spawnStruct();
  level.var_b4b9c66cafed6a82.dlog_name = "dlog_event_esports_player_round_end_control";
  level.var_b4b9c66cafed6a82.data_function = &function_260f1fdd9e76c5b1;
  level.var_39bd08c9860c78a = spawnStruct();
  level.var_39bd08c9860c78a.data_function = &function_ad7ceeaf6ba719f9;
}

function function_77484c0583beda52() {
  level.var_39bd08c9860c78a = spawnStruct();
  level.var_39bd08c9860c78a.data_function = &function_ad7ceeaf6ba719f9;
}

function init() {
  if(getdvarint(@ "hash_830d682c147b23bb", 0) > 0) {
    wait getdvarint(@ "hash_830d682c147b23bb", 0);
  }

  if(!function_4b1ae19a1c251bb8() && getdvarint(@ "hash_8d2f43eb37209bae", 0) == 0) {
    return;
  }

  if(level.gametype == "counterop") {
    function_48faceae50d85db1();
    level notify(#"hash_9058c5fce4e8f3eb");
    return;
  }

  level.esports = spawnStruct();
  level.esports.teams = [];
  level.esports.players = [];
  level.esports.var_29b48e68b38afd8b = getdvarint(@ "hash_839ed56f32c687f1", 5);
  telemetry_utils::function_5995f9c2ef729dbd("callback_server_start", &function_55c7d496b4b6cca9);
  telemetry_utils::function_5995f9c2ef729dbd("callback_match_start", &ON_MATCH_START);
  telemetry_utils::function_5995f9c2ef729dbd("callback_match_end", &function_3e3ec98784419a9f);
  telemetry_utils::function_5995f9c2ef729dbd("callback_round_start", &on_round_start);
  telemetry_utils::function_5995f9c2ef729dbd("callback_round_end", &function_f657e653b9ad5365);

  if(getdvarint(@ "hash_f405928d962ae17e", 0) < 2) {
    telemetry_utils::function_5995f9c2ef729dbd("callback_objective_state_changed", &function_9a77fdef94d6b615);
  }

  if(getdvarint(@ "hash_f405928d962ae17e", 0) < 1) {
    telemetry_utils::function_5995f9c2ef729dbd("callback_player_loadout_changed", &function_38fd79240bb653c);
    telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_disconnect", &on_player_disconnect);
  }

  telemetry_utils::function_5995f9c2ef729dbd("callback_player_death", &on_player_death);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_first_connect", &on_player_first_connect);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_connect", &on_player_connect);
  telemetry_utils::function_5995f9c2ef729dbd("callback_player_round_end", &function_432322771c66415d);
  telemetry_utils::function_5995f9c2ef729dbd("callback_on_player_spawned", &function_88005784600df605);

  switch (level.gametype) {
    case #"hash_6efb0f59a62300fb":
      function_c503504596bcb24f();
      break;
    case #"hash_fa50b0f6bd82e972":
      function_b53b4fc58a8135a6();
      break;
    case #"hash_a1313b745c17c07e":
      function_e567fb422c8a2942();
      break;
    default:
      function_77484c0583beda52();
      break;
  }

  level notify(#"hash_9058c5fce4e8f3eb");
}

function function_9f8739abf4a56f4a() {
  if(getdvarint(@ "hash_f405928d962ae17e", 0) >= 2) {
    return;
  }

  self endon(#"death");
  level endon(#"game_ended");
  var_29b48e68b38afd8b = level.esports.var_29b48e68b38afd8b;

  while(true) {
    function_52a789fcbdfc6246();
    function_b3b72727debaafe3();
    wait var_29b48e68b38afd8b;
  }
}

function function_e87c28dc4434dff5() {
  var_d2d911686b62e2f6 = getdvarint(@ "hash_e38ee0a901267948", 0);

  if(var_d2d911686b62e2f6 <= 0) {
    return;
  }

  var_430985191de090d1 = getdvarint(@ "hash_5425503fa577c921", 10000) / 1000;
  var_126f9e5e122d33de = getdvarint(@ "hash_9b4fbaf632d0f62e", 1);
  var_12c74706004850bc = function_5ca6fd741d070327();

  while(true) {
    for(i = 0; i < var_126f9e5e122d33de; i++) {
      function_418c9003f1f2d7b(var_12c74706004850bc);
    }

    wait var_430985191de090d1;
  }
}

function function_5ca6fd741d070327() {
  var_70c8e14583f98d95 = [];

  for(i = 0; i <= 7; i++) {
    dvar_name = hashcat(@ "hash_3ab224a3325d7169", i);
    event_probability = getdvarfloat(dvar_name, 0);
    var_70c8e14583f98d95[i] = event_probability;
  }

  return var_70c8e14583f98d95;
}

function function_418c9003f1f2d7b(distribution) {
  var_19eb4f615ddc76e0 = function_b335e62a8a90c045(distribution);

  switch (var_19eb4f615ddc76e0) {
    case 0:
      function_616510d9bf354b45("dlog_event_esports_test_0", 20);
      break;
    case 1:
      function_616510d9bf354b45("dlog_event_esports_test_1", 50);
      break;
    case 2:
      function_616510d9bf354b45("dlog_event_esports_test_2", 100);
      break;
    case 3:
      function_616510d9bf354b45("dlog_event_esports_test_3", 150);
      break;
    case 4:
      function_616510d9bf354b45("dlog_event_esports_test_4", 250);
      break;
    case 5:
      function_616510d9bf354b45("dlog_event_esports_test_5", 500);
      break;
    case 6:
      function_616510d9bf354b45("dlog_event_esports_test_6", 1000);
      break;
    case 7:
      var_819aab1959188c61 = function_6c2c0cf133ba0488(1024);
      esports_event = ["test_column_1", var_819aab1959188c61, "test_column_2", var_819aab1959188c61];
      dlog_recordevent("dlog_event_esports_test_7", esports_event);
      break;
  }
}

function function_6c2c0cf133ba0488(count) {
  var_6a5ae38af06c3ba8 = [];

  for(i = 0; i < count; i++) {
    var_6a5ae38af06c3ba8[i] = randomint(256);
  }

  return var_6a5ae38af06c3ba8;
}

function function_616510d9bf354b45(event_name, event_size) {
  esports_event = ["test_column", function_6c2c0cf133ba0488(event_size)];
  dlog_recordevent(event_name, esports_event);
}

function function_b335e62a8a90c045(distribution) {
  randfloat = randomfloat(1);
  current_index = 0;
  var_1be8b7c422f937f4 = 0;

  for(var_34875d4a560a33dc = distribution[current_index]; !is_between(var_1be8b7c422f937f4, randfloat, var_34875d4a560a33dc); var_34875d4a560a33dc = 1) {
    current_index++;
    var_1be8b7c422f937f4 = var_34875d4a560a33dc;

    if(current_index != distribution.size - 1) {
      var_34875d4a560a33dc += distribution[current_index];
      continue;
    }
  }

  return current_index;
}

function is_between(min, value, max) {
  return value >= min && value <= max;
}

function function_2074fb09e035d2f5(vector) {
  return [vector[0], vector[1], vector[2]];
}

function function_36871511a3daaf83(team_id) {
  if(!isDefined(level.esports.teams[team_id])) {
    team_name = function_680df0644ed18bab(team_id);
    level.esports.teams[team_id] = team_name ?? team_id;
  }

  return level.esports.teams[team_id];
}

function get_winning_team(winning_team) {
  if(!isDefined(winning_team)) {
    return "draw";
  }

  if(winning_team == "none" || winning_team == "tie") {
    return "draw";
  }

  return function_36871511a3daaf83(winning_team);
}

function function_5672229cb0b77937(player) {
  if(!isDefined(player.xuid)) {
    return player function_8691bfd0779ea2af();
  }

  if(!isDefined(level.esports.players[player.xuid])) {
    level.esports.players[player.xuid] = player function_8691bfd0779ea2af();
  }

  return level.esports.players[player.xuid];
}

function function_ca7fd85837f273d5() {
  return matchdata::gettimefrommatchstart(gettime());
}

function function_9d55bf7597ec6e7f(end_reason) {
  if(!isDefined(end_reason)) {
    return "unknown";
  }

  end_reasons = game["end_reason"];
  reasons = getarraykeys(end_reasons);

  foreach(reason in reasons) {
    reason_index = end_reasons[reason];

    if(reason_index == end_reason) {
      return reason;
    }
  }

  return "unknown";
}

function function_3c739dd54485ac3d(winning_team) {
  round_win_info = spawnStruct();

  if(winning_team == game["attackers"]) {
    round_win_info.side = "attack";
    round_win_info.win_team = winning_team;
    round_win_info.loss_team = game["defenders"];
  } else if(winning_team == game["defenders"]) {
    round_win_info.side = "defense";
    round_win_info.win_team = winning_team;
    round_win_info.loss_team = game["attackers"];
  } else {
    round_win_info.side = "none";
    round_win_info.win_team = "none";
    round_win_info.loss_team = "none";
  }

  return round_win_info;
}

function function_daeec7522356ea91() {
  team_sides = spawnStruct();

  if(game_utility_mp::isroundbased()) {
    if(game["attackers"] == "allies") {
      team_sides.team1 = "attack";
      team_sides.team2 = "defense";
    } else {
      team_sides.team1 = "defense";
      team_sides.team2 = "attack";
    }
  } else {
    team_sides.team1 = "none";
    team_sides.team2 = "none";
  }

  return team_sides;
}

function function_fb7b1126ae550e6(means_of_death) {
  round = 1;

  if(!game_utility_mp::isroundbased()) {
    return round;
  }

  round = game["roundsPlayed"];

  if(means_of_death == "MOD_GAME_ENDED" || means_of_death == "MOD_ROUND_ENDED") {
    round--;

    if(round < 1) {
      round = 1;
    }
  }

  return round;
}

function function_e8744abc1e4d8b44() {
  objective_time = level.zoneendtime;

  if(isDefined(level.defuseendtime)) {
    objective_time = level.defuseendtime;
  }

  if(isDefined(objective_time)) {
    currenttime = gettime();
    return (currenttime < objective_time ? objective_time - currenttime : 0);
  }

  return 0;
}

function is_ace_kill(attacker, victim) {
  var_7f86c650dde3fac9 = teams::getfriendlyplayers(victim.team, 0).size;
  return attacker.pers["kills"] - attacker.var_64960bafef97ac0e.kills == var_7f86c650dde3fac9;
}

function function_117d1244c559315e(deathdata) {
  return isDefined(deathdata.damageflags) && deathdata.damageflags & 8;
}

function function_d28414dcccdef40f() {
  return !level.var_be2c827a0dff398b && level.zoneendtime - gettime() <= 15000;
}

function function_74a095d2a4ad581f() {
  objective_key = level.zone.objectivekey;
  return "point" + objective_key;
}

function function_32cb8b3a5fad3cbe() {
  objective_label = self.objectivekey;

  if(objective_label == "_a" || objective_label == "_b") {
    return ("point" + objective_label);
  }

  return "bomb";
}

function function_b5cc313ca04a37e2() {
  return "point" + self.objectivekey;
}

function function_dff3303815a0f67b(objective) {
  objective_info = ["obj_name", "point" + objective.objectivekey, "origin", function_2074fb09e035d2f5(objective.curorigin)];
  return objective_info;
}

function is_interacting_objective() {
  var_db8325208f889118 = self.isbombcarrier || self.isplanting || self.isdefusing;
  var_eee50a8a678d21c2 = self.touchtriggers.size > 0;
  return var_db8325208f889118 || var_eee50a8a678d21c2;
}

function function_40ac4040f428af7d() {
  if(!isDefined(self.pers["obj1Time"])) {
    self.pers["obj1Time"] = 0;
  }

  if(!isDefined(self.pers["obj2Time"])) {
    self.pers["obj2Time"] = 0;
  }

  if(!isDefined(self.pers["obj3Time"])) {
    self.pers["obj3Time"] = 0;
  }

  if(!isDefined(self.pers["obj4Time"])) {
    self.pers["obj4Time"] = 0;
  }

  if(!isDefined(self.pers["obj5Time"])) {
    self.pers["obj5Time"] = 0;
  }
}

function function_3a2ccfbed85e8208() {
  if(!isDefined(self.pers["sneakDefuses"])) {
    self.pers["sneakDefuses"] = 0;
  }
}

function function_5e9799a78f31427e() {
  if(!isDefined(self.pers["total_time_alive"])) {
    self.pers["total_time_alive"] = 0;
  }

  if(!isDefined(self.pers["shotsHitHead"])) {
    self.pers["shotsHitHead"] = 0;
  }

  if(!isDefined(self.pers["totalMultikills"])) {
    self.pers["totalMultikills"] = 0;
  }

  if(!isDefined(self.pers["soloKills"])) {
    self.pers["soloKills"] = 0;
  }

  if(!isDefined(self.pers["deadSilenceKills"])) {
    self.pers["deadSilenceKills"] = 0;
  }

  if(!isDefined(self.pers["deadSilenceTime"])) {
    self.pers["deadSilenceTime"] = 0;
  }

  if(!isDefined(self.pers["damageHealed"])) {
    self.pers["damageHealed"] = 0;
  }

  if(!isDefined(self.pers["inapplicableTradedKills"])) {
    self.pers["inapplicableTradedKills"] = 0;
  }

  if(!isDefined(self.pers["inapplicableTradedDeaths"])) {
    self.pers["inapplicableTradedDeaths"] = 0;
  }

  if(!isDefined(self.pers["friendlyDamageDone"])) {
    self.pers["friendlyDamageDone"] = 0;
  }

  if(!isDefined(self.pers["tacticalsUsed"])) {
    self.pers["tacticalsUsed"] = 0;
  }

  if(!isDefined(self.pers["lethalsUsed"])) {
    self.pers["lethalsUsed"] = 0;
  }

  if(!isDefined(self.pers["damageTaken"])) {
    self.pers["damageTaken"] = 0;
  }

  if(!isDefined(self.pers["totalDistTraveled"])) {
    self.pers["totalDistTraveled"] = 0;
  }

  if(isDefined(level.var_fbd6d43fecb3ff41)) {
    self[[level.var_fbd6d43fecb3ff41]]();
  }
}

function function_a60c00e3359821f9(var_64960bafef97ac0e, persistent_data) {
  var_64960bafef97ac0e.hill_time = codcasterclientmatchdata::function_95cb984cadaccb47(0);
  var_64960bafef97ac0e.contested_hill_time = codcasterclientmatchdata::function_95cb984cadaccb47(12);
}

function function_d0c1af468197682e(var_64960bafef97ac0e, persistent_data) {
  var_64960bafef97ac0e.bombs_planted = persistent_data["plants"];
  var_64960bafef97ac0e.bombs_defused = persistent_data["defuses"];
  var_64960bafef97ac0e.sneak_defuses = persistent_data["sneakDefuses"];
}

function function_368d5e29c77d08a2(var_64960bafef97ac0e, persistent_data) {
  var_64960bafef97ac0e.tiers_captured = codcasterclientmatchdata::function_95cb984cadaccb47(8);
}

function function_3b61cc942d621874() {
  var_64960bafef97ac0e = spawnStruct();
  persistent_data = self.pers;
  var_64960bafef97ac0e.kills = persistent_data["kills"];
  var_64960bafef97ac0e.deaths = persistent_data["deaths"];
  var_64960bafef97ac0e.assists = persistent_data["assists"];
  var_64960bafef97ac0e.score = persistent_data["score"];
  var_64960bafef97ac0e.highest_streak = persistent_data["longestStreak"];
  var_64960bafef97ac0e.shots_fired = codcasterclientmatchdata::function_f9fcf44fd84c0ff0(0);
  var_64960bafef97ac0e.shots_hit = codcasterclientmatchdata::function_f9fcf44fd84c0ff0(1);
  var_64960bafef97ac0e.shots_head = persistent_data["shotsHitHead"];
  var_64960bafef97ac0e.untraded_kills = codcasterclientmatchdata::function_64cb217884a4811(5);
  var_64960bafef97ac0e.untraded_deaths = persistent_data["untradedDeaths"];
  var_64960bafef97ac0e.traded_kills = persistent_data["tradedKills"];
  var_64960bafef97ac0e.traded_deaths = persistent_data["tradedDeaths"];
  var_64960bafef97ac0e.inapplicable_traded_kills = persistent_data["inapplicableTradedKills"];
  var_64960bafef97ac0e.inapplicable_traded_deaths = persistent_data["inapplicableTradedDeaths"];
  var_64960bafef97ac0e.damage_dealt = codcasterclientmatchdata::function_64cb217884a4811(1);
  var_64960bafef97ac0e.damage_taken = persistent_data["damageTaken"];
  var_64960bafef97ac0e.damage_healed = persistent_data["damageHealed"];
  var_64960bafef97ac0e.damage_friend = persistent_data["friendlyDamageDone"];
  var_64960bafef97ac0e.tacticals_used = persistent_data["tacticalsUsed"];
  var_64960bafef97ac0e.lethals_used = persistent_data["lethalsUsed"];
  var_64960bafef97ac0e.time_alive = persistent_data["total_time_alive"];
  var_64960bafef97ac0e.distance_traveled = persistent_data["totalDistTraveled"];
  var_64960bafef97ac0e.dead_silence_time = persistent_data["deadSilenceTime"];
  var_64960bafef97ac0e.movementupdatecount = persistent_data["movementUpdateCount"];
  var_64960bafef97ac0e.movingtotal = persistent_data["movingTotal"];
  var_64960bafef97ac0e.distancetotal = persistent_data["distanceTotal"];

  if(isDefined(level.var_e0bc415a64765c8d)) {
    self[[level.var_e0bc415a64765c8d]](var_64960bafef97ac0e, persistent_data);
  }

  self.var_64960bafef97ac0e = var_64960bafef97ac0e;
}

function function_e193bc623b92d405() {
  deathtime = function_ca7fd85837f273d5();
  var_517ec5660595f01c = deathtime - matchdata::gettimefrommatchstart(self.spawntime);

  if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
    if(isDefined(self.leaderboarddata["total_time_alive"])) {
      self.leaderboarddata["total_time_alive"] = self.leaderboarddata["total_time_alive"] + var_517ec5660595f01c;
    }

    if(isDefined(level.leaderboardfunc["total_time_alive"])) {
      [[level.leaderboardfunc["total_time_alive"]]](self, var_517ec5660595f01c);
    }

    assert(isint(var_517ec5660595f01c) || isfloat(var_517ec5660595f01c), "<dev string:x24>");

    if(isDefined(self.pers["total_time_alive"])) {
      self.pers["total_time_alive"] = self.pers["total_time_alive"] + var_517ec5660595f01c;
    }
  }
}

function function_2a55e89fd87597d9() {
  if(isalive(self)) {
    match_time = function_ca7fd85837f273d5();
    var_517ec5660595f01c = match_time - matchdata::gettimefrommatchstart(self.spawntime);

    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["total_time_alive"])) {
        self.leaderboarddata["total_time_alive"] = self.leaderboarddata["total_time_alive"] + var_517ec5660595f01c;
      }

      if(isDefined(level.leaderboardfunc["total_time_alive"])) {
        [[level.leaderboardfunc["total_time_alive"]]](self, var_517ec5660595f01c);
      }

      assert(isint(var_517ec5660595f01c) || isfloat(var_517ec5660595f01c), "<dev string:x24>");

      if(isDefined(self.pers["total_time_alive"])) {
        self.pers["total_time_alive"] = self.pers["total_time_alive"] + var_517ec5660595f01c;
      }
    }
  }
}

function function_505cb7b6689a1467(data) {
  movement_data = spawnStruct();

  if(data["movementUpdateCount"] > 0) {
    movement_data.percent_time_moving = int(data["movingTotal"] / data["movementUpdateCount"] / 5 * 100);
    movement_data.average_speed = float(data["distanceTotal"] / data["movementUpdateCount"]);
    return movement_data;
  }

  movement_data.percent_time_moving = 0;
  movement_data.average_speed = 0;
  return movement_data;
}

function function_d60038199f548f7c() {
  var_64960bafef97ac0e = self.var_64960bafef97ac0e;

  if(!isDefined(var_64960bafef97ac0e.movementupdatecount)) {
    return function_505cb7b6689a1467(self.pers);
  }

  persistent_data = self.pers;
  var_40a28a10155402e3 = [];
  var_40a28a10155402e3["movingTotal"] = persistent_data["movingTotal"] - var_64960bafef97ac0e.movingtotal;
  var_40a28a10155402e3["movementUpdateCount"] = persistent_data["movementUpdateCount"] - var_64960bafef97ac0e.movementupdatecount;
  var_40a28a10155402e3["distanceTotal"] = persistent_data["distanceTotal"] - var_64960bafef97ac0e.distancetotal;
  return function_505cb7b6689a1467(var_40a28a10155402e3);
}

function function_90fc14bac7a8445e(var_a19337d208b6b848) {
  player = self;
  player_weapon = var_a19337d208b6b848.weapon;
  weapon_name = "none";

  if(isDefined(player_weapon)) {
    weapon_name = player_weapon.basename;
  }

  weapon_attachments = [];

  if(!isundefinedweapon(player_weapon)) {
    weapon_attachments = getweaponattachments(player_weapon);
  }

  return ["name", function_5672229cb0b77937(player), "team", function_36871511a3daaf83(player.sessionteam), "origin", function_2074fb09e035d2f5(var_a19337d208b6b848.origin), "viewangles", function_2074fb09e035d2f5(var_a19337d208b6b848.angles), "weapon", weapon_name, "weapon_attachments", weapon_attachments];
}

function function_89e1d5bbb26c4140() {
  player = self;
  return ["is_ads", player player::isplayerads(), "is_flashed", istrue(player.flashbanged), "is_interacting_objective", player is_interacting_objective()];
}

function ON_MATCH_START() {
  function_18085f64acd7a85();
  function_bfa8210f42ef1299();
}

function function_3e3ec98784419a9f(data) {
  function_baefc8cd149b8254(data);

  foreach(player in level.players) {
    telemetry_data = spawnStruct();
    telemetry_data.player = player;
    function_67829c92d1bbf04c(telemetry_data);
  }
}

function on_round_start() {
  level thread function_9f8739abf4a56f4a();
  level thread function_e87c28dc4434dff5();
  function_34cab501fcac0814();
}

function on_player_first_connect(player) {
  if(player iscodcaster()) {
    return;
  }

  player function_5e9799a78f31427e();
}

function on_player_connect(player) {
  if(player iscodcaster()) {
    return;
  }

  if(!isDefined(player.sent_telemetry)) {
    player.sent_telemetry = spawnStruct();
  }

  if(!isDefined(player.var_64960bafef97ac0e)) {
    player function_3b61cc942d621874();
  }
}

function on_player_death(data) {
  if(!isDefined(data.attacker)) {
    return;
  }

  data.victim function_e193bc623b92d405();
  function_da4a45823a9496d1(data);
}

function on_player_disconnect(data) {
  player = data.player;

  if(player iscodcaster() || !flags::gameflag("prematch_done")) {
    return;
  }

  var_7ed296021111745e = player.sent_telemetry;

  if(!var_7ed296021111745e.round_end) {
    function_432322771c66415d(data);
  }

  if(!var_7ed296021111745e.match_end) {
    function_67829c92d1bbf04c(data);
  }

  function_e0c22434f234b6ff(data);
}

function function_55c7d496b4b6cca9() {
  function_e909a0c3d0888888();
  esports_event = ["game_type", level.gametype, "map_name", level.mapname, "team1_name", function_36871511a3daaf83("allies"), "team2_name", function_36871511a3daaf83("axis")];
  dlog_recordevent("dlog_event_esports_server_start", esports_event);
}

function function_18085f64acd7a85() {
  esports_event = ["game_type", level.gametype, "map_name", level.mapname, "team1_name", function_36871511a3daaf83("allies"), "team2_name", function_36871511a3daaf83("axis")];
  dlog_recordevent("dlog_event_esports_match_start", esports_event);
}

function function_baefc8cd149b8254(data) {
  esports_event = ["match_time", function_ca7fd85837f273d5(), "team1_score", getteamscore("allies"), "team2_score", getteamscore("axis"), "win_team", get_winning_team(data.winner)];
  dlog_recordevent("dlog_event_esports_match_end", esports_event);
}

function function_52a789fcbdfc6246() {
  esports_event = ["game_timer", int(gamelogic_mp::gettimeremaining() / 1000), "objective_timer", int(function_e8744abc1e4d8b44() / 1000), "team1_score", getteamscore("allies"), "team2_score", getteamscore("axis")];
  dlog_name = "dlog_event_esports_match_interval_info";
  dlog_recordevent(dlog_name, esports_event);
}

function function_34cab501fcac0814() {
  team_sides = function_daeec7522356ea91();
  esports_event = ["team1_side", team_sides.team1, "team2_side", team_sides.team2];
  dlog_recordevent("dlog_event_esports_round_start", esports_event);
}

function function_f657e653b9ad5365(data) {
  if(!game_utility_mp::isroundbased()) {
    return;
  }

  round_info = function_3c739dd54485ac3d(data.winner);
  esports_event = ["result", function_9d55bf7597ec6e7f(data.end_reason), "win_side", round_info.side, "match_time", function_ca7fd85837f273d5(), "win_team", function_36871511a3daaf83(round_info.win_team), "loss_team", function_36871511a3daaf83(round_info.loss_team)];
  dlog_recordevent("dlog_event_esports_round_end", esports_event);
}

function function_bfa8210f42ef1299() {
  esports_event = [];
  objectives = level.objectives ?? [];
  dlog_objectives = [];

  foreach(objective in objectives) {
    dlog_objectives[dlog_objectives.size] = function_dff3303815a0f67b(objective);
  }

  esports_event[esports_event.size] = "objectives_info";
  esports_event[esports_event.size] = dlog_objectives;
  dlog_name = "dlog_event_esports_objective_info";
  dlog_recordevent(dlog_name, esports_event);
}

function function_aa99b9d0fed2a15(esports_event, objective_data) {
  obj_team = objective_data.obj_team;
  esports_event[esports_event.size] = "objective_state_bomb";
  esports_event[esports_event.size] = ["is_bomb_picked_up", 0, "is_bomb_planted", 0, "is_bomb_defused", 0];
  esports_event[esports_event.size] = "objective_state_zone";
  esports_event[esports_event.size] = ["is_captured", obj_team != "none", "is_contested", self.stalemate, "tiers_captured", 0];
  return esports_event;
}

function function_8fb612b690c9567b(esports_event) {
  esports_event[esports_event.size] = "obj_name";
  esports_event[esports_event.size] = function_74a095d2a4ad581f();
  return esports_event;
}

function function_620853502d57df2e(esports_event, objective_data) {
  player = objective_data.credit_player;
  is_bomb_picked_up = 0;

  if(isDefined(player)) {
    is_bomb_picked_up = player.isbombcarrier;
  }

  esports_event[esports_event.size] = "objective_state_bomb";
  esports_event[esports_event.size] = ["is_bomb_picked_up", is_bomb_picked_up, "is_bomb_planted", level.bombplanted, "is_bomb_defused", level.bombdefused];
  esports_event[esports_event.size] = "objective_state_zone";
  esports_event[esports_event.size] = ["is_captured", 0, "is_contested", 0, "tiers_captured", 0];
  return esports_event;
}

function function_326fc38bab75ea2e(esports_event) {
  esports_event[esports_event.size] = "obj_name";
  esports_event[esports_event.size] = function_32cb8b3a5fad3cbe();
  return esports_event;
}

function function_3016f77c168fbcc2(esports_event, objective_data) {
  obj_team = objective_data.obj_team;
  tiers_captured = 0;

  if(isDefined(self.segmentupdate)) {
    tiers_captured = self.segmentupdate;
  }

  esports_event[esports_event.size] = "objective_state_bomb";
  esports_event[esports_event.size] = ["is_bomb_picked_up", 0, "is_bomb_planted", 0, "is_bomb_defused", 0];
  esports_event[esports_event.size] = "objective_state_zone";
  esports_event[esports_event.size] = ["is_captured", self.claimteam != "none" && self.claimteam != self.ownerteam, "is_contested", self.stalemate, "tiers_captured", tiers_captured];
  return esports_event;
}

function function_ffc3f5e8c25644e2(esports_event) {
  esports_event[esports_event.size] = "obj_name";
  esports_event[esports_event.size] = function_b5cc313ca04a37e2();
  return esports_event;
}

function function_9a77fdef94d6b615(data) {
  if(!isDefined(self.objidnum)) {
    return;
  }

  credit_player = data.credit_player;
  objective_entity = data.objective_entity;
  player_name = "none";
  obj_team = "none";

  if(isDefined(credit_player)) {
    player_name = function_5672229cb0b77937(credit_player);
    obj_team = function_36871511a3daaf83(credit_player.sessionteam);
  }

  esports_event = [];

  if(isDefined(level.var_72be8d3ca548cbce)) {
    objective_data = spawnStruct();
    objective_data.credit_player = credit_player;
    objective_data.obj_team = obj_team;
    esports_event = self[[level.var_72be8d3ca548cbce.var_5b4ad9edebb7d6bc]](esports_event, objective_data);
  }

  esports_event[esports_event.size] = "player_name";
  esports_event[esports_event.size] = player_name;
  esports_event[esports_event.size] = "obj_pos";
  esports_event[esports_event.size] = function_2074fb09e035d2f5(self.curorigin);
  esports_event[esports_event.size] = "obj_team";
  esports_event[esports_event.size] = obj_team;
  esports_event[esports_event.size] = "match_time";
  esports_event[esports_event.size] = function_ca7fd85837f273d5();

  if(isDefined(level.var_72be8d3ca548cbce)) {
    esports_event = self[[level.var_72be8d3ca548cbce.var_b268f3a70632843e]](esports_event);
  }

  if(!arraycontains(esports_event, "obj_name")) {
    esports_event[esports_event.size] = "obj_name";
    esports_event[esports_event.size] = "";
  }

  dlog_name = "dlog_event_esports_objective_state_changed";
  dlog_recordevent(dlog_name, esports_event);
}

function function_e0c22434f234b6ff(data) {
  player = data.player;
  esports_event = ["player_name", function_5672229cb0b77937(player)];
  player dlog_recordplayerevent("dlog_event_esports_player_disconnect", esports_event);
}

function function_88005784600df605(player) {
  player_origin = player.origin;
  player_angles = player getplayerangles();
  esports_event = ["player_name", function_5672229cb0b77937(player), "player_team", function_36871511a3daaf83(player.sessionteam), "match_time", function_ca7fd85837f273d5(), "origin", function_2074fb09e035d2f5(player_origin)];
  player dlog_recordplayerevent("dlog_event_esports_player_spawned", esports_event);
}

function function_1174927903961532(esports_event, data) {
  esports_event[11][esports_event[11].size] = "is_planter_kill";
  esports_event[11][esports_event[11].size] = 0;
  esports_event[11][esports_event[11].size] = "is_defuser_kill";
  esports_event[11][esports_event[11].size] = 0;
  esports_event[11][esports_event[11].size] = "is_ace_kill";
  esports_event[11][esports_event[11].size] = 0;
  esports_event[11][esports_event[11].size] = "is_rotation_kill";
  esports_event[11][esports_event[11].size] = function_d28414dcccdef40f();
  return esports_event;
}

function function_ac76dacbd31ecc61(esports_event, data) {
  attacker = data.attacker;

  if(!isDefined(attacker)) {
    return function_ad7ceeaf6ba719f9(esports_event, data);
  }

  victim = data.victim;
  attacker_modifiers = attacker.modifiers ?? [];
  esports_event[11][esports_event[11].size] = "is_planter_kill";
  esports_event[11][esports_event[11].size] = istrue(attacker_modifiers["killed_planter"]);
  esports_event[11][esports_event[11].size] = "is_defuser_kill";
  esports_event[11][esports_event[11].size] = istrue(attacker_modifiers["killed_defuser"]);
  esports_event[11][esports_event[11].size] = "is_ace_kill";
  esports_event[11][esports_event[11].size] = is_ace_kill(attacker, victim);
  esports_event[11][esports_event[11].size] = "is_rotation_kill";
  esports_event[11][esports_event[11].size] = 0;
  return esports_event;
}

function function_ad7ceeaf6ba719f9(esports_event, data) {
  esports_event[11][esports_event[11].size] = "is_planter_kill";
  esports_event[11][esports_event[11].size] = 0;
  esports_event[11][esports_event[11].size] = "is_defuser_kill";
  esports_event[11][esports_event[11].size] = 0;
  esports_event[11][esports_event[11].size] = "is_ace_kill";
  esports_event[11][esports_event[11].size] = 0;
  esports_event[11][esports_event[11].size] = "is_rotation_kill";
  esports_event[11][esports_event[11].size] = 0;
  return esports_event;
}

function function_da4a45823a9496d1(data) {
  victim = data.victim;
  victim_origin = victim.lastdeathpos;
  victim_angles = victim.lastdeathangles;
  attacker = data.attacker;

  if(isPlayer(attacker)) {
    attacker_origin = attacker.origin;
    attacker_angles = attacker getplayerangles();
    attacker_weapon = data.objweapon;
    attacker_modifiers = attacker.modifiers ?? [];
    var_b9a864db3f35452e = spawnStruct();
    var_b9a864db3f35452e.origin = attacker_origin;
    var_b9a864db3f35452e.angles = attacker_angles;
    var_b9a864db3f35452e.weapon = attacker_weapon;
    attacker_info = attacker function_90fc14bac7a8445e(var_b9a864db3f35452e);
    attacker_status_effects = attacker function_89e1d5bbb26c4140();
    attacker_in_victim_fov = utility::within_fov(victim_origin, victim_angles, attacker_origin, 0.4226);
    victim_in_attacker_fov = utility::within_fov(attacker_origin, attacker_angles, victim_origin, 0.4226);
    is_dead_silence_kill = 0;
    var_fd922dc8826e6e95 = attacker supers_mp::getcurrentsuper();

    if(isDefined(var_fd922dc8826e6e95) && attacker supers_mp::issuperinuse() && var_fd922dc8826e6e95.staticdata.ref == "super_deadsilence") {
      is_dead_silence_kill = 1;
    }

    kill_context = ["is_longshot_kill", istrue(attacker_modifiers["longshot"]), "is_pointblank_kill", istrue(attacker_modifiers["pointblank"]), "is_first_blood", istrue(attacker_modifiers["firstblood"]), "is_revenge_kill", istrue(attacker_modifiers["revenge"]), "is_wallbang", function_117d1244c559315e(data), "attacker_in_victim_fov", attacker_in_victim_fov, "victim_in_attacker_fov", victim_in_attacker_fov, "is_dead_silence_kill", is_dead_silence_kill];
    kill_distance = distance(attacker_origin, victim_origin);
  } else {
    attacker_info = [];
    attacker_status_effects = [];
    kill_context = [];
    kill_distance = 0;
  }

  victim_weapon = victim.lastweaponused;
  var_a44966b7adfae249 = spawnStruct();
  var_a44966b7adfae249.origin = victim_origin;
  var_a44966b7adfae249.angles = victim_angles;
  var_a44966b7adfae249.weapon = victim_weapon;
  victim_info = victim function_90fc14bac7a8445e(var_a44966b7adfae249);
  victim_status_effects = victim function_89e1d5bbb26c4140();
  kill_info = ["match_time", function_ca7fd85837f273d5(), "means_of_death", data.meansofdeath, "players_distance", kill_distance];
  esports_event = ["info", kill_info, "attacker", attacker_info, "attacker_status", attacker_status_effects, "victim", victim_info, "victim_status", victim_status_effects, "kill_context", kill_context];
  dlog_name = "dlog_event_esports_player_killed";

  if(isDefined(level.var_39bd08c9860c78a)) {
    esports_event = self[[level.var_39bd08c9860c78a.data_function]](esports_event, data);
  }

  victim dlog_recordplayerevent(dlog_name, esports_event);
}

function function_24b5b46f3e9be1d7(esports_event, persistent_data) {
  esports_event[esports_event.size] = "hill_time";
  esports_event[esports_event.size] = codcasterclientmatchdata::function_95cb984cadaccb47(0);
  esports_event[esports_event.size] = "contested_hill_time";
  esports_event[esports_event.size] = codcasterclientmatchdata::function_95cb984cadaccb47(12);
  return esports_event;
}

function function_4e78d42e032f294c(esports_event, persistent_data) {
  esports_event[esports_event.size] = "bombs_planted";
  esports_event[esports_event.size] = persistent_data["plants"];
  esports_event[esports_event.size] = "bombs_defused";
  esports_event[esports_event.size] = persistent_data["defuses"];
  esports_event[esports_event.size] = "sneak_defuses";
  esports_event[esports_event.size] = persistent_data["sneakDefuses"];
  return esports_event;
}

function function_b231d86a35a94e02(esports_event, persistent_data) {
  esports_event[esports_event.size] = "total_objectives_captured";
  esports_event[esports_event.size] = persistent_data["captures"];
  esports_event[esports_event.size] = "objective_tiers_contributed";
  esports_event[esports_event.size] = codcasterclientmatchdata::function_95cb984cadaccb47(8);
  return esports_event;
}

function function_67829c92d1bbf04c(data) {
  player = data.player;

  if(player iscodcaster()) {
    return;
  }

  persistent_data = player.pers;
  movement_data = function_505cb7b6689a1467(persistent_data);
  current_streak = persistent_data["cur_kill_streak"];
  var_63ffe58c18945602 = 0;

  if(isDefined(persistent_data["totalDistTraveled"])) {
    var_63ffe58c18945602 = float(persistent_data["totalDistTraveled"]);
  }

  esports_event = ["player_name", function_5672229cb0b77937(player), "kills", persistent_data["kills"], "deaths", persistent_data["deaths"], "assists", persistent_data["assists"], "score", persistent_data["score"], "highest_streak", persistent_data["longestStreak"], "shots_fired", player codcasterclientmatchdata::function_f9fcf44fd84c0ff0(0), "shots_hit", player codcasterclientmatchdata::function_f9fcf44fd84c0ff0(1), "shots_head", persistent_data["shotsHitHead"], "untraded_kills", player codcasterclientmatchdata::function_64cb217884a4811(5), "untraded_deaths", persistent_data["untradedDeaths"], "traded_kills", persistent_data["tradedKills"], "traded_deaths", persistent_data["tradedDeaths"], "inapplicable_traded_kills", persistent_data["inapplicableTradedKills"], "inapplicable_traded_deaths", persistent_data["inapplicableTradedDeaths"], "damage_dealt", player codcasterclientmatchdata::function_64cb217884a4811(1), "damage_taken", persistent_data["damageTaken"] ?? 0, "damage_healed", persistent_data["damageHealed"], "damage_friend", persistent_data["friendlyDamageDone"], "tacticals_used", persistent_data["tacticalsUsed"], "lethals_used", persistent_data["lethalsUsed"], "time_alive", persistent_data["total_time_alive"] == 0 ? function_ca7fd85837f273d5() : persistent_data["total_time_alive"], "distance_traveled", var_63ffe58c18945602, "average_speed", movement_data.average_speed, "percent_time_moving", movement_data.percent_time_moving, "dead_silence_time", int(persistent_data["deadSilenceTime"] / 1000)];
  dlog_name = "dlog_event_esports_player_match_end";

  if(isDefined(level.var_1fac80395abbf9c1)) {
    dlog_name = level.var_1fac80395abbf9c1.dlog_name;
    esports_event = player[[level.var_1fac80395abbf9c1.data_function]](esports_event, persistent_data);
  }

  player dlog_recordplayerevent(dlog_name, esports_event);
  player.sent_telemetry.match_end = 1;
}

function function_b3b72727debaafe3() {
  all_events = [];

  foreach(player in level.players) {
    if(!isDefined(player) || player iscodcaster()) {
      continue;
    }

    persistent_data = player.pers;
    esports_event = ["player_name", function_5672229cb0b77937(player), "origin", function_2074fb09e035d2f5(player.origin), "viewangles", function_2074fb09e035d2f5(player getplayerangles())];

    if(isDefined(level.var_32c2e4307c239fed)) {
      esports_event = player[[level.var_32c2e4307c239fed.data_function]](esports_event);
    }

    player_event = spawnStruct();
    player_event.player = player;
    player_event.event = esports_event;
    all_events[all_events.size] = player_event;
  }

  dlog_name = "dlog_event_esports_player_interval_info";

  if(isDefined(level.var_32c2e4307c239fed)) {
    dlog_name = level.var_32c2e4307c239fed.dlog_name;
  }

  foreach(player_event in all_events) {
    player = player_event.player;

    if(!isDefined(player)) {
      continue;
    }

    player dlog_recordplayerevent(dlog_name, player_event.event);
    waitframe();
  }
}

function function_44036b1b53db17a3(esports_event, persistent_data, var_64960bafef97ac0e) {
  esports_event[esports_event.size] = "bombs_planted";
  esports_event[esports_event.size] = persistent_data["plants"] - var_64960bafef97ac0e.bombs_planted;
  esports_event[esports_event.size] = "bombs_defused";
  esports_event[esports_event.size] = persistent_data["defuses"] - var_64960bafef97ac0e.bombs_defused;
  esports_event[esports_event.size] = "sneak_defuses";
  esports_event[esports_event.size] = persistent_data["sneakDefuses"] - var_64960bafef97ac0e.sneak_defuses;
  return esports_event;
}

function function_260f1fdd9e76c5b1(esports_event, persistent_data, var_64960bafef97ac0e) {
  esports_event[esports_event.size] = "tiers_captured";
  esports_event[esports_event.size] = codcasterclientmatchdata::function_95cb984cadaccb47(8) - var_64960bafef97ac0e.tiers_captured;
  return esports_event;
}

function function_432322771c66415d(data) {
  player = data.player;

  if(player iscodcaster() || !game_utility_mp::isroundbased()) {
    return;
  }

  player function_2a55e89fd87597d9();
  persistent_data = player.pers;
  var_64960bafef97ac0e = player.var_64960bafef97ac0e;
  current_streak = persistent_data["cur_kill_streak"];
  movement_data = player function_d60038199f548f7c();
  distance_traveled = 0;

  if(isDefined(persistent_data["totalDistTraveled"])) {
    distance_traveled = float(persistent_data["totalDistTraveled"]);
  }

  esports_event = ["player_name", function_5672229cb0b77937(player), "round_number", function_fb7b1126ae550e6(), "round_won", isDefined(player.team) && data.winner == player.team ? 1 : 0, "kills", persistent_data["kills"] - var_64960bafef97ac0e.kills, "deaths", persistent_data["deaths"] - var_64960bafef97ac0e.deaths, "assists", persistent_data["assists"] - var_64960bafef97ac0e.assists, "score", persistent_data["score"] - var_64960bafef97ac0e.score, "highest_streak", persistent_data["longestStreak"], "shots_fired", player codcasterclientmatchdata::function_f9fcf44fd84c0ff0(0) - var_64960bafef97ac0e.shots_fired, "shots_hit", player codcasterclientmatchdata::function_f9fcf44fd84c0ff0(1) - var_64960bafef97ac0e.shots_hit, "shots_head", persistent_data["shotsHitHead"] - var_64960bafef97ac0e.shots_head, "untraded_kills", player codcasterclientmatchdata::function_64cb217884a4811(5) - var_64960bafef97ac0e.untraded_kills, "untraded_deaths", persistent_data["untradedDeaths"] - var_64960bafef97ac0e.untraded_deaths, "traded_kills", persistent_data["tradedKills"] - var_64960bafef97ac0e.traded_kills, "traded_deaths", persistent_data["tradedDeaths"] - var_64960bafef97ac0e.traded_deaths, "inapplicable_traded_kills", persistent_data["inapplicableTradedKills"] - var_64960bafef97ac0e.inapplicable_traded_kills, "inapplicable_traded_deaths", persistent_data["inapplicableTradedDeaths"] - var_64960bafef97ac0e.inapplicable_traded_deaths, "damage_dealt", player codcasterclientmatchdata::function_64cb217884a4811(1) - var_64960bafef97ac0e.damage_dealt, "damage_taken", (persistent_data["damageTaken"] ?? 0) - var_64960bafef97ac0e.damage_taken, "damage_healed", persistent_data["damageHealed"] - var_64960bafef97ac0e.damage_healed, "damage_friend", persistent_data["friendlyDamageDone"] - var_64960bafef97ac0e.damage_friend, "tacticals_used", persistent_data["tacticalsUsed"] - var_64960bafef97ac0e.tacticals_used, "lethals_used", persistent_data["lethalsUsed"] - var_64960bafef97ac0e.lethals_used, "time_alive", (persistent_data["total_time_alive"] == 0 ? function_ca7fd85837f273d5() : persistent_data["total_time_alive"]) - var_64960bafef97ac0e.time_alive, "distance_traveled", distance_traveled - var_64960bafef97ac0e.distance_traveled, "average_speed", movement_data.average_speed, "percent_time_moving", movement_data.percent_time_moving, "dead_silence_time", int((persistent_data["deadSilenceTime"] - var_64960bafef97ac0e.dead_silence_time) / 1000)];
  dlog_name = "dlog_event_esports_player_round_end";

  if(isDefined(level.var_b4b9c66cafed6a82)) {
    dlog_name = level.var_b4b9c66cafed6a82.dlog_name;
    esports_event = player[[level.var_b4b9c66cafed6a82.data_function]](esports_event, persistent_data, var_64960bafef97ac0e);
  }

  player dlog_recordplayerevent(dlog_name, esports_event);
  player.sent_telemetry.round_end = 1;
}

function function_38fd79240bb653c(data) {
  player = data.player;

  if(player iscodcaster()) {
    return;
  }

  struct = data.struct;
  killstreaks = [struct.loadoutkillstreak1, struct.loadoutkillstreak2, struct.loadoutkillstreak3];
  field_upgrades = [struct.loadoutfieldupgrade1, struct.loadoutfieldupgrade2];
  perks = struct.loadoutperks;
  primary_weapon_attachments = ["none"];

  if(struct.loadoutprimaryattachments.size > 0) {
    primary_weapon_attachments = struct.loadoutprimaryattachments;
  }

  secondary_weapon_attachments = ["none"];

  if(struct.loadoutsecondaryattachments.size > 0) {
    secondary_weapon_attachments = struct.loadoutsecondaryattachments;
  }

  if(level.tertiaryweaponslotenabled) {}

  esports_event = ["player_name", function_5672229cb0b77937(player), "primary_weapon", struct.loadoutprimary, "primary_weapon_attachments", primary_weapon_attachments, "secondary_weapon", struct.loadoutsecondary, "secondary_weapon_attachments", secondary_weapon_attachments, "primary_grenade", struct.loadoutequipmentprimary, "secondary_grenade", struct.loadoutequipmentsecondary, "field_upgrades", field_upgrades, "streaks", killstreaks, "perks", perks, "match_time", function_ca7fd85837f273d5()];
  player dlog_recordplayerevent("dlog_event_esports_player_loadout_changed", esports_event);
}