/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2cd63ba89920fec7.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;

#namespace namespace_ae894a6cad97a63a;

function private autoexec __init__system__() {
  system::register("elementary", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("elementary", "time", 180, &enable, &disable, undefined);
}

function enable() {}

function disable() {}