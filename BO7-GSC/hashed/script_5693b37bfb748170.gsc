/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5693b37bfb748170.gsc
**********************************************/

#using script_35ee5e2cef30eea2;
#using script_6981400abfcd765c;
#using scripts\common\telemetry_utils;

#namespace ftue_telemetry;

function function_4613112d313d82ad(context) {
  if(level.var_aea84cee62752c55) {
    return;
  }

  function_f71328d5e780865e();
  level.var_72750ad9b5ba32d4 = context;
  level.var_aea84cee62752c55 = 1;
}

function function_394c8146182787a9(matchid) {
  data = spawnStruct();
  data.player = self;
  data.stepname = function_4fbc7ca864dd5047(matchid);
  data.stepnumber = 1000;
  data.var_994a8493da2aeb05 = 1;
  data.var_3694f4cf35fdf211 = 1;
  telemetry_utils::function_af2d366f9522f76f("mobile_ftue_step_start", data);
}

function function_81211bd09c666dd2(matchid, stepnumber) {
  data = spawnStruct();
  data.player = self;
  data.stepname = function_4fbc7ca864dd5047(matchid);
  data.stepnumber = stepnumber;
  data.var_994a8493da2aeb05 = 1;
  data.var_3694f4cf35fdf211 = 1;
  data.result = "SUCCESS";
  telemetry_utils::function_af2d366f9522f76f("mobile_ftue_step_finished", data);
}

function private function_f71328d5e780865e() {
  telemetry_utils::function_5995f9c2ef729dbd("mobile_ftue_step_start", &function_bb220e55d74594c3);
  telemetry_utils::function_5995f9c2ef729dbd("mobile_ftue_step_finished", &function_d380ff93d88c281f);
  telemetry_utils::function_5995f9c2ef729dbd("mobile_ftue_step_single", &function_a4813748afaaaa35);
}

function private function_bb220e55d74594c3(data) {
  data.player dlog_recordplayerevent("dlog_event_ftue_step_start", function_d21eb53f5672fb0e(data), 0);
}

function private function_d380ff93d88c281f(data) {
  telemetrydata = function_d21eb53f5672fb0e(data);
  telemetrydata = function_c1f2200f5f7bc95f(telemetrydata, data);
  data.player dlog_recordplayerevent("dlog_event_ftue_step_finished", telemetrydata);
}

function private function_a4813748afaaaa35(data) {
  telemetrydata = function_d21eb53f5672fb0e(data);
  data.player dlog_recordplayerevent("dlog_event_ftue_step_start", telemetrydata);
  telemetrydata = function_c1f2200f5f7bc95f(telemetrydata, data);
  data.player dlog_recordplayerevent("dlog_event_ftue_step_finished", telemetrydata);
}

function private function_d21eb53f5672fb0e(data) {
  rank = data.player ftue_player::ftue_player_getrank();
  expertise = data.player ftue_progress::function_1a1277c0b2dc47a6();
  stepnumber = 0;

  if(isDefined(data.stepnumber)) {
    stepnumber = int(data.stepnumber);
  }

  return ["context", level.var_72750ad9b5ba32d4, "step_name", data.stepname, "step_number", stepnumber, "tutorial_type", "GAME", "tutorial_expertise", expertise, "mandatory_step", istrue(data.var_994a8493da2aeb05), "player_rank", rank, "automatic", istrue(data.var_3694f4cf35fdf211), "ftue_version", "0.0.0", "progress_version", 0];
}

function private function_c1f2200f5f7bc95f(var_60e629273dee345b, data) {
  var_60e629273dee345b[var_60e629273dee345b.size] = "result";
  var_60e629273dee345b[var_60e629273dee345b.size] = data.result;
  return var_60e629273dee345b;
}

function private function_4fbc7ca864dd5047(matchid) {
  return "ftue_match_" + matchid;
}

function function_c2e3eef45c40fb05(step) {
  telemetrydata = ["initialization_step", step];
  dlog_recordevent("dlog_event_mobile_ftue_contextual_tips_initialization", telemetrydata);
}