/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1e9ce15a33808b9d.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e5955489130144c8;

function private autoexec __init__system__() {
  system::register("exit_strategy", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("exit_strategy", "activated", 1, undefined, undefined, &validation, &activation);
}

function validation() {
  if(utility::issharedfuncdefined("exit_strategy", #"hash_c2ad3b622a5c3d9a")) {
    return utility::callsharedfunc("exit_strategy", #"hash_c2ad3b622a5c3d9a");
  }

  return 0;
}

function activation() {
  if(utility::issharedfuncdefined("exit_strategy", #"activation")) {
    utility::callsharedfunc("exit_strategy", #"activation");
  }
}