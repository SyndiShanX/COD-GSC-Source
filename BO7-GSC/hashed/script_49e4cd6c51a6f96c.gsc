/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_49e4cd6c51a6f96c.gsc
**********************************************/

#using scripts\mp\utility\musicbank_utility.gsc;
#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ae8048286863d139;

function private autoexec __init__system__() {
  system::register("slaylist", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("slaylist", "activated", 1, undefined, undefined, &validation, &function_817d950dda3d14a);
}

function function_817d950dda3d14a() {
  var_5e15e3487ecb4588 = function_710ebc0d0721c7ea();
  var_e7ed61735d20562d = utility::array_random(var_5e15e3487ecb4588);
  level musicbank_utility::function_5aca66c390aa347d(level.players, var_e7ed61735d20562d);
}

function validation() {
  return true;
}

function function_710ebc0d0721c7ea() {
  var_2843b5aad4e6d04e = 17;
  array = [];

  for(i = 0; i < var_2843b5aad4e6d04e; i++) {
    array[i] = getxhash("bgb_slaylist_" + i + 1);
  }

  return array;
}