/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_296f1781c80149cd.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\callbacks;
#using scripts\mp\gametypes\common;
#using scripts\mp\utility\teams;
#using scripts\mp\weapons;

#namespace specialty_nearby_movement_buff;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_96dc08f4e8f2d042);
}

function private function_96dc08f4e8f2d042(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_nearby_movement_buff", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;
  player.var_512a49870e8b106f = player.var_9842326056fd7207.var_512a49870e8b106f;
  player.var_759e2f5442be7ff7 = player.var_9842326056fd7207.var_759e2f5442be7ff7;
  player thread function_2945835091d33ab2();
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player.var_512a49870e8b106f = undefined;
  player.var_759e2f5442be7ff7 = undefined;
  player notify(#"hash_2ee4118fe786e9ef");
}

function function_2945835091d33ab2() {
  player = self;
  player endon(#"hash_2ee4118fe786e9ef");
  player endon(#"death_or_disconnect");
  level endon(#"game_ended");

  if(!isDefined(player.perks["specialty_nearby_movement_buff"])) {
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
      if(distance2dsquared(player.origin, player_nearby.origin) <= var_91d716ba2635c5b8) {
        player_nearby thread function_924a2727bb54e481(player.var_512a49870e8b106f, player.var_759e2f5442be7ff7);
      }
    }

    wait 1;
  }
}

function function_924a2727bb54e481(var_207c20826bdc099c, var_86e98d863571c950) {
  player = self;
  player notify(#"hash_986e84b2c92548f9");
  player endon(#"hash_986e84b2c92548f9");
  level endon(#"game_ended");

  if(!isDefined(player) || !isDefined(var_207c20826bdc099c) || !isDefined(var_86e98d863571c950)) {
    return;
  }

  if(!player common::function_8ff835bf23198a0("nearbyMovBuffSpeedScalar")) {
    player common::function_ac4bf3256b2545e3("nearbyMovBuffSpeedScalar", var_207c20826bdc099c);
    player weapons::updatemovespeedscale();
    player namespace_9d8e359c3b1041e5::activateperksharedfunc("specialty_grenadier");
  }

  wait var_86e98d863571c950;

  if(!isDefined(player)) {
    return;
  }

  if(!player common::function_8ff835bf23198a0("nearbyMovBuffSpeedScalar")) {
    return;
  }

  player common::function_d85a92c557ea5a52("nearbyMovBuffSpeedScalar");
  player weapons::updatemovespeedscale();
}