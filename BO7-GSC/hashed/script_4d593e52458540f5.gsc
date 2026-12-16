/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d593e52458540f5.gsc
**********************************************/

#using script_223a7dcb8f1c31b9;
#using script_76f51e444edfa58f;
#using scripts\common\utility;

#namespace namespace_25e22408a6aea5c9;

function init() {}

function function_3c3209794fe4047a() {
  dlog_recordevent("dlog_event_frun_match_race_finish", []);
}

function function_cda276c101c430d4() {
  dlog_recordevent("dlog_event_frun_match_race_start", []);
}

function function_7dfa050e71fb01c1(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_9b82793be17603d3 = function_50787897a491fe12(player);
  var_731c29a2b3d1a2e = function_826c264e8715f874(player);

  if(!isPlayer(player)) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_frun_player_checkpoint_reached", ["player_race_info", var_9b82793be17603d3, "player_control_info", var_731c29a2b3d1a2e]);
}

function function_254ea37e913e3c00(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_9b82793be17603d3 = function_50787897a491fe12(player);
  var_731c29a2b3d1a2e = function_826c264e8715f874(player);

  if(!isPlayer(player)) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_frun_player_checkpoint_skip", ["player_race_info", var_9b82793be17603d3, "player_control_info", var_731c29a2b3d1a2e]);
}

function function_560b21c5a425f69e(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_9b82793be17603d3 = function_50787897a491fe12(player);
  var_731c29a2b3d1a2e = function_826c264e8715f874(player);

  if(!isPlayer(player)) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_frun_player_checkpoint_reset", ["player_race_info", var_9b82793be17603d3, "player_control_info", var_731c29a2b3d1a2e]);
}

function function_3bca9cbf30164638(player, var_7a8da02a977c0e3e, var_7a413725eecdf52a) {
  if(!isPlayer(player)) {
    return;
  }

  var_9b82793be17603d3 = function_50787897a491fe12(player);
  var_731c29a2b3d1a2e = function_826c264e8715f874(player);

  if(!isPlayer(player)) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_frun_player_race_fault", ["player_race_info", var_9b82793be17603d3, "player_control_info", var_731c29a2b3d1a2e, "is_fall_damage_fault", var_7a413725eecdf52a, "is_out_of_bounds_fault", var_7a8da02a977c0e3e]);
}

function function_ae6206f684bbf151(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_9b82793be17603d3 = function_50787897a491fe12(player);
  var_731c29a2b3d1a2e = function_826c264e8715f874(player);

  if(!isPlayer(player)) {
    return;
  }

  var_f3637b7c0f9d8aa5 = namespace_fcff552b98571df1::function_b02442a42a7c59d9(player);
  player dlog_recordplayerevent("dlog_event_frun_player_race_finish", ["player_race_info", var_9b82793be17603d3, "player_control_info", var_731c29a2b3d1a2e, "player_race_podium_rank", var_f3637b7c0f9d8aa5]);
}

function function_b90947072f2f81c1(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_9b82793be17603d3 = function_50787897a491fe12(player);
  var_731c29a2b3d1a2e = function_826c264e8715f874(player);

  if(!isPlayer(player)) {
    return;
  }

  player dlog_recordplayerevent("dlog_event_frun_player_race_quit", ["player_race_info", var_9b82793be17603d3, "player_control_info", var_731c29a2b3d1a2e]);
}

function private function_50787897a491fe12(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_a2a675cd5ce7825 = player.var_1ae950ea7671389d.var_a2a675cd5ce7825;
  var_f60e48c6e2569072 = namespace_fcff552b98571df1::function_5c97a2de0e27328a(player, var_a2a675cd5ce7825);
  var_466eb15f4ce07107 = namespace_fcff552b98571df1::function_a3a4bf509f50b65e();
  var_92ed0deee13600b9 = namespace_fcff552b98571df1::function_99b4e6f99655aaf8(player);
  var_29848a444efafd39 = namespace_fcff552b98571df1::function_76ba268d368eed64(player);
  var_cd440bb3d916ab01 = namespace_fcff552b98571df1::function_dd9b2c9be9a1c678(player);
  var_43c7b617828f0b81 = namespace_fcff552b98571df1::function_96f81f582f42c16c(player);
  var_317786295ce4c7f = namespace_1b96644b28500f05::function_998a0c9a3974ea3(player, var_a2a675cd5ce7825.zoneindex);
  var_e54fdf152a7e7fbb = namespace_1b96644b28500f05::function_a5c43a91dc8632ab(player, var_a2a675cd5ce7825);
  var_9b82793be17603d3 = ["current_zone", var_a2a675cd5ce7825.zoneindex ?? 0, "current_checkpoint", var_a2a675cd5ce7825.var_9edcb06427e136cc ?? 0, "checkpoint_podium_rank", var_f60e48c6e2569072 ?? 0, "since_race_start_ms", var_466eb15f4ce07107 ?? 0, "since_activated_previous_checkpoint_ms", var_92ed0deee13600b9 ?? 0, "since_activated_current_checkpoint_ms", var_29848a444efafd39 ?? 0, "since_activated_previous_zone_ms", var_cd440bb3d916ab01 ?? 0, "since_activated_current_zone_ms", var_43c7b617828f0b81 ?? 0, "total_fault_count", player.var_1ae950ea7671389d.var_84b9cdcdd98678cb ?? 0, "checkpoint_fault_count", var_e54fdf152a7e7fbb ?? 0, "zone_fault_count", var_317786295ce4c7f ?? 0, "position_x", int(player.origin[0] ?? 0), "position_y", int(player.origin[1] ?? 0), "position_z", int(player.origin[2] ?? 0)];
  return var_9b82793be17603d3;
}

function private function_826c264e8715f874(player) {
  if(!isPlayer(player)) {
    return;
  }

  var_4400c6d3601c8b8e = player function_a36eded60cdc3922() != 1;
  var_a00789bfded4bd82 = player utility::function_5cf1306d427dcc14();
  var_7ad960d0921c06fe = player utility::function_e1726295b259f0f8();
  var_f2a92d54e771a0b3 = player utility::function_86e14a9532d21558();
  var_f10916aac7e95657 = ["control_scheme_is_kbm", var_4400c6d3601c8b8e, "auto_sprint_enabled", var_7ad960d0921c06fe, "auto_wall_jump_enabled", var_a00789bfded4bd82, "auto_mantle_enabled", var_f2a92d54e771a0b3];
  return var_f10916aac7e95657;
}