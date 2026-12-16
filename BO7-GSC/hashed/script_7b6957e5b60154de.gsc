/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7b6957e5b60154de.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\mp\br\gametypes\br_publicevent_restock;

#namespace namespace_8ed9a616485f9fc4;

function private autoexec __init__system__() {
  system::register(#"hash_72edf43c811c098d", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_RESTOCK", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_RESTOCK"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.waitfunc = &br_publicevent_restock::waitfunc;
}

function activity_type_init() {
  if(getdvarint(@ "hash_b3eed398e2f3e6ee", 0)) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_RESTOCK", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_RESTOCK", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_RESTOCK", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_RESTOCK", 3, &function_d4acef179eb9f9b2);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["power_up_field_resupply"] = "pblc_wzan_rsnd";

  if(!isDefined(level.var_2005ea41919076c3)) {
    level.var_2005ea41919076c3 = [];
  }
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(isDefined(level.var_bf943822438e6731)) {
    [[level.var_bf943822438e6731]]();
  }

  level notify(#"hash_aa13ffcae465668a");
  thread common_cache::function_af1d06247f50862e(1);
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(isDefined(level.var_4b64e57647ed45e9)) {
    [[level.var_4b64e57647ed45e9]]();
  }
}