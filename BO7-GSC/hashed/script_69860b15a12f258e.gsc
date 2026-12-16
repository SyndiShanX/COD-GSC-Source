/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_69860b15a12f258e.gsc
**********************************************/

#using scripts\common\ai\aitypes\shared\zombie\zombie_utils.gsc;
#using script_aa3bac81ad4fc8e;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_30e51436c7a688fb;

function private autoexec __init__system__() {
  system::register("turn_coat", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("turn_coat", "activated", 1, undefined, undefined, &validation, &activation);
}

function activation() {
  function_51ec5acae60ad65d();
}

function validation() {
  zombies = getaispeciesarray("all", "zombie");
  var_13558672f02377bb = utility::get_array_of_closest(self.origin, zombies, undefined, undefined, 256);
  n_count = 0;

  foreach(zombie in var_13558672f02377bb) {
    if(!zombie zombie_utils::function_bf1464d09f4e4b40()) {
      n_count++;

      if(n_count >= 1) {
        return true;
      }
    }
  }

  return false;
}

function function_51ec5acae60ad65d() {
  zombies = getaispeciesarray("all", "zombie");
  var_13558672f02377bb = utility::get_array_of_closest(self.origin, zombies, undefined, undefined, 256);
  n_count = 0;

  foreach(zombie in var_13558672f02377bb) {
    if(!zombie zombie_utils::function_bf1464d09f4e4b40()) {
      zombie zombie_utils::function_f2e381737e46096(self, 30, 1);
      n_count++;

      if(n_count >= 5) {
        return;
      }
    }
  }
}