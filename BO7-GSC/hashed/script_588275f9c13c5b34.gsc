/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_588275f9c13c5b34.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_5097da01430f1fd1;

function private autoexec __init__system__() {
  system::register("kill_joy", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("kill_joy", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  thread powerups::powerup_activate("insta_kill");
}

function validation() {
  return true;
}