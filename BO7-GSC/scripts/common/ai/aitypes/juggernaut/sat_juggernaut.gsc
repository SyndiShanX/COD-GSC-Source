/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\juggernaut\sat_juggernaut.gsc
*******************************************************************/

#using scripts\common\callbacks;

#namespace sat_juggernaut;

function precache(classname, aitypescriptbundle) {
  if(!level callback::exists("on_agent_spawned", &function_29187d83fc8b1650)) {
    level callback::add("on_agent_spawned", &function_29187d83fc8b1650);
  }
}

function function_cba43c8c4d7a4805(agent) {
  return issubstr(agent.agent_type, "sat_ob_enemy_specialist_jugg_minigun") || issubstr(agent.agent_type, "sat_ob_enemy_cradle_specialist_jugg_minigun") || issubstr(agent.agent_type, "sat_ob_enemy_specialist_jugg_minigun_hunt") || issubstr(agent.agent_type, "sat_ob_enemy_hvt_jugg_minigun") || issubstr(agent.agent_type, "sat_ob_enemy_cradle_hvt_jugg_minigun");
}

function private function_29187d83fc8b1650(params) {
  agent = params.agent;

  if(!function_cba43c8c4d7a4805(agent)) {
    return;
  }

  self.allowpain = 1;
  self.minpaindamage = 15;
  self.var_2ffc71aa3aa17005 = 750;
  self.var_cf5b234b05d52123 = 30;
}