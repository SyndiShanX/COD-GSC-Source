/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cd391879f999cb7.gsc
*********************************************/

#using scripts\common\telemetry_utils;

#namespace telemetry_coop;

function init() {
  telemetry_utils::function_5995f9c2ef729dbd("callback_coop_player_oob_teleport", &function_3cca523630def532);
}

function function_48065623105118c3() {
  assert(isPlayer(self));
  telemetry_data = {
    #player_z: self.origin[2], #player_y: self.origin[1], #player_x: self.origin[0], #player: self
  };
  telemetry_utils::function_af2d366f9522f76f("callback_coop_player_oob_teleport", telemetry_data);
}

function player_death_event(type) {
  if(isPlayer(self)) {
    var_6cc17c32c1d9442b = self.lastattacker.subclass ?? "unknown";
    regiondifficulty = "difficulty_easy";

    if(isfunction(level.var_bb131187d6741752)) {
      regiondifficulty = [[level.var_bb131187d6741752]](self.origin);
    }

    self dlog_recordplayerevent("dlog_event_ob_player_death", ["was_knocked", type == "was_knocked", "was_killed", type == "was_killed", "was_revived", type == "was_revived", "was_wiped", type == "was_wiped", "location_x", self.origin[0], "location_y", self.origin[1], "location_z", self.origin[2], "difficulty", regiondifficulty, "attacker", var_6cc17c32c1d9442b]);
  }
}

function function_3cca523630def532(data) {
  player_x = data.player_x;
  player_y = data.player_y;
  player_z = data.player_z;
  data.player dlog_recordplayerevent("dlog_event_sat_ob_sm_oob_teleport", ["player_x", player_x, "player_y", player_y, "player_z", player_z]);
}