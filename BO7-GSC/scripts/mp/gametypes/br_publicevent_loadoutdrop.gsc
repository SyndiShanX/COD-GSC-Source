/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_publicevent_loadoutdrop.gsc
***************************************************************/

#using script_261e315c49e5e4ef;
#using scripts\common\devgui;
#using scripts\mp\gametypes\br_publicevents;

#namespace br_publicevent_loadoutdrop;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"loadoutdrop", &init);
}

function init(eventinfo) {
  eventinfo.activatefunc = &activatefunc;

  debug_init();
}

function activatefunc() {
  level thread namespace_b07ae935f75c3c1d::function_6f507c970a3c3db0(0);
  level thread namespace_b07ae935f75c3c1d::function_b77d595203cb81a4(0);
  delayarray = [1, 1];
  namespace_b07ae935f75c3c1d::function_f1b2aef69d09b0c(delayarray, undefined, 1);
}

function __debug() {}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x36>", "<dev string:x43>", &function_8bbf4588d01d582d);
  devgui::function_77df7fe7dd273e10();
}

function function_8bbf4588d01d582d() {
  level thread br_publicevents::function_3cacd19bcd0bc75b(%"loadoutdrop");
}

# /