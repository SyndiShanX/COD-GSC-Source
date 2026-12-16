/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5d95221017628d4.gsc
*********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_ef0945168554d2a1;

function private autoexec __init__system__() {
  system::register("power_vacuum", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("power_vacuum", "time", 300, &enable, &disable, undefined);
}

function enable() {
  utility::callsharedfunc("power_vacuum", #"enable");
}

function disable() {
  utility::callsharedfunc("power_vacuum", #"disable");
}