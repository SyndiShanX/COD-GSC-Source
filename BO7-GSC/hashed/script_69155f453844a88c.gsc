/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69155f453844a88c.gsc
**********************************************/

#using script_7c5632db7555b4f5;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ae8048286863d139;

function private autoexec __init__system__() {
  system::register("slaylist", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("slaylist", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  Playlist = function_710ebc0d0721c7ea();
  var_e7ed61735d20562d = utility::array_random(Playlist);
  level musicbank_utility::function_5aca66c390aa347d(level.players, var_e7ed61735d20562d);
}

function validation() {
  return true;
}

function function_710ebc0d0721c7ea() {
  var_2843b5aad4e6d04e = 23;
  array = [];

  for(i = 0; i < var_2843b5aad4e6d04e; i++) {
    array[i] = getxhash("bgb_slaylist_" + i + 1);
  }

  return array;
}