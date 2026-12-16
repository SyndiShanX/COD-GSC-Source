/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7d400846e83aee9a.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\callbacks;
#using scripts\mp\parachute;

#namespace specialty_detect_enemy_use_dot;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_56977b5743e294b6);
  level callback::add(#"hash_8daeabb90e45c6bc", &onkioskpurchase);
  level callback::add(#"hash_906ce08d1b0ca8ce", &onkioskpurchase);
  level callback::add(#"hash_5da51e054f563a20", &oncontractstart);
}

function private function_56977b5743e294b6(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_detect_enemy_use_dot", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;
  player.var_35f71c7947d83fa1 = 1;
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player.var_35f71c7947d83fa1 = undefined;
}

function private onkioskpurchase(params) {
  player = self;

  if(!isPlayer(player)) {
    return;
  }

  player function_609e9d6d7f9935ff();
}

function private oncontractstart(params) {
  player = params.task.var_ca369031b554da2f;

  if(!isPlayer(player)) {
    return;
  }

  player function_609e9d6d7f9935ff();
}

function function_609e9d6d7f9935ff() {
  player = self;
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");
  pingradius = 4724;
  var_23ab5d69f36a55cd = parachute::getc130height();
  pingduration = level.br_circle.var_218f8c7ea7365164 ?? 1000;
  var_6c055725c892f48d = [];

  if(teams::function_b00ab7e503f33379(player.team, "players")) {
    var_6c055725c892f48d = teams::getteamdata(player.team, "players");
  }

  pingorigin = (player.origin[0], player.origin[1], level.br_level.var_cd92896f34e2d8ef ?? -100);
  players_nearby = getplayersinradius(pingorigin, pingradius, var_23ab5d69f36a55cd, 0, var_6c055725c892f48d);
  teams_nearby = [];

  foreach(player_nearby in players_nearby) {
    if(isDefined(player_nearby.perks["specialty_detect_enemy_use_dot"])) {
      teams_nearby = arraycombineunique(teams_nearby, [player_nearby.team]);
    }
  }

  if(teams_nearby.size <= 0) {
    return;
  }

  player function_7b4f73a93178f87d(6, teams_nearby, player, 1);
  waitframe();
  player function_71c7c5be98d11198(teams_nearby, pingduration, 1);
  player function_7b4f73a93178f87d(6, teams_nearby, player, 0);
}