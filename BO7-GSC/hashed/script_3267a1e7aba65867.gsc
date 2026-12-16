/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3267a1e7aba65867.gsc
**********************************************/

#using script_aa3bac81ad4fc8e;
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