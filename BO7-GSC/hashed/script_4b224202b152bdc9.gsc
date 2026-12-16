/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4b224202b152bdc9.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\mp\utility\outline;
#using scripts\mp\utility\player;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\teams;

#namespace specialty_downed_enemy_outline;

function private autoexec preinit() {
  level callback::add(#"register_perk", &function_74809e5f60bff148);
  level callback::add(#"player_laststand", &function_3a49debcd5f98521);
  level callback::add(#"player_laststand_exit", &removeoutline);
}

function private function_74809e5f60bff148(params) {
  if(isDefined(params.var_bf34439fc0ca3cec)) {
    level[[params.var_bf34439fc0ca3cec]]("specialty_downed_enemy_outline", &function_6ce37c33262c0eae, &function_eff5d9a49fdbc5cd, []);
  }
}

function private function_6ce37c33262c0eae() {
  player = self;

  if(isDefined(player.var_9842326056fd7207)) {
    player.var_471a4d7193221a28 = player.var_9842326056fd7207.var_52c971d9054a1776 * player.var_9842326056fd7207.var_52c971d9054a1776;
    player.var_f920742efc47fdd3 = player.var_9842326056fd7207.var_c29f7107e26bc0d8 ?? "sat_outline_nodepth_downed_enemy";
  }
}

function private function_eff5d9a49fdbc5cd() {
  player = self;
  player.var_471a4d7193221a28 = undefined;
  player.var_f920742efc47fdd3 = undefined;
}

function private function_3a49debcd5f98521(params) {
  victim = self;

  if(!isPlayer(params.attacker)) {
    return;
  }

  if(player_utility::isfriendly(victim.team, params.attacker)) {
    return;
  }

  victim thread function_10eee6c3b8b49fd9(params.attacker);
}

function private function_10eee6c3b8b49fd9(attacker) {
  victim = self;
  victim endon(#"hash_4540ab1734233790");
  victim endon(#"disconnected");
  level endon(#"game_ended");

  while(player::isinlaststand(victim)) {
    var_d5a224a9b2ebe217 = [];
    outlineasset = "sat_outline_nodepth_downed_enemy";
    var_55554833a573d2d3 = [];

    if(teams::function_b00ab7e503f33379(attacker.team, "alivePlayers")) {
      var_55554833a573d2d3 = teams::getteamdata(attacker.team, "alivePlayers");
    }

    foreach(p in var_55554833a573d2d3) {
      if(!isDefined(p)) {
        continue;
      }

      if(!isDefined(p.perks["specialty_downed_enemy_outline"])) {
        continue;
      }

      if(!isDefined(p.var_471a4d7193221a28)) {
        continue;
      }

      if(distance2dsquared(p.origin, victim.origin) > p.var_471a4d7193221a28) {
        continue;
      }

      if(var_d5a224a9b2ebe217.size == 0 && isDefined(p.var_f920742efc47fdd3)) {
        outlineasset = p.var_f920742efc47fdd3;
      }

      var_d5a224a9b2ebe217[var_d5a224a9b2ebe217.size] = p;
    }

    if(isDefined(victim.var_c28ab510c06c5f70)) {
      outline::outlinedisable(victim.var_c28ab510c06c5f70, victim);
      victim.var_c28ab510c06c5f70 = undefined;
    }

    if(var_d5a224a9b2ebe217.size > 0) {
      outlineid = outline::function_cc0ba57bbdf62b90(victim, var_d5a224a9b2ebe217, outlineasset, "level_script");
      victim.var_c28ab510c06c5f70 = outlineid;
    }

    wait 1;
  }
}

function private removeoutline(params) {
  victim = self;

  if(isDefined(victim.var_c28ab510c06c5f70)) {
    victim notify(#"hash_4540ab1734233790");
    outline::outlinedisable(victim.var_c28ab510c06c5f70, victim);
    victim.var_c28ab510c06c5f70 = undefined;
  }
}