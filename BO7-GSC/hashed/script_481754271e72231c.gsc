/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_481754271e72231c.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_e8566cbb070d6299;

function private autoexec __init__system__() {
  system::register("immolation_liquidation", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("immolation_liquidation", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  thread powerups::powerup_activate("fire_sale");
}

function validation() {
  return true;
}