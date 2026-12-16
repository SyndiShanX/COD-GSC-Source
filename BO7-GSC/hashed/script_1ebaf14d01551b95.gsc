/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ebaf14d01551b95.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;

#namespace namespace_2a20560bc3d28330;

function private autoexec __init__system__() {
  system::register("mr_peeks", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("mr_peeks", "activated", 1, undefined, undefined, &validation, &activation);
}

function validation() {
  return true;
}

function activation() {}