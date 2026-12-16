/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6b0b112afccb0999.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\powerups;
#using scripts\common\system;

#namespace namespace_835d32782368eb84;

function private autoexec __init__system__() {
  system::register("whos_keeping_score", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("whos_keeping_score", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  thread powerups::powerup_activate("double_points");
}

function validation() {
  return true;
}