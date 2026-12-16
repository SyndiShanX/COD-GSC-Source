/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_775f26134122f1b0.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;

#namespace namespace_74f52497490ff026;

function private autoexec __init__system__() {
  system::register(#"hash_8ed10dcc366ca3a3", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_BLOOD_MONEY", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_BLOOD_MONEY"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_BLOOD_MONEY", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_BLOOD_MONEY", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_BLOOD_MONEY", 3, &function_d4acef179eb9f9b2);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["public_events_blood_money_start"] = "bldm_wzan_name";
  game["dialog"]["public_events_blood_money_active"] = "bldm_wzan_boos";
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  level notify(#"hash_b4d39322f030555c");
  namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(activity_instance.var_332f929de1894b2b.time, 10);
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_5c4d20478f7c27fb::function_f24cad5d113f4f52();
  level.br_pe_data[%"bloodmoney"] = undefined;
}