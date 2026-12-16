/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e201e31212eaecb.gsc
**********************************************/

#using scripts\mp\zm\systems\loot_drops.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;

#namespace namespace_88ab87e702dfcbfe;

function private autoexec __init__system__() {
  system::register("dead_drop", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("dead_drop", "time", 300, &enable, &disable, &validation);
  namespace_540fdcba6b27a70d::function_935f8b619d093b69(&function_3137cdefa952fbf3);
}

function enable() {}

function disable() {}

function validation() {
  return true;
}

function function_3137cdefa952fbf3(params) {
  if(isPlayer(params.eattacker) && params.eattacker bgb::is_enabled("dead_drop")) {
    return true;
  }

  return false;
}