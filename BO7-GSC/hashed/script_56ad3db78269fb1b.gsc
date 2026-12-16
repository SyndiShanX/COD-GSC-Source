/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_56ad3db78269fb1b.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_14011a495dbcb9ce;

function private autoexec __init__system__() {
  system::register("on_the_house", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("on_the_house", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  thread powerups::powerup_activate("free_perk");
}

function validation() {
  return true;
}