/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10fc90cf1c8323d.gsc
*********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e5955489130144c8;

function private autoexec __init__system__() {
  system::register("exit_strategy", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("exit_strategy", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function validation() {
  if(utility::issharedfuncdefined("exit_strategy", #"hash_c2ad3b622a5c3d9a")) {
    return utility::callsharedfunc("exit_strategy", #"hash_c2ad3b622a5c3d9a");
  }

  return 0;
}

function function_817d950dda3d14a() {
  if(utility::issharedfuncdefined("exit_strategy", #"activation")) {
    utility::callsharedfunc("exit_strategy", #"activation");
  }
}