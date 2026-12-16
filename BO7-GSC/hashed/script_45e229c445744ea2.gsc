/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45e229c445744ea2.gsc
**********************************************/

#using scripts\zm\systems\zm_exfil_sat.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\values;

#namespace namespace_e5955489130144c8;

function private autoexec __init__system__() {
  system::register("exit_strategy_sat", "exit_strategy", &__init__, undefined);
}

function __init__() {
  utility::registersharedfunc("exit_strategy", #"hash_c2ad3b622a5c3d9a", &validation);
  utility::registersharedfunc("exit_strategy", #"activation", &function_817d950dda3d14a);
  callback::add("zm_sat_exfil_declined", &function_e0d977663f8f0542);
}

function validation() {
  if(!isarray(level.var_d59cf14644e9665e.var_c7cfc464905e7bcd)) {
    return false;
  }

  if(level.var_9075568a1189c7c9) {
    return false;
  }

  foreach(s_exfil in level.var_d59cf14644e9665e.var_c7cfc464905e7bcd) {
    if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
      return false;
    }
  }

  return true;
}

function function_817d950dda3d14a() {
  val::set("bgb_exit_strategy", "interactions", 0);
  wait 0.5;
  self.var_1a98782093ca2c08 = 1;
  utility::ent_flag_set("sat_exfil_completed");
  level thread namespace_6538eb3d75c4239b::function_2c9edb782b5f848d(self, 1, 1);
}

function function_e0d977663f8f0542(params) {
  if(isDefined(level.var_d59cf14644e9665e.var_d867cc41c15a2fd1)) {
    level.var_d59cf14644e9665e.var_d867cc41c15a2fd1 thread namespace_6538eb3d75c4239b::function_952ebe590ae54bac();
  }
}