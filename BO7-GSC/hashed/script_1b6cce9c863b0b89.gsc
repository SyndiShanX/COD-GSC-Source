/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b6cce9c863b0b89.gsc
**********************************************/

#using scripts\mp\ammomods\ammo_mod.gsc;
#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_4d4b3e79bfa70284;

function private autoexec __init__system__() {
  system::register("modified_chaos", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("modified_chaos", "time", 60, &enable, &disable, &validation);
  utility::registersharedfunc(#"zombie", #"hash_67dba6baa6a33fb7", &function_c412074d9947af04);
}

function enable() {}

function disable() {}

function validation() {
  w_current = self getcurrentweapon();

  if(ammo_mod::function_8f59fe6e051356ce(w_current)) {
    return true;
  }

  return false;
}

function function_c412074d9947af04(ammomodname, cooldown = 1) {
  if(bgb::is_enabled("modified_chaos")) {
    return 1;
  }

  return cooldown;
}