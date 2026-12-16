/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_764691b6e910fd4.gsc
*********************************************/

#using script_7381472113d2aa0b;
#using scripts\common\callbacks;

#namespace analytics_ai;

function init() {
  assert(level.var_f72e312e8d48a549);
  callback::add("on_agent_spawned", &on_ai_spawn);
  callback::add(#"on_ai_killed", &on_ai_killed);
}

function private on_ai_spawn(params) {
  ent = params.agent;

  if(!isDefined(ent)) {
    return;
  }

  state = 0;
  data = ent.agent_type;
  analytics::function_8a366d2fb782aedb("agent_spawn", ent, state, data);

  if(level.gametypebundle.var_af98e016afcd1c81) {
    analytics::function_8a366d2fb782aedb("agent_team", ent, state, ent.team);
  }
}

function private on_ai_killed(params) {
  ent = self;

  if(!isDefined(ent)) {
    return;
  }

  attacker = params.eattacker;
  attacker_weapon_name = analytics::function_70d5ce15078d923a(params, ent, attacker);
  state = 0;
  analytics::function_8a366d2fb782aedb("agent_down", ent, state, attacker_weapon_name);
}