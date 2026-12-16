/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_55802a653d22e443.gsc
**********************************************/

#using scripts\mp\common\perks\zombie\zombie_perks.gsc;
#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_a6d69292816b1543;

function private autoexec __init__system__() {
  system::register(#"hash_b93845b982c2109e", undefined, &function_a13e81fdeffe945e, undefined);
}

function function_a13e81fdeffe945e() {
  level thread function_5c5b4fa086ebd347();
}

function function_5c5b4fa086ebd347() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"no_perks", &function_b6d36c5b3dc10317, &function_87a5cbd52fa99eb2);
}

function function_b6d36c5b3dc10317() {
  callback::add(#"player_spawned", &on_player_spawned);
  level.var_c139731c583cae6b = 1;

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player_id = player getentitynumber();
      level.var_f49c7a329d0512d[player_id] = player zombie_perks::function_9cd609120f472112();
      player zombie_perks::function_89001bef9994a3cb();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_87a5cbd52fa99eb2() {
  callback::remove(#"player_spawned", &on_player_spawned);
  level.var_c139731c583cae6b = undefined;

  foreach(player in level.players) {
    if(isPlayer(player)) {
      player_id = player getentitynumber();

      foreach(perk in level.var_f49c7a329d0512d[player_id]) {
        player zombie_perks::give_perk(perk);
      }
    }
  }

  wait 1;

  iprintlnbold("<dev string:x4c>");
}

function private on_player_spawned(params) {
  self notify(#"hash_a6ed485b71929684");
  self endon(#"hash_a6ed485b71929684");
  self endon(#"death_or_disconnect");
  wait 0.5;

  if(isPlayer(self)) {
    player_id = self getentitynumber();
    level.var_f49c7a329d0512d[player_id] = zombie_perks::function_9cd609120f472112();
    zombie_perks::function_89001bef9994a3cb();
  }
}