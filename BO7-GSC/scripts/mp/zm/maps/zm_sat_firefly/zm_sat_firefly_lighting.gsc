/*************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_lighting.gsc
*************************************************************************/

#using scripts\common\utility;

#namespace namespace_639712c2e4cf3b27;

function main() {
  level thread function_3f31de061733d510();
}

function function_3f31de061733d510() {
  level endon(#"game_ended");
  utility::flag_wait("doorbuy_sunken_brothel_bought");
  activateworldevent("we_lgt_ruby_rabbit");
}