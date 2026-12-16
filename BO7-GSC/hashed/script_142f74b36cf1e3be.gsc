/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_142f74b36cf1e3be.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_1e11556dad6c9df0;
#using script_53d999e26576a580;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;

#namespace namespace_85226eb0462ba94d;

function private autoexec __init__system__() {
  system::register(#"hash_1b50322fbfaefd58", [#"hash_df54e8756799f66b", #"activity_common"], &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_BLACK_MARKET_VEHICLE_KILLS", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_VEHICLE_KILLS", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_VEHICLE_KILLS", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_VEHICLE_KILLS", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_BLACK_MARKET_VEHICLE_KILLS", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_BLACK_MARKET_VEHICLE_KILLS");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &player_killed, "BR_BLACK_MARKET_VEHICLE_KILLS");

  debug_init();
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"hash_feddefa325166496");
  self.kills = 0;
  namespace_70c4296a886e21fb::function_ddf1721f0c3ff96d(self.var_f118922d6f1d1e00, self.objectiveindex, self.kills, self.var_332f929de1894b2b.numkills);
}

function activity_ended() {
  self endon(#"hash_feddefa325166496");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);

  if(succeeded) {
    level callback::callback(self.var_22a9c219c2481d20, {
      #activity: self, #team: self.team
    });
  }
}

function function_d4acef179eb9f9b2() {
  activity = self;
  activity endon(#"hash_feddefa325166496");
}

function player_killed(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.attacker) && isDefined(params.attacker.modifiers["in_vehicle"])) {
    if(self.completed) {
      return;
    }

    self.kills++;
    namespace_70c4296a886e21fb::function_538557e757f948f0(self.var_f118922d6f1d1e00, self.kills);

    if(self.kills >= self.var_332f929de1894b2b.numkills) {
      self.completed = 1;
      activity_instance_common::endactivity(self, 1);
    }
  }
}

function debug_init() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x4c>", "<dev string:x55>", &function_f5bfe7f122fbcdce);
  devgui::function_77df7fe7dd273e10();
}

function function_f5bfe7f122fbcdce() {
  var_657a3abce2509b48 = activity_participation::function_e8eabd79cc49540e(level.players[0], ["<dev string:x79>"]);

  if(var_657a3abce2509b48.size == 0) {
    return;
  }

  var_520efb6861404c9f = level.activities.instances[getfirstarraykey(var_657a3abce2509b48)];
  var_520efb6861404c9f.kills++;
  var_520efb6861404c9f namespace_70c4296a886e21fb::function_538557e757f948f0(var_520efb6861404c9f.var_f118922d6f1d1e00, var_520efb6861404c9f.kills);

  if(var_520efb6861404c9f.kills > var_520efb6861404c9f.var_332f929de1894b2b.numkills) {
    var_520efb6861404c9f.kills = var_520efb6861404c9f.var_332f929de1894b2b.numkills;
    var_520efb6861404c9f.completed = 1;
    activity_instance_common::endactivity(var_520efb6861404c9f, 1);
  }
}

# /