/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_59a3bcefeada71b9.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_f4118a7f2e7426d4;

function private autoexec __init__system__() {
  system::register("cache_back", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("cache_back", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  thread powerups::powerup_activate("full_ammo");
}

function validation() {
  return true;
}