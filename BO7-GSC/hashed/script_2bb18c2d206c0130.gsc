/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2bb18c2d206c0130.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\utility\perk;
#using scripts\mp\utility\teams;

#namespace specialty_faster_mantle_scalar_spread;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_a10eeba48fafb34f);
}

function private function_a10eeba48fafb34f(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_faster_mantle_scalar_spread", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;

  if(!isPlayer(player)) {
    return;
  }

  player thread function_6f87e0ffaa9422ae();
}

function function_6f87e0ffaa9422ae() {
  player = self;
  player endon(#"death_or_disconnect");
  player endon(#"hash_401de37a89871b4a");
  level endon(#"game_ended");

  if(!isDefined(player.perks["specialty_faster_mantle_scalar_spread"])) {
    return;
  }

  pingradius = 985;
  var_91d716ba2635c5b8 = pingradius * pingradius;

  while(true) {
    var_6c055725c892f48d = [];

    if(teams::function_b00ab7e503f33379(player.team, "alivePlayers")) {
      var_6c055725c892f48d = teams::getteamdata(player.team, "alivePlayers");
    }

    foreach(player_nearby in var_6c055725c892f48d) {
      if(player_nearby == player) {
        continue;
      }

      if(distance2dsquared(player.origin, player_nearby.origin) <= var_91d716ba2635c5b8) {
        player_nearby thread function_287935357d4e429b(player);
      }
    }

    wait 1;
  }
}

function function_287935357d4e429b(var_1745d520afa98051) {
  player = self;
  player notify(#"hash_e1a59a8dfbc6a5a");
  player endon(#"hash_e1a59a8dfbc6a5a");
  level endon(#"game_ended");

  if(!isDefined(player)) {
    return;
  }

  if(isDefined(var_1745d520afa98051.perks["specialty_faster_mantle_scalar_spread"])) {
    if(!isDefined(player.perks["specialty_faster_mantle_scalar"])) {
      player perk::giveperk("specialty_faster_mantle_scalar");
    }
  }

  wait 10;

  if(!isDefined(player)) {
    return;
  }

  if(!isDefined(player.perks["specialty_faster_mantle_scalar"])) {
    return;
  }

  player perk::removeperk("specialty_faster_mantle_scalar");
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player notify(#"hash_401de37a89871b4a");
}