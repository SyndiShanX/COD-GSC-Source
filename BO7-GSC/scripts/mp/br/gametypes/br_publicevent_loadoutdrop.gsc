/******************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevent_loadoutdrop.gsc
******************************************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\devgui;

#namespace br_publicevent_loadoutdrop;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"loadoutdrop", &init);
}

function init(eventinfo) {
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_55c31f7d5d14a5a3", "wz_sat_activity_crate_drop_contested_loadout");
  eventinfo.activatefunc = &activatefunc;
  eventinfo.deactivatefunc = &deactivatefunc;

  debug_init();
}

function activatefunc() {
  activity_instance_common::function_9b387cb1af0d5b4b("wz_sat_activity_crate_drop_contested_loadout");
}

function deactivatefunc() {
  foreach(activity in activity_common::function_394486cf35d84dc8()) {
    if(activity.varianttag != "wz_sat_activity_crate_drop_contested_loadout") {
      continue;
    }

    if(activity_instance_common::getactivitystate(activity) == "Active") {
      activity_instance_common::endactivity(activity, 0);
      continue;
    }

    activity_instance_common::function_9aeeabe50fc9cc3e(activity);
  }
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