/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_523c83eeb94eeb1c.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevent_traincircle.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_eb37d051348adfc8;

function private autoexec __init__system__() {
  system::register(#"hash_5a5061317f3e90d3", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_TRAIN_CIRCLE", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_TRAIN_CIRCLE"), &function_323fab1b62a2d5d4);
}

function private function_323fab1b62a2d5d4(eventinfo) {
  eventinfo.validatefunc = &br_publicevent_traincircle::validatefunc;
  eventinfo.canactivatefunc = &br_publicevent_traincircle::canactivatefunc;
  eventinfo.waitfunc = &br_publicevent_traincircle::waitfunc;
  eventinfo.postinitfunc = &br_publicevent_traincircle::postinitfunc;
}

function private activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_TRAIN_CIRCLE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_TRAIN_CIRCLE", 1, &activity_begin);
}

function private activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);

  if(!br_publicevent_traincircle::canactivatefunc()) {
    activity_instance_common::function_9aeeabe50fc9cc3e(self);
    return;
  }

  level.var_5ce976cd7a61808e = 1;
  br_circle::applycirclesettings();
  utility::flag_set("br_pe_matchwide_complete");
  level.var_64a2b866ed206e9e = activity_instance.var_332f929de1894b2b.var_721ea4f162303f3b;
  level.var_e7b31441dd59d0a5 = activity_instance.var_332f929de1894b2b.var_21f8c731bc5775f3;
  level.var_4391838d26dd3baf = activity_instance.var_673c7ee87efb9de6;
  level thread br_publicevent_traincircle::function_86c3c441bcd60a34();
  level callback::add(#"hash_f618f647217d4f3a", &function_9d5039b98778300, activity_instance);
}

function private function_9d5039b98778300(params, activity_instance) {
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function private activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  br_publicevent_traincircle::function_b85902f6868a5b2d();
  activity_instance_common::endactivity(activity_instance, 1);
}