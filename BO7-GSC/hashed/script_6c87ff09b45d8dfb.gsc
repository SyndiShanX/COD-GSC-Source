/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6c87ff09b45d8dfb.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_14011a495dbcb9ce;

function private autoexec __init__system__() {
  system::register("on_the_house", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("on_the_house", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  thread powerups::powerup_activate("free_perk");
}

function validation() {
  return true;
}