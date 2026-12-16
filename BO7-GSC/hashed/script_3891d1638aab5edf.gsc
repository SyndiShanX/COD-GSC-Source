/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3891d1638aab5edf.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevent_choppers.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_util;

#namespace namespace_373bdb2f36881547;

function private autoexec __init__system__() {
  system::register(#"hash_6fddda8d721621cc", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_CHOPPERS", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_CHOPPERS"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_CHOPPERS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_CHOPPERS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_CHOPPERS", 3, &function_d4acef179eb9f9b2);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["public_events_choppers_start"] = "chpp_wzan_bmev";
  utility::registersharedfunc(#"br_lootchopper", #"lootchopper_oncrateuse", &br_publicevent_choppers::oncrateuse);
  utility::registersharedfunc(#"hash_836682b3ed78abdb", #"explode", &br_publicevent_choppers::function_6500dbf8533d53e5);
  br_circle::registercirclecallbacks(8, &br_publicevent_choppers::dangercircletick);
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  level.var_b4c8dcabb0437344 = 1;
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  hud_util::showsplashtoall("br_plunder_pe_attack_choppers_active", undefined, undefined, undefined, undefined, "splash_list_br_plunder_iw9_mp");
  br_public::brleaderdialog("public_events_choppers_start");
  activity_instance thread br_publicevent_choppers::spawnchoppers(activity_instance.var_332f929de1894b2b.choppercount);
  level.br_pe_chopper_damage_time = gettime() + int(activity_instance.var_332f929de1894b2b.var_3ab42820881e7e38 * 1000);
  activity_instance thread namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(activity_instance.var_332f929de1894b2b.helilifetime, 12);
  br_publicevent_choppers::waituntilallchoppersaredead(10, activity_instance.eventendtime);
  activity_instance_common::endactivity(activity_instance, 1);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_5c4d20478f7c27fb::function_f24cad5d113f4f52();
}