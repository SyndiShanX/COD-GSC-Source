/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_642fecedba160870.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\mp\br\gametypes\br_publicevent_roguesignal;

#namespace namespace_45eb0cde96702a00;

function private autoexec __init__system__() {
  system::register(#"hash_69f2bec2850d42db", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_ROGUE_SIGNAL", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_ROGUE_SIGNAL"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ROGUE_SIGNAL", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ROGUE_SIGNAL", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_ROGUE_SIGNAL", 2, &activity_ended);

  if(!isDefined(level.var_d4105546205a684c)) {
    level.var_d4105546205a684c = spawnStruct();
  }
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  level.var_d4105546205a684c.currenteventtype = 0;
  level.var_d4105546205a684c.scoreboard = [];
  level.var_d4105546205a684c.eventlength = int(self.var_332f929de1894b2b.eventlength * getmatchrulesdata("brData", "circleTimeScale"));
  level.var_d4105546205a684c.eventtypes = [];
  var_aad56564bce12044 = ["Powerup": 5, "Looting": 4, "Damage": 3, "Kills": 2, "Plunder": 1, "Inactive": 0];

  foreach(eventstruct in self.var_332f929de1894b2b.eventtypes) {
    level.var_d4105546205a684c.eventtypes[level.var_d4105546205a684c.eventtypes.size] = var_aad56564bce12044[eventstruct.type];
  }

  level.var_d4105546205a684c.reward_cache = self.var_332f929de1894b2b.rewardcache;
  level.var_d4105546205a684c.var_6422b98a4e22e1d2 = self.var_332f929de1894b2b.var_191430bfdd2a627a;
  level.var_d4105546205a684c.var_90478ae18206c270 = self.var_332f929de1894b2b.var_c37753be8dfd9eb6;
  level.var_d4105546205a684c.var_20b0b11854b50073 = self.var_332f929de1894b2b.var_e2c2b5a5df1e9beb;
  level.var_d4105546205a684c.use_quest_circle = self.var_332f929de1894b2b.var_43019f90ff015a81;
  level.var_d4105546205a684c.start_buffer = self.var_332f929de1894b2b.startbuffer;
  level.var_d4105546205a684c.var_d704d3a7b1e60666 = self.var_332f929de1894b2b.var_2dfa1f7ff4106e78;

  if(!isDefined(level.var_d4e1d6e51b37f60b)) {
    level.var_d4e1d6e51b37f60b = [];
  }

  br_publicevent_roguesignal::function_7c9778b535f2fb94();
  activity_instance_common::function_46135a69bddfec2c(self);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  br_publicevent_roguesignal::event_activate();
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");
  br_publicevent_roguesignal::function_31c4c5162449ac0a();
}