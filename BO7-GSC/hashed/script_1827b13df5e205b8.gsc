/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1827b13df5e205b8.gsc
**********************************************/

#using scripts\common\utility;

#namespace namespace_8b4e47056228bec6;

function main() {
  level thread function_4d3bfa800f12e4d8();
}

function function_4d3bfa800f12e4d8() {
  level endon(#"game_ended");
  level utility::flag_wait("door_house2_f");
  activateworldevent("we_lgt_garage_flicker");
  wait 2;
  deactivateworldevent("we_lgt_garage_flicker");
  activateworldevent("we_lgt_garage");
}