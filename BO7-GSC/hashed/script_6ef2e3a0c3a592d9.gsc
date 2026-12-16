/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6ef2e3a0c3a592d9.gsc
**********************************************/

#using script_10fc60cf3d8eb213;
#using script_1aae2eb1ef28b239;
#using script_4d5934d09ed188d8;
#using script_5925e714a9b193a8;
#using script_b548cb1b912a827;
#using script_f01501ac138f999;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;

#namespace namespace_903a8fcaa4f8f643;

function private autoexec __init__system__() {
  system::register(#"hash_3f01c054725e4ae6", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_FLY_BUY", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_FLY_BUY"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.waitfunc = &br_publicevent_flybuy::waitfunc;
}

function activity_type_init() {
  if(getdvarint(@ "hash_29070507df61e0dd", 0)) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLY_BUY", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLY_BUY", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLY_BUY", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLY_BUY", 3, &function_d4acef179eb9f9b2);
  game["dialog"]["flybuy_intro"] = "flyb_wzan_pest";
  game["dialog"]["flybuy_desc"] = "pblc_wzan_bsnv";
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
  level notify(#"hash_bffccab9e8e2de25");

  if(level.circleclosing) {
    circleindex = level.br_circle.circleindex + 1;
  } else {
    circleindex = level.br_circle.circleindex;
  }

  circlecenter = level.br_level.br_circlecenters[circleindex];
  radius = level.br_level.br_circleradii[circleindex];
  count = namespace_9085ae059032a84f::function_9129cd8075c85c09(self).count;
  step = 360 / count;
  yaw = 0;

  for(i = 0; i < count; i++) {
    randompoint = br_circle::getrandompointinboundscircle(circlecenter, radius, 0.25, 0.75, 1, 1, 1, undefined, yaw, yaw + step);
    yaw += step;
    br_deployable_kiosk::function_9e519e111860d00f(undefined, randompoint, 1);
  }

  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
}