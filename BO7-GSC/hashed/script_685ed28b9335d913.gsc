/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_685ed28b9335d913.gsc
**********************************************/

#using script_7381472113d2aa0b;
#using scripts\common\callbacks;

#namespace analytics_player;

function init() {
  assert(level.var_f72e312e8d48a549);
  callback::add(#"player_spawned", &on_player_spawn);
  callback::add(#"player_death", &on_player_death);
}

function private on_player_spawn(params) {
  player = self;

  if(!isDefined(player)) {
    return;
  }

  analytics::addevent("player_spawned", player getorigin(), 0, "", player);

  if(level.gametypebundle.var_af98e016afcd1c81) {
    analytics::addevent("player_team", player getorigin(), 0, player.team, player);
  }

  if(level.gametypebundle.var_fde50792af73df24) {
    if(isDefined(player.sessionsquadid)) {
      analytics::addevent("player_squad", player getorigin(), 0, "" + player.sessionsquadid, player);
    }
  }
}

function private on_player_death(params) {
  player = self;

  if(!isDefined(player)) {
    return;
  }

  attacker = params.eattacker;
  attacker_weapon_name = analytics::function_70d5ce15078d923a(params, player, attacker);
  state = analytics::_getdeathstatecode(params.deathtype);
  analytics::function_8a366d2fb782aedb("down", player, state, attacker_weapon_name);
}