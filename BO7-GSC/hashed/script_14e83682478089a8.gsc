/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_14e83682478089a8.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\playerhealth;

#namespace namespace_93b4a85129505e06;

function private autoexec __init__system__() {
  system::register(#"hash_cacba369694765bd", undefined, &function_d6e308bea9ee177d, undefined);
}

function function_d6e308bea9ee177d() {
  level thread function_3a738ae9c9c6ef1a();
}

function function_3a738ae9c9c6ef1a() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"no_health_regen", &function_3d6a176cf418a488, &function_7024ae6d4c3fae5f);
}

function function_3d6a176cf418a488() {
  level.healthregendisabled = 1;

  if(!callback::exists("on_relic_challenge_objective_updated", &function_90fbd895de4e36d6)) {
    callback::add("on_relic_challenge_objective_updated", &function_90fbd895de4e36d6);
  }

  callback::add(#"player_spawned", &on_player_spawned);

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player playerhealth::function_5be24c25b7e649ba(1);
    }
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_7024ae6d4c3fae5f() {
  level.healthregendisabled = undefined;
  callback::remove("on_relic_challenge_objective_updated", &function_90fbd895de4e36d6);
  callback::remove(#"player_spawned", &on_player_spawned);

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player playerhealth::function_5be24c25b7e649ba(0);
    }
  }

  wait 1;

  iprintlnbold("<dev string:x53>");
}

function private function_90fbd895de4e36d6(params) {
  foreach(player in level.players) {
    if(isalive(player) && !player.inlaststand) {
      player.health = player.maxhealth;
    }
  }
}

function private on_player_spawned(params) {
  self endon(#"death_or_disconnect");
  playerhealth::function_5be24c25b7e649ba(1);
}