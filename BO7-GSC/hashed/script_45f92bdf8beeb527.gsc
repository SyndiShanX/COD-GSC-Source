/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45f92bdf8beeb527.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;

#namespace namespace_ca8fd3ab54564038;

function function_7b2cef513b85ec82() {
  if(!isDefined(self.difficulty_region)) {
    self.difficulty_region = "difficulty_undefined";
  }

  if(isDefined(self.var_546e4eb5269dbafa) && self.var_546e4eb5269dbafa != "difficulty_undefined" && self.difficulty_region == "difficulty_undefined") {
    self.difficulty_region = self.var_546e4eb5269dbafa;
  } else if(isDefined(self.var_1833c2e0396884d8) && self.var_1833c2e0396884d8 != "difficulty_undefined" && self.difficulty_region == "difficulty_undefined") {
    self.difficulty_region = self.var_1833c2e0396884d8;
  } else if(isDefined(self.var_66eb7e954697f2de) && self.var_66eb7e954697f2de != "difficulty_undefined" && self.difficulty_region == "difficulty_undefined") {
    self.difficulty_region = self.var_66eb7e954697f2de;
  } else if(isstring(self.var_17bba413d2e84a79) && self.var_17bba413d2e84a79 != "difficulty_undefined" && self.difficulty_region == "difficulty_undefined") {
    self.difficulty_region = self.var_17bba413d2e84a79;
  } else if(isDefined(self.var_8ac4adf7bae6f45a) && self.var_8ac4adf7bae6f45a != "difficulty_undefined" && self.difficulty_region == "difficulty_undefined") {
    self.difficulty_region = self.var_8ac4adf7bae6f45a;
  }

  if(self.difficulty_region == "difficulty_undefined" && isDefined(level.var_bd706167fc97713c)) {
    self.difficulty_region = [[level.var_bd706167fc97713c]](activity_instance_common::function_776ee11e7acc64a5(self));
  }

  return self.difficulty_region;
}

function function_48061001a97cc2f8(relevantinfostruct) {
  if(self.category != "Contract") {
    return;
  }

  player_list = relevantinfostruct.playerlist;
  self.difficulty_region = function_7b2cef513b85ec82();
  dlog_recordevent("dlog_event_ob_activity_abandoned", ["activity_type", self.type, "activity_threat_level", self.difficulty_region, "activity_location_x", self.var_441d26d05f86b224[0], "activity_location_y", self.var_441d26d05f86b224[1], "activity_location_z", self.var_441d26d05f86b224[2], "activity_class", self.category, "activity_instance", self.varianttag, "activity_time", gettime() - (self.var_9379fcb619957488 ?? self.var_dc96df510952fe5f)]);

  foreach(player in player_list) {
    function_4be8b9cc6a3a2ec1(player, 2);
  }
}

function function_ad2ea3c3e115a045(relevantinfostruct) {
  dlog_recordevent("dlog_event_ob_activity_completed", ["activity_type", self.type, "activity_threat_level", self.difficulty_region, "activity_location_x", self.var_441d26d05f86b224[0], "activity_location_y", self.var_441d26d05f86b224[1], "activity_location_z", self.var_441d26d05f86b224[2], "activity_class", self.category, "activity_instance", self.varianttag, "activity_time", gettime() - (self.var_9379fcb619957488 ?? self.var_dc96df510952fe5f)]);

  foreach(player in self.playerparticipants) {
    function_4be8b9cc6a3a2ec1(player, 1);
  }
}

function function_e29020afdbb7965f(relevantinfostruct) {
  self.difficulty_region = function_7b2cef513b85ec82();
  dlog_recordevent("dlog_event_ob_activity_failed", ["activity_type", self.type, "activity_threat_level", self.difficulty_region, "activity_location_x", self.var_441d26d05f86b224[0], "activity_location_y", self.var_441d26d05f86b224[1], "activity_location_z", self.var_441d26d05f86b224[2], "activity_class", self.category, "activity_instance", self.varianttag, "activity_time", gettime() - (self.var_9379fcb619957488 ?? self.var_dc96df510952fe5f)]);

  foreach(player in self.playerparticipants) {
    function_4be8b9cc6a3a2ec1(player, 0);
  }
}

function function_f72dd7a28ebcbf83(relevantinfostruct) {
  self.difficulty_region = function_7b2cef513b85ec82();
  self.var_dc96df510952fe5f = gettime();
  dlog_recordevent("dlog_event_ob_activity_started", ["activity_type", self.type, "activity_threat_level", self.difficulty_region, "activity_location_x", self.var_441d26d05f86b224[0], "activity_location_y", self.var_441d26d05f86b224[1], "activity_location_z", self.var_441d26d05f86b224[2], "activity_class", self.category, "activity_instance", self.varianttag]);
}

function function_4b55ce0113456ec6(relevantinfostruct) {
  if(!isDefined(self.telemetry)) {
    self.telemetry = [];
  }

  self.telemetry["player_participate_time_begin"] = [];
  player_list = relevantinfostruct.playerlist;

  foreach(player in player_list) {
    self.telemetry["player_participate_time_begin"][player.guid] = gettime();
  }

  if(!isDefined(self.var_9379fcb619957488)) {
    self.var_9379fcb619957488 = gettime();
  }
}

function function_4be8b9cc6a3a2ec1(player, result) {
  var_7e9f96e64652de38 = gettime();

  if(self.telemetry["player_participate_time_begin"][player.guid]) {
    var_7e9f96e64652de38 = self.telemetry["player_participate_time_begin"][player.guid];
  }

  player dlog_recordplayerevent("dlog_event_ob_player_activity_end", ["activity_type", self.type, "activity_class", self.category, "activity_instance", self.varianttag, "activity_threat_level", self.difficulty_region, "result", result, "participate_time", gettime() - var_7e9f96e64652de38, "player_x", player.origin[0], "player_y", player.origin[1], "player_z", player.origin[2], "session_squad_id", player.sessionsquadid]);
}