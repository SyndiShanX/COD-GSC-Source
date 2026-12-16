/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_75fb320a1f3e4b4e.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
#using scripts\common\powerups;
#using scripts\common\system;
#using scripts\mp\supers;

#namespace namespace_7acf9c7beb66157b;

function private autoexec __init__system__() {
  system::register("power_keg", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("power_keg", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  thread powerups::powerup_activate("full_power");
}

function validation() {
  foreach(player in level.players) {
    var_c0c4324d255baab3 = player supers_mp::getcurrentsuper();

    if(isDefined(var_c0c4324d255baab3)) {
      return true;
    }
  }

  return false;
}