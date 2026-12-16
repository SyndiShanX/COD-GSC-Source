/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1faa4d7fd857b236.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_publicevent_doublexp_crate.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;

#namespace namespace_1a244aab9c77701a;

function private autoexec __init__system__() {
  system::register(#"hash_1caa0f78114aa897", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_DOUBLE_XP_CRATES", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_DOUBLE_XP_CRATES"), &function_323fab1b62a2d5d4);
  br_publicevent_doublexp_crate::initdialog();
}

function private function_323fab1b62a2d5d4(eventinfo) {
  activitycustomproperties = level.activities.definitions[eventinfo.event];
  var_89e7862f280fac43 = namespace_9085ae059032a84f::function_9129cd8075c85c09(activitycustomproperties);
  assert(isDefined(var_89e7862f280fac43.airdropasset), "<dev string:x24>");
  namespace_9f3964457e09acb7::function_d95b296cb7d6b294(var_89e7862f280fac43.airdropasset, &br_publicevent_doublexp_crate::function_abcea032e1fe2aa0);
  eventinfo.canactivatefunc = &br_publicevent_doublexp_crate::function_7a420b2caca4891b;
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_DOUBLE_XP_CRATES", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_DOUBLE_XP_CRATES", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_DOUBLE_XP_CRATES", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_DOUBLE_XP_CRATES", 3, &function_d4acef179eb9f9b2);
}

function private activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  activity_instance function_217cbedd5d2ab393();
  br_publicevent_doublexp_crate::function_af1b0f0759f33540();
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function private function_217cbedd5d2ab393() {
  level.var_a96adc48a346553a = {
    #var_1ca2aee1bb5b6f3c: [], #var_4a0271ed43846837: [], #var_8514f1e6e7596d6a: self.var_332f929de1894b2b.var_ad3b588087a3492a, #var_e3fc4a7818ad9104: self.var_332f929de1894b2b.var_e45d0b211d7dc898, #var_f358ba80826a9f86: self.var_332f929de1894b2b.var_76abc4eb7b219762, #xpmultiplier: self.var_332f929de1894b2b.xpmultiplier
  };
  xprewards = strtok(self.var_332f929de1894b2b.var_1ca2aee1bb5b6f3c, " ");

  foreach(xpreward in xprewards) {
    level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c[level.var_a96adc48a346553a.var_1ca2aee1bb5b6f3c.size] = int(xpreward);
  }

  assert(level.var_a96adc48a346553a.xpmultiplier >= 1, "<dev string:x7a>");
}

function private activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_4a0271ed43846837 = [];
  level thread br_public::brleaderdialog("dbxp_inbound", 1, undefined, 0, 1, undefined);
  var_89e7862f280fac43 = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);

  for(i = 0; i < var_89e7862f280fac43.var_a494197abae2a68c; i++) {
    thread namespace_9f3964457e09acb7::function_879c6e5ae52233df(var_89e7862f280fac43.airdropasset);
    waitframe();
  }

  activity_instance_common::endactivity(activity_instance, 1);
}

function private activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function private function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}