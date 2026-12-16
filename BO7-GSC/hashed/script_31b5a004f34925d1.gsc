/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31b5a004f34925d1.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;

#namespace namespace_eb941675117c7d0d;

function private autoexec __init__system__() {
  system::register(#"hash_3ea746b197689711", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_ACTIVITY_SPAWNER", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_ACTIVITY_SPAWNER"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ACTIVITY_SPAWNER", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ACTIVITY_SPAWNER", 1, &activity_begin);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  foreach(variant in activity_instance.var_332f929de1894b2b.activityvariants) {
    thread activity_instance_common::function_9b387cb1af0d5b4b(variant.tag, (0, 0, 0));
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(activity_instance, "Spawning activity: " + variant.tag);
  }

  activity_instance_common::endactivity(activity_instance, 1);
}