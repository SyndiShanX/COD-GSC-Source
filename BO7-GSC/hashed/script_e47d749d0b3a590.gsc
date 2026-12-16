/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_e47d749d0b3a590.gsc
*********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\mp\br\gametypes\br_publicevent_firesale;

#namespace namespace_ccf0371d4d0bee14;

function private autoexec __init__system__() {
  system::register(#"hash_c0c31baab074985b", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_FIRESALE", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_FIRESALE"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.canactivatefunc = &br_publicevent_firesale::canactivatefunc;
  eventinfo.waitfunc = &br_publicevent_firesale::waitfunc;
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FIRESALE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FIRESALE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FIRESALE", 3, &function_d4acef179eb9f9b2);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["public_events_firesale_start"] = "pblc_wzan_frsc";
  game["dialog"]["public_events_firesale_end"] = "pblc_wzan_frsn";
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
  callback::callback(#"hash_dd36ab548337dd9a", {
    #objectivestate: "firesale"});

  if(isDefined(level.var_65f58b7fd405d30b)) {
    [[level.var_65f58b7fd405d30b]]();
  }

  level notify(#"hash_702c2ddc1c192a04");
  thread br_publicevent_firesale::function_bb2df381fb948e27(1);
  level.br_pe_data[%"firesale"] = {
    #active: 1
  };
  eventduration = namespace_9085ae059032a84f::function_9129cd8075c85c09(self).duration;
  namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(eventduration, 1);
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  callback::callback(#"hash_dd36ab548337dd9a", {
    #objectivestate: "active"});

  if(isDefined(level.var_3317f1328e7e9df3)) {
    [[level.var_3317f1328e7e9df3]]();
  }

  level notify(#"hash_521a13110d1a6dfd");
  thread br_publicevent_firesale::function_bb2df381fb948e27(0);
  level.br_pe_data[%"firesale"] = undefined;
  namespace_5c4d20478f7c27fb::function_f24cad5d113f4f52();
}