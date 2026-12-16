/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_34dc3b2a568c47ff.gsc
**********************************************/

#using script_76a5a0fecaa92dae;
#using scripts\common\system;

#namespace namespace_9906c80d57020a52;

function private autoexec __init__system__() {
  system::register("die_pitched", #"bgb", &__init__, undefined);
}

function __init__() {
  bgb::register("die_pitched", "time", 180, &enable, &disable, undefined);
}

function enable() {
  setglobalsoundcontext("zm_pitched_vocals", "on");
}

function disable() {
  setglobalsoundcontext("zm_pitched_vocals", "");
}