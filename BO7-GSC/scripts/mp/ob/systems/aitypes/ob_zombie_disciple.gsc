/****************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\ob\systems\aitypes\ob_zombie_disciple.gsc
****************************************************************/

#using scripts\mp\agents\agent_utils.gsc;
#using scripts\common\utility;

#namespace namespace_a072f92ec261c8;

function precache(classname, aitypescriptbundle) {
  aitypes = agent_utils::function_a1bcd6f672257d86("zombie_base");
  level.var_c9fa5883a2c15ba5 = utility::array_random(aitypes);
}