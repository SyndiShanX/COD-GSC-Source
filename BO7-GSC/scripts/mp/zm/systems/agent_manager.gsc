/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\agent_manager.gsc
***************************************************/

#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\mp_agent;

#namespace agent_manager;

function spawn_agent(var_bc661ad67960c4e3, position, angles = (0, 0, 0), team = zm_utility::function_bd2c15d9f0354e97()) {
  var_bc661ad67960c4e3 = function_b3988325430ce242(var_bc661ad67960c4e3) ?? var_bc661ad67960c4e3;
  agent = mp_agent::spawnnewagentaitype(var_bc661ad67960c4e3, position, angles, team);
  return agent;
}