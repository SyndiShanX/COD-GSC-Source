/**************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\scriptable.gsc
**************************************/

#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace scriptable;

function scriptable_mpglobalcallback() {
  scriptable_setinitcallback(&scriptable_mpcallback);
}

function scriptable_mpcallback() {
  flags::levelflagset("scriptables_ready");

  if(!utility::flag_exist("scriptables_ready")) {
    utility::flag_init("scriptables_ready");
  }

  utility::flag_set("scriptables_ready");
}