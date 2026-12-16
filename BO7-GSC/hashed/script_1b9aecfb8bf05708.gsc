/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1b9aecfb8bf05708.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_cbfafb82baff51c;

function private autoexec __init__system__() {
  system::register(#"hash_10f9a363b48c37c3", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_CONTRACTOR", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_CONTRACTOR"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_CONTRACTOR", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_CONTRACTOR", 1, &activity_begin);
  utility::registersharedfunc(#"gametype", #"modifybasecontractrewards", &function_905d84825ea5ee23);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["public_events_contractor_start"] = "ctrc_wzan_name";
  game["dialog"]["public_events_contractor_active"] = "ctrc_wzan_boos";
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
  level notify(#"hash_881e9f95ede4ddd4");
  namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(self.var_332f929de1894b2b.time, 11);
  multiplier = activity_instance.var_332f929de1894b2b.multiplier;

  foreach(activity in level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec) {
    if(activity_instance_common::getactivitycategory(activity) == "Contract") {
      activity.var_65289d100d651a15 = multiplier;
    }
  }

  activity_instance_common::endactivity(activity_instance, 1);
}

function function_905d84825ea5ee23(team, contract, rewards) {
  if(!isDefined(rewards["plunder"])) {
    return;
  }

  multiplier = 1;

  foreach(activity in level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec) {
    if(activity_instance_common::getactivitytype(activity) == "BR_PUBLIC_EVENT_CONTRACTOR") {
      var_75b4e47bacee4f2f = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity).multiplier;

      if(var_75b4e47bacee4f2f) {
        multiplier *= var_75b4e47bacee4f2f;

        if(contract.var_65289d100d651a15) {
          contract.var_65289d100d651a15 = undefined;
        }
      }
    }
  }

  multiplier *= contract.var_65289d100d651a15 ?? 1;

  if(multiplier == 1) {
    return;
  }

  br_quest_util::giveteamplunderflat(team, rewards["plunder"] * (multiplier - 1), 1);
}