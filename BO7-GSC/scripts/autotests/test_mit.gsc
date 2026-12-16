/******************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_mit.gsc
******************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_telemetry;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_player;

#namespace test_mit;

function event_handler[testautomation] main() {
  test = autotests::function_408dc80eefa6b939("scripts/autotests/test_mit.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function setup() {
  autotests::function_5c8c87763724c132();
  return true;
}

function private cleanup() {
  autotests_utility::cleanup();
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  autotests::function_4ddb63d6ba60493b("Single event with default callback");
  var_e0643153a905428 = function_ea9b84c9dc7c540a(bundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Single event with default callback", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_mit.gsc", 39);
  autotests::function_6bea76bb2060a98a("Single event with default callback");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 0.75;
  autotests::function_4ddb63d6ba60493b("Single event with explicit callback");
  var_e0643153a905428 = function_f35a649abea2419f(bundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Single event with explicit callback", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_mit.gsc", 41);
  autotests::function_6bea76bb2060a98a("Single event with explicit callback");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 0.75;
  autotests::function_4ddb63d6ba60493b("Batch events with explicit callback");
  var_e0643153a905428 = function_dbbf90abe6e86580(bundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Batch events with explicit callback", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_mit.gsc", 43);
  autotests::function_6bea76bb2060a98a("Batch events with explicit callback");
  autotests::function_fd908a9139754710(var_e0643153a905428);
  wait 0.75;
  autotests::function_4ddb63d6ba60493b("Batch events with default callback");
  var_e0643153a905428 = function_ee7f1d2166dd2061(bundle) ?? 0;
  var_e0643153a905428 = autotests::function_e496a326e5d58a25("Batch events with default callback", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_mit.gsc", 45);
  autotests::function_6bea76bb2060a98a("Batch events with default callback");
  autotests::function_fd908a9139754710(var_e0643153a905428);
}

function player_found() {
  player = autotests_utility_player::get_player();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Player found", isDefined(player), "scripts/autotests/test_mit.gsc", 51);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function function_ea9b84c9dc7c540a(bundle) {
  player_found();
  var_152365dbba01b666 = function_b45c21c8ce5767fd(bundle);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spatial Event Valid?", isDefined(var_152365dbba01b666.events[0]), "scripts/autotests/test_mit.gsc", 64);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 0;
  autotests_telemetry::function_e05503da4def3d78(var_152365dbba01b666.events[0], bundle.var_77d94d1b1267e36c, &function_d9d64308180f8589, bundle.dryrun);
  starttime = gettime();

  while(!level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d) {
    waitframe();

    if(gettime() - starttime > 15000) {
      autotests::function_d84657f448aaeef6("HTTP response did not come back in 15 sec!", 0, "scripts/autotests/test_mit.gsc", 67);
      return;
    }
  }

  return 0;
}

function function_f35a649abea2419f(bundle) {
  player_found();
  var_152365dbba01b666 = function_b45c21c8ce5767fd(bundle);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spatial Event Valid?", isDefined(var_152365dbba01b666.events[0]), "scripts/autotests/test_mit.gsc", 80);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests_telemetry::function_e05503da4def3d78(var_152365dbba01b666.events[0], bundle.var_77d94d1b1267e36c, undefined, bundle.dryrun);
  return 0;
}

function function_dbbf90abe6e86580(bundle) {
  player_found();
  var_152365dbba01b666 = function_b45c21c8ce5767fd(bundle);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spatial Event Valid?", isDefined(var_152365dbba01b666.events[0]), "scripts/autotests/test_mit.gsc", 95);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 0;
  autotests_telemetry::function_5530fe2e62fb63db(var_152365dbba01b666.events, bundle.var_77d94d1b1267e36c, &function_d9d64308180f8589, bundle.dryrun);
  starttime = gettime();

  while(!level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d) {
    waitframe();

    if(gettime() - starttime > 15000) {
      autotests::function_d84657f448aaeef6("HTTP response did not come back in 15 sec!", 0, "scripts/autotests/test_mit.gsc", 99);
      return;
    }
  }

  return 0;
}

function function_ee7f1d2166dd2061(bundle) {
  player_found();
  var_152365dbba01b666 = function_b45c21c8ce5767fd(bundle);
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Spatial Event Valid?", isDefined(var_152365dbba01b666.events[0]), "scripts/autotests/test_mit.gsc", 113);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests_telemetry::function_5530fe2e62fb63db(var_152365dbba01b666.events, bundle.var_77d94d1b1267e36c, undefined, bundle.dryrun);
  return 0;
}

function function_d9d64308180f8589(data) {
  println("<dev string:x24>" + data);
  level.autotests.var_2d8db9854390eecd.var_552e784db1ce905d = 1;
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("HTTP request successful", data.var_5b4e3e857d9c5345, 200, "scripts/autotests/test_mit.gsc", 124);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function function_b45c21c8ce5767fd(bundle) {
  if(bundle.miteventname == "door_event") {
    event = function_f71ffe7e6ee92b85(bundle);
  } else if(bundle.miteventname == "traversal_event") {
    event = function_1f8d31c920e1d3ad(bundle);
  } else if(bundle.miteventname == "window_event") {
    event = function_d9d76df514ea4ce9(bundle);
  } else if(bundle.miteventname == "roaming_event") {
    event = function_cd7eeeb28fd8b2f4(bundle);
  } else if(bundle.miteventname == "loot_event") {
    event = function_517107c54b75a52b(bundle);
  } else {
    autotests::function_503a7ffab62dbe89("ERROR: Invalid event name provided in test bundle: " + bundle.miteventname);
    return;
  }

  var_152365dbba01b666 = spawnStruct();
  var_152365dbba01b666.events = [];
  var_152365dbba01b666.events[0] = event;
  var_152365dbba01b666.events[1] = event;
  var_152365dbba01b666.events[2] = event;
  var_152365dbba01b666.events[3] = event;
  var_152365dbba01b666.events[4] = event;
  return var_152365dbba01b666;
}

function function_1f8d31c920e1d3ad(bundle) {
  var_7f24f12580bdfd9f = [];
  var_7f24f12580bdfd9f[0] = [];
  var_7f24f12580bdfd9f[0][0] = 795.764;
  var_7f24f12580bdfd9f[0][1] = -160.191;
  var_7f24f12580bdfd9f[0][2] = 5.80074;
  var_7f24f12580bdfd9f[1] = [];
  var_7f24f12580bdfd9f[1][0] = 783.705;
  var_7f24f12580bdfd9f[1][1] = -216.924;
  var_7f24f12580bdfd9f[1][2] = 5.00779;
  var_1c9b0a70bc56211d = autotests_telemetry::function_f6a7c392efedf019(var_7f24f12580bdfd9f);
  var_364605b8590d862e = [];
  var_364605b8590d862e[0] = spawnStruct();
  var_364605b8590d862e[0].type = "begin_position";
  var_364605b8590d862e[0].description = "Traversal begin position";
  var_364605b8590d862e[1] = spawnStruct();
  var_364605b8590d862e[1].type = "end_position";
  var_364605b8590d862e[1].description = "Traversal end position";
  var_d0136de86b77689c = [];
  var_d0136de86b77689c[0] = spawnStruct();
  var_d0136de86b77689c[0].key = "bot_entity";
  var_d0136de86b77689c[0].value = 5;
  var_d0136de86b77689c[1] = spawnStruct();
  var_d0136de86b77689c[1].key = "situation";
  var_d0136de86b77689c[1].value = "passed";
  var_d0136de86b77689c[2] = spawnStruct();
  var_d0136de86b77689c[2].key = "last_position";
  var_d0136de86b77689c[2].value = "(781.588, -229.914, 6.11984)";
  var_d0136de86b77689c[3] = spawnStruct();
  var_d0136de86b77689c[3].key = "traversal_name";
  var_d0136de86b77689c[3].value = "pf802a30ee5f98b38f_auto1";
  var_d0136de86b77689c[4] = spawnStruct();
  var_d0136de86b77689c[4].key = "traversal_type";
  var_d0136de86b77689c[4].value = "traverse_warp_down";
  var_d0136de86b77689c[5] = spawnStruct();
  var_d0136de86b77689c[5].key = "comment";
  var_d0136de86b77689c[5].value = "";
  var_db801ef369aff73 = autotests_telemetry::function_e25d84dbf53bd8ee(var_1c9b0a70bc56211d, autotests_telemetry::function_141347df00c01588(var_364605b8590d862e), bundle.miteventname, "scripts/autotests/test_mit.gsc", 0, autotests_telemetry::function_f65481dc1156878e(var_d0136de86b77689c));
  return var_db801ef369aff73;
}

function function_f71ffe7e6ee92b85(bundle) {
  var_b53c072732a28fa5 = [];
  var_b53c072732a28fa5[0] = [];
  var_b53c072732a28fa5[0][0] = 285.472;
  var_b53c072732a28fa5[0][1] = -691.334;
  var_b53c072732a28fa5[0][2] = 72;
  var_b53c072732a28fa5[1] = [];
  var_b53c072732a28fa5[1][0] = 264;
  var_b53c072732a28fa5[1][1] = -644;
  var_b53c072732a28fa5[1][2] = 72;
  var_b53c072732a28fa5[2] = [];
  var_b53c072732a28fa5[2][0] = 290.479;
  var_b53c072732a28fa5[2][1] = -694;
  var_b53c072732a28fa5[2][2] = 72;
  var_b53c072732a28fa5[3] = [];
  var_b53c072732a28fa5[3][0] = 290.479;
  var_b53c072732a28fa5[3][1] = -594;
  var_b53c072732a28fa5[3][2] = 72;
  var_1253cd7ae5490a4f = autotests_telemetry::function_464ddcba1fc9adbb(var_b53c072732a28fa5);
  var_fed2aca6cb3e66a0 = [];
  var_fed2aca6cb3e66a0[0] = spawnStruct();
  var_fed2aca6cb3e66a0[0].type = "last_position";
  var_fed2aca6cb3e66a0[0].description = "Bot position before door event";
  var_fed2aca6cb3e66a0[1] = spawnStruct();
  var_fed2aca6cb3e66a0[1].type = "door_origin";
  var_fed2aca6cb3e66a0[1].description = "Origin of the door";
  var_fed2aca6cb3e66a0[2] = spawnStruct();
  var_fed2aca6cb3e66a0[2].type = "before_door_pos";
  var_fed2aca6cb3e66a0[2].description = "Bot position before opening door";
  var_fed2aca6cb3e66a0[3] = spawnStruct();
  var_fed2aca6cb3e66a0[3].type = "after_door_pos";
  var_fed2aca6cb3e66a0[3].description = "Bot position after opening door";
  var_412050b3fc2c18ea = [];
  var_412050b3fc2c18ea[0] = spawnStruct();
  var_412050b3fc2c18ea[0].key = "bot_entity";
  var_412050b3fc2c18ea[0].value = 2;
  var_412050b3fc2c18ea[1] = spawnStruct();
  var_412050b3fc2c18ea[1].key = "situation";
  var_412050b3fc2c18ea[1].value = "passed";
  var_412050b3fc2c18ea[2] = spawnStruct();
  var_412050b3fc2c18ea[2].key = "door_index";
  var_412050b3fc2c18ea[2].value = 2176;
  var_412050b3fc2c18ea[3] = spawnStruct();
  var_412050b3fc2c18ea[3].key = "is_passed";
  var_412050b3fc2c18ea[3].value = 1;
  var_d76ea8be4cc68c3 = autotests_telemetry::function_e25d84dbf53bd8ee(var_1253cd7ae5490a4f, autotests_telemetry::function_141347df00c01588(var_fed2aca6cb3e66a0), bundle.miteventname, "scripts/autotests/test_mit.gsc", 0, autotests_telemetry::function_f65481dc1156878e(var_412050b3fc2c18ea));
  return var_d76ea8be4cc68c3;
}

function function_d9d76df514ea4ce9(bundle) {
  var_c03d95c4cf1f5fa5 = [];
  var_c03d95c4cf1f5fa5[0] = [];
  var_c03d95c4cf1f5fa5[0][0] = -4492.82;
  var_c03d95c4cf1f5fa5[0][1] = 7616.83;
  var_c03d95c4cf1f5fa5[0][2] = 120;
  var_c03d95c4cf1f5fa5[1] = [];
  var_c03d95c4cf1f5fa5[1][0] = -4495.87;
  var_c03d95c4cf1f5fa5[1][1] = 7612.21;
  var_c03d95c4cf1f5fa5[1][2] = 110;
  var_c03d95c4cf1f5fa5[2] = [];
  var_c03d95c4cf1f5fa5[2][0] = -4476.29;
  var_c03d95c4cf1f5fa5[2][1] = 7641.87;
  var_c03d95c4cf1f5fa5[2][2] = 78;
  var_c03d95c4cf1f5fa5[3] = [];
  var_c03d95c4cf1f5fa5[3][0] = -4520.36;
  var_c03d95c4cf1f5fa5[3][1] = 7575.1;
  var_c03d95c4cf1f5fa5[3][2] = 130;
  var_c6e653d8eddc5a4f = autotests_telemetry::function_464ddcba1fc9adbb(var_c03d95c4cf1f5fa5);
  var_a79880cc5c1e56a0 = [];
  var_a79880cc5c1e56a0[0] = spawnStruct();
  var_a79880cc5c1e56a0[0].type = "window_pos";
  var_a79880cc5c1e56a0[0].description = "Window position";
  var_a79880cc5c1e56a0[1] = spawnStruct();
  var_a79880cc5c1e56a0[1].type = "last_position";
  var_a79880cc5c1e56a0[1].description = "Bot last position";
  var_a79880cc5c1e56a0[2] = spawnStruct();
  var_a79880cc5c1e56a0[2].type = "start_pos";
  var_a79880cc5c1e56a0[2].description = "Start position";
  var_a79880cc5c1e56a0[3] = spawnStruct();
  var_a79880cc5c1e56a0[3].type = "target_pos";
  var_a79880cc5c1e56a0[3].description = "Target position";
  var_f2add180d82508ea = [];
  var_f2add180d82508ea[0] = spawnStruct();
  var_f2add180d82508ea[0].key = "bot_id";
  var_f2add180d82508ea[0].value = 7;
  var_f2add180d82508ea[1] = spawnStruct();
  var_f2add180d82508ea[1].key = "situation";
  var_f2add180d82508ea[1].value = "passed";
  var_f2add180d82508ea[2] = spawnStruct();
  var_f2add180d82508ea[2].key = "comment";
  var_f2add180d82508ea[2].value = "";
  var_f2add180d82508ea[3] = spawnStruct();
  var_f2add180d82508ea[3].key = "window_height";
  var_f2add180d82508ea[3].value = 88;
  var_f2add180d82508ea[4] = spawnStruct();
  var_f2add180d82508ea[4].key = "height_from_ground";
  var_f2add180d82508ea[4].value = 42.0001;
  var_f2add180d82508ea[5] = spawnStruct();
  var_f2add180d82508ea[5].key = "has_traversal";
  var_f2add180d82508ea[5].value = 0;
  var_6211d33120dbcebb = autotests_telemetry::function_e25d84dbf53bd8ee(var_c6e653d8eddc5a4f, autotests_telemetry::function_141347df00c01588(var_a79880cc5c1e56a0), bundle.miteventname, "scripts/autotests/test_mit.gsc", 0, autotests_telemetry::function_f65481dc1156878e(var_f2add180d82508ea));
  return var_6211d33120dbcebb;
}

function function_cd7eeeb28fd8b2f4(bundle) {
  var_5cee9be07846d2be = [];
  var_5cee9be07846d2be[0] = [];
  var_5cee9be07846d2be[0][0] = 538.891;
  var_5cee9be07846d2be[0][1] = -272.532;
  var_5cee9be07846d2be[0][2] = 168.195;
  var_6bb87193cfc0d47c = autotests_telemetry::function_464ddcba1fc9adbb(var_5cee9be07846d2be);
  var_8913e0c2e35589f5 = [];
  var_8913e0c2e35589f5[0] = spawnStruct();
  var_8913e0c2e35589f5[0].type = "bot_position";
  var_8913e0c2e35589f5[0].description = "Bot position at event";
  var_eaf667fc67727f03 = [];
  var_eaf667fc67727f03[0] = spawnStruct();
  var_eaf667fc67727f03[0].key = "bot_entity";
  var_eaf667fc67727f03[0].value = 11;
  var_eaf667fc67727f03[1] = spawnStruct();
  var_eaf667fc67727f03[1].key = "situation";
  var_eaf667fc67727f03[1].value = "bad_path_no_path_to_script_goal";
  var_eaf667fc67727f03[2] = spawnStruct();
  var_eaf667fc67727f03[2].key = "start_pos";
  var_eaf667fc67727f03[2].value = "(517.5, -272.5, 173.969)";
  var_eaf667fc67727f03[3] = spawnStruct();
  var_eaf667fc67727f03[3].key = "target_pos";
  var_eaf667fc67727f03[3].value = "(502.5, -447.5, 89.5)";
  var_eaf667fc67727f03[4] = spawnStruct();
  var_eaf667fc67727f03[4].key = "comment";
  var_eaf667fc67727f03[4].value = "";
  var_e2382666b0b379da = autotests_telemetry::function_e25d84dbf53bd8ee(var_6bb87193cfc0d47c, autotests_telemetry::function_141347df00c01588(var_8913e0c2e35589f5), bundle.miteventname, "scripts/autotests/test_mit.gsc", 0, autotests_telemetry::function_f65481dc1156878e(var_eaf667fc67727f03));
  return var_e2382666b0b379da;
}

function function_517107c54b75a52b(bundle) {
  var_7cea2477f3792c7b = [];
  var_7cea2477f3792c7b[0] = [];
  var_7cea2477f3792c7b[0][0] = -19760.9;
  var_7cea2477f3792c7b[0][1] = 25708.5;
  var_7cea2477f3792c7b[0][2] = 1276;
  var_7cea2477f3792c7b[1] = [];
  var_7cea2477f3792c7b[1][0] = -19795.4;
  var_7cea2477f3792c7b[1][1] = 25704.6;
  var_7cea2477f3792c7b[1][2] = 1245.81;
  var_7cea2477f3792c7b[2] = [];
  var_7cea2477f3792c7b[2][0] = -19760.9;
  var_7cea2477f3792c7b[2][1] = 25708.5;
  var_7cea2477f3792c7b[2][2] = 1276.26;
  var_6784d4b4158b8429 = autotests_telemetry::function_464ddcba1fc9adbb(var_7cea2477f3792c7b);
  var_6784a1a4590c3fca = [];
  var_6784a1a4590c3fca[0] = spawnStruct();
  var_6784a1a4590c3fca[0].type = "loot_origin";
  var_6784a1a4590c3fca[0].description = "Loot origin";
  var_6784a1a4590c3fca[1] = spawnStruct();
  var_6784a1a4590c3fca[1].type = "navmesh_point";
  var_6784a1a4590c3fca[1].description = "Closest navmesh point";
  var_6784a1a4590c3fca[2] = spawnStruct();
  var_6784a1a4590c3fca[2].type = "clip_point";
  var_6784a1a4590c3fca[2].description = "Clip point";
  var_a038612160283858 = [];
  var_a038612160283858[0] = spawnStruct();
  var_a038612160283858[0].key = "situation";
  var_a038612160283858[0].value = "no navmesh";
  var_a038612160283858[1] = spawnStruct();
  var_a038612160283858[1].key = "loot_type";
  var_a038612160283858[1].value = "cache_metal_briefcase";
  var_a038612160283858[2] = spawnStruct();
  var_a038612160283858[2].key = "h_offset";
  var_a038612160283858[2].value = 34.7184;
  var_a038612160283858[3] = spawnStruct();
  var_a038612160283858[3].key = "v_offset";
  var_a038612160283858[3].value = 30.4463;
  var_840121465d384cfd = autotests_telemetry::function_e25d84dbf53bd8ee(var_6784d4b4158b8429, autotests_telemetry::function_141347df00c01588(var_6784a1a4590c3fca), bundle.miteventname, "scripts/autotests/test_mit.gsc", 0, autotests_telemetry::function_f65481dc1156878e(var_a038612160283858));
  return var_840121465d384cfd;
}