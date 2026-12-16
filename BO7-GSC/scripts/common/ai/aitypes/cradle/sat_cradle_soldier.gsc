/*******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\common\ai\aitypes\cradle\sat_cradle_soldier.gsc
*******************************************************************/

#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace sat_cradle_soldier;

function precache(classname, aitypescriptbundle) {
  if(isDefined(level.var_38d3d97472904f83)) {
    return;
  }

  level.var_38d3d97472904f83 = 1;
  level._effect["sat_cradle_death"] = loadfxasset("vfx_sat_wc_ai_cradle_soldier_death_01");
  level._effect["vfx_sat_wc_spark_multi_ch_02"] = loadfxasset("vfx_sat_wc_spark_multi_ch_02");
  level callback::add("on_agent_spawned", &function_29187d83fc8b1650);
}

function private function_29187d83fc8b1650(params) {
  agent = params.agent;

  if(issubstr(agent.agent_type, "sat_ob_enemy") && issubstr(agent.agent_type, "_cradle")) {
    self.var_7bd2fc702f01b407 = 1;
    self.var_ea900b480a55e803 = &function_e2e17aca73007dfb;
    self.helmetshatterfx = level._effect["vfx_sat_wc_spark_multi_ch_02"];
  }
}

function private function_e2e17aca73007dfb(corpseent) {
  corpseent endon(#"death");
  wait 0.9;
  explosionfx = utility::getfx("sat_cradle_death");

  if(explosionfx) {
    playFX(explosionfx, corpseent.origin);
  }

  if(corpseent) {
    corpseent delete();
  }
}