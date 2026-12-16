/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_546f0a98f2eff43.gsc
*********************************************/

#using scripts\common\callbacks;

#namespace specialty_see_red_dot_grapple;

function autoexec preinit() {
  level callback::add(#"register_perk", &registerspecialty);

  if(getdvarint(@ "hash_654fd242084be777", 0) == 0) {
    level callback::add("on_grapple_pulling_start", &function_17da84fdf0008ba6);
  }
}

function registerspecialty(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_see_red_dot_grapple", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function function_6ce37c33262c0eae() {}

function function_eff5d9a49fdbc5cd() {}

function function_17da84fdf0008ba6(params) {
  player = self;
  player thread function_746b6971f76c8a0d();
}

function function_746b6971f76c8a0d() {
  player = self;
  level endon(#"game_ended");
  player endon(#"disconnect");
  players_nearby = getplayersinradius(player.origin, 1400, 1400, 0, player);
  teams_nearby = [];

  foreach(player_nearby in players_nearby) {
    if(player.team == player_nearby.team) {
      continue;
    }

    if(!isDefined(player_nearby.perks["specialty_see_red_dot_grapple"])) {
      continue;
    }

    teams_nearby = arraycombineunique(teams_nearby, [player_nearby.team]);
  }

  if(teams_nearby.size <= 0) {
    return;
  }

  player function_7b4f73a93178f87d(6, teams_nearby, player, 1);
  waitframe();
  player function_71c7c5be98d11198(teams_nearby, 1000, 1);
  player function_7b4f73a93178f87d(6, teams_nearby, player, 0);
}