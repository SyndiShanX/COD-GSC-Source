/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5748b94ba1263a19.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_f4118a7f2e7426d4;

function private autoexec __init__system__() {
  system::register("cache_back", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("cache_back", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  thread powerups::powerup_activate("full_ammo");
}

function validation() {
  return true;
}