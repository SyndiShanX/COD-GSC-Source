/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2958cf46654f90e9.gsc
**********************************************/

#using script_7df061afe12b8318;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;

#namespace namespace_ded2d35ac5e891d4;

function private autoexec __init__system__() {
  system::register("wall_to_wall_clearance", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("wall_to_wall_clearance", "time", 30, &enable, &disable, &validation);
}

function enable() {
  Wallbuy::function_94a153f3cabccdbb(&function_363693c043b9ad6f);
}

function disable() {
  Wallbuy::function_e123b2e2d54943a8(&function_363693c043b9ad6f);
}

function validation() {
  return true;
}

function function_363693c043b9ad6f(var_a55bab15779256e2) {
  return 10;
}