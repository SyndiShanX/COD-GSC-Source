/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f574d15049dd8bc.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_e8566cbb070d6299;

function private autoexec __init__system__() {
  system::register("immolation_liquidation", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("immolation_liquidation", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  thread powerups::powerup_activate("fire_sale");
}

function validation() {
  return true;
}