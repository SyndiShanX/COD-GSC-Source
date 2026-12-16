/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_23fe9cf2f9dadc9f.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_jugg_common.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;

#namespace namespace_7fb762c489ce406f;

function private autoexec __init__system__() {
  system::register(#"hash_ffcd5eef595e85f8", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_JUGGERNAUT", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_JUGGERNAUT"), &function_323fab1b62a2d5d4);
}

function private function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.canactivatefunc = &canactivatefunc;
}

function private canactivatefunc() {
  return !br_public::function_73ed6e27eb5e7544();
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_JUGGERNAUT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_JUGGERNAUT", 1, &activity_begin);
}

function private activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function private activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  numdrops = br_jugg_common::getnumdrops(activity_instance.var_332f929de1894b2b.var_59d343ef26fa87a8);
  level.juggdroplocations = arrayrandomize(level.juggdroplocations);
  droplocations = br_jugg_common::showdroplocations(numdrops, 0, activity_instance.var_332f929de1894b2b.var_e988487572409717, activity_instance.var_332f929de1894b2b.var_ed5b24f8999fc4db);
  br_public::brleaderdialog("public_events_juggernaut_start");
  var_660d237b8b959745 = 0;
  var_2eb0f4a1ee34f2a3 = activity_instance.var_332f929de1894b2b.var_2eb0f4a1ee34f2a3;
  var_e5997dd5a718245 = activity_instance.var_332f929de1894b2b.var_e5997dd5a718245;
  level br_jugg_common::startdeliveries(droplocations, "public_event", undefined, var_660d237b8b959745, var_2eb0f4a1ee34f2a3, var_e5997dd5a718245);
}