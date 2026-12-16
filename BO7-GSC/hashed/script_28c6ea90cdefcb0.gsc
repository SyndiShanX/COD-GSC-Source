/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_28c6ea90cdefcb0.gsc
*********************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_telemetry;
#using scripts\autotests\autotests_utility;
#using scripts\autotests\autotests_utility_bot;
#using scripts\autotests\autotests_utility_player;
#using scripts\mp\bots\bots_util;

#namespace namespace_6297b1f02382d023;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_mit_traversals.gsc", #"test", &function_749fab9fb8e11de7, &setup, &cleanup);
}

function private parameterize(datasets) {
  level.var_6b516f32076b18 = function_af4382884c5e0946();
  return getarraykeys(level.var_6b516f32076b18);
}

function private function_af4382884c5e0946() {
  var_e8f1301781a50699 = getdvarint(@ "hash_2e6e24fa707c7726", -1);

  if(var_e8f1301781a50699 != -1) {
    var_d7839b5dc29c71e6 = getxhash("multi_arena_map_" + var_e8f1301781a50699);
    return function_edfa0bd3ef3fc0e2(var_d7839b5dc29c71e6);
  }

  return function_dac81a146a1b98db();
}

function private function_edfa0bd3ef3fc0e2(var_d7839b5dc29c71e6) {
  var_2ec1a0bfd8d0c5fd = undefined;
  var_a36292f447818455 = getnoentvolumearray("noent_volume_minimap", #classname);

  foreach(var_446c53515f292724 in var_a36292f447818455) {
    if(var_446c53515f292724.script_noteworthy == var_d7839b5dc29c71e6) {
      var_2ec1a0bfd8d0c5fd = var_446c53515f292724;
      level.script_noteworthy = var_446c53515f292724.script_noteworthy;
      level.script_parameters = var_446c53515f292724.script_parameters;
      break;
    }
  }

  bounds = function_a1ad2fe6de62f6a(var_2ec1a0bfd8d0c5fd);
  return function_dac81a146a1b98db(bounds.min, bounds.max);
}

function private function_a1ad2fe6de62f6a(volume) {
  halfsize = volume getboundshalfsize();
  InvalidOpCode(0x83, volume.origin[0] + halfsize[0], volume.origin[1] + halfsize[1], {});
}

function private function_dac81a146a1b98db(var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  var_c00f525c21927ad0 = [];

  if(var_c9ebb6fec968f847 && var_beb6c75cc70254c5) {
    traversals = getalltraversals(var_c9ebb6fec968f847, var_beb6c75cc70254c5);
  } else {
    traversals = getalltraversals();
  }

  var_cfe194ca492ff52c = 122880;

  foreach(traversal in traversals) {
    if(!(traversal.usageflag &var_cfe194ca492ff52c)) {
      continue;
    }

    id = string(traversal.var_329e163a370b1682);

    if(isDefined(traversal.nodebegin) && isDefined(traversal.nodebegin.target)) {
      id = traversal.nodebegin.target;
    }

    var_c00f525c21927ad0[id] = traversal;
  }

  return var_c00f525c21927ad0;
}

function private setup() {
  autotests::function_236bde2f214dc486(@ "hash_5fdf364fef6ac4d0", 1);
  autotests::function_5c8c87763724c132();

  if(!isDefined(level.var_6b516f32076b18)) {
    level.var_6b516f32076b18 = function_af4382884c5e0946();
  }

  return true;
}

function private cleanup() {
  autotests_utility::cleanup();
  player = autotests_utility_player::get_player();
  player playerexitautopilotmode();
  level.var_6b516f32076b18 = undefined;
}

function function_749fab9fb8e11de7() {
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Has parameter?", self.parameters.size, 1, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 121));
  player = autotests_utility_player::get_player();

  if(!isautopilot(player)) {
    player function_ffb0711adb6d8d0d();
    starttime = gettime();

    while(!isautopilot(player)) {
      waitframe();

      if(gettime() - starttime > 1000) {
        autotests::function_d84657f448aaeef6("Player did not enter autopilot mode in 1 second.", 0, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 127);
        return;
      }
    }

    player function_3a7598d6982eb648(1);
  }

  var_83b8b49ebb084874 = self.parameters[0];
  function_1e189454fa9b104(player, var_83b8b49ebb084874);
}

function private function_1e189454fa9b104(player, var_83b8b49ebb084874) {
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Valid Traversal ID?", var_83b8b49ebb084874, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 137));
  traversal = level.var_6b516f32076b18[var_83b8b49ebb084874];
  autotests::function_fd908a9139754710(autotests::function_36ed835262a19e53("Traversal found?", traversal, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 140));
  autotests::function_6e935ecca01c86b3(var_83b8b49ebb084874);
  startpos = traversal.var_138cf94d3ecdae0d;
  endpos = traversal.var_1009da0b020c58e5;
  autotests::function_d84657f448aaeef6("Start on NavMesh", ispointonnavmesh(startpos, player), "scripts/autotests/mp/test_mp_mit_traversals.gsc", 148);
  autotests::function_d84657f448aaeef6("End on NavMesh", ispointonnavmesh(endpos, player), "scripts/autotests/mp/test_mp_mit_traversals.gsc", 149);
  starttoend = endpos - startpos;
  targetangles = vectortoangles(starttoend - (0, 0, 60));
  player setplayerangles(targetangles);
  dropposition = startpos + (0, 0, 32) - vectornormalize2(starttoend) * 16;
  var_219c344edbc6895b = getgroundposition(dropposition, 15);
  player autotests_utility_player::function_c197b96f8b3889c(var_219c344edbc6895b);
  player botsetpathingstyle("scripted");
  player function_90b3ed62e6d125e9(1);
  player botsetscriptgoal(endpos, 32, "tactical");
  player botsetshorttermgoal(1);
  player.var_2a5828c782545493 = 0;
  player thread function_33e303076af75275(traversal);
  results = player bots_util::bot_waittill_goal_or_fail(4);
  autotests::function_fd908a9139754710(autotests::function_e50d1006e5d65c04("Reached goal position", results, "goal", "scripts/autotests/mp/test_mp_mit_traversals.gsc", 171));
  player notify(#"hash_bcfca485846c3cf3");
  autotests::function_fd908a9139754710(autotests::function_d84657f448aaeef6("Did a traversal?", player.var_2a5828c782545493, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 174));
  player function_170406ee3bb9b5db(var_83b8b49ebb084874, traversal, results, player.var_2a5828c782545493);
}

function private function_33e303076af75275(traversal) {
  self endon(#"hash_bcfca485846c3cf3");

  while(!self botisdoingtraversal(traversal.var_329e163a370b1682)) {
    waitframe();
  }

  self.var_2a5828c782545493 = 1;
}

function private function_170406ee3bb9b5db(var_d930f2f274e809b9, traversal, results, var_20d478776218fde3) {
  situation = "unknown";
  comment = "";
  reachedgoal = results == "goal";

  if(reachedgoal && var_20d478776218fde3) {
    situation = "pass";
    comment = "Completed successfully";
  } else if(reachedgoal && !var_20d478776218fde3) {
    situation = "never used traversal";
    comment = "Reached goal without using traversal";
  } else if(results == "bad_path" || results == "no_path") {
    situation = results;
    comment = "Pathfinding failed: " + results;
  } else if(results == "death") {
    situation = "death";
    comment = "Bot died during traversal";
  } else if(results == "timeout") {
    situation = var_20d478776218fde3 ? "time > " + 4 + "s" : "never used traversal";
    comment = var_20d478776218fde3 ? "Timeout after starting traversal" : "Timeout without using traversal";
  } else if(!reachedgoal) {
    situation = "failed to reach goal";
    comment = "Result: " + results;
  }

  function_b3a0945da58bc585(situation, var_d930f2f274e809b9, traversal, comment);
}

function private function_328c8e9f8f449a0b(value) {
  if(!isDefined(value)) {
    return [-1, -1, -1];
  }

  return [value[0] * 1, value[1] * 1, value[2] * 1];
}

function private function_1d28c180d7bfddab() {
  wait 0.1;
  ascenders = function_f972efbcd627033e();

  foreach(node in ascenders) {
    name = "[" + node.scriptableindex + "]" + node.scriptablename;
    p0 = {
      #targetname: name, #origin: node.start
    };
    p1 = {
      #targetname: name, #origin: node.end
    };
    function_adec9d9b9593ac2("ascender_no_traversal", [p0, p1]);
  }

  ladders = function_4cf22774d398c3f5(210);
  ladders = function_7243d45b5d82f431(ladders, #distanceScore, 4);

  foreach(node in ladders) {
    name = "hash_" + node.hash;
    p0 = {
      #targetname: name, #origin: node.start
    };
    p1 = {
      #targetname: name, #origin: node.end
    };
    function_adec9d9b9593ac2("ladder_no_traversal", [p0, p1], "distanceScore=" + node.distanceScore + " closestNavlink=" + node.var_1dc34cec51b0d205);
  }
}

function private function_b3a0945da58bc585(situation, var_d930f2f274e809b9, traversal, comment) {
  if(situation != "pass") {
    result = 1;
  } else {
    result = 0;
  }

  botentitynumber = self getentitynumber();
  traversaltype = traversal.nodebegin.animscript ?? "";
  var_d51e46999aca9ddb = function_328c8e9f8f449a0b(self.origin);
  var_93c06ebd39a8462a = function_328c8e9f8f449a0b(traversal.nodebegin.origin);
  var_7703496ab1a80a7a = function_328c8e9f8f449a0b(traversal.nodeend.origin);
  var_7f24f12580bdfd9f = [var_d51e46999aca9ddb, var_93c06ebd39a8462a, var_7703496ab1a80a7a];
  var_210fff1f5e19cace = [{
    #description: "Bot position before traversal event", #type: "last_position"}, {
    #description: "Traversal begin position", #type: "begin_position"}, {
    #description: "Traversal end position", #type: "end_position"}];
  var_bcaed025eb4399f7 = [{
    #value: botentitynumber, #key: "bot_entity"}, {
    #value: situation, #key: "situation"}, {
    #value: level.script_noteworthy ?? "", #key: "script_noteworthy"}, {
    #value: level.script_parameters ?? "", #key: "script_parameters"}, {
    #value: var_d930f2f274e809b9 ?? "", #key: "traversal_name"}, {
    #value: traversaltype ?? "", #key: "traversal_type"}, {
    #value: result, #key: "result"}];
  function_297e80c02990460a("traversal_event", "scripts/autotests/mp/test_mp_mit_traversals.gsc", result, var_7f24f12580bdfd9f, var_210fff1f5e19cace, var_bcaed025eb4399f7);
}

function private function_adec9d9b9593ac2(situation = "unknown", traversaltarget, var_451f9627a0d4788b) {
  comment = var_451f9627a0d4788b ?? #"";

  if(situation != "pass") {
    result = 1;
  } else {
    result = 0;
  }

  traversalname = traversaltarget[0].targetname ?? #"";
  traversaltype = #"";
  beginposition = traversaltarget[0].origin;
  endposition = traversaltarget[1].origin;
  var_93c06ebd39a8462a = function_328c8e9f8f449a0b(beginposition);
  var_7703496ab1a80a7a = function_328c8e9f8f449a0b(endposition);
  var_7f24f12580bdfd9f = [var_93c06ebd39a8462a, var_7703496ab1a80a7a];
  var_210fff1f5e19cace = [{
    #description: "Traversal begin position", #type: "begin_position"}, {
    #description: "Traversal end position", #type: "end_position"}];
  var_bcaed025eb4399f7 = [{
    #value: -1, #key: "bot_entity"}, {
    #value: situation, #key: "situation"}, {
    #value: level.script_noteworthy ?? "", #key: "script_noteworthy"}, {
    #value: level.script_parameters ?? "", #key: "script_parameters"}, {
    #value: traversalname ?? "", #key: "traversal_name"}, {
    #value: traversaltype ?? "", #key: "traversal_type"}, {
    #value: comment ?? "", #key: "comment"}];
  function_297e80c02990460a("traversal_event_missing", "scripts/autotests/mp/test_mp_mit_traversals.gsc", result, var_7f24f12580bdfd9f, var_210fff1f5e19cace, var_bcaed025eb4399f7);
}

function private function_297e80c02990460a(eventtype, file, result, positions, var_210fff1f5e19cace, var_bcaed025eb4399f7) {
  var_1c9b0a70bc56211d = autotests_telemetry::function_464ddcba1fc9adbb(positions);
  var_364605b8590d862e = [];

  for(i = 0; i < var_210fff1f5e19cace.size; i++) {
    var_364605b8590d862e[i] = spawnStruct();
    var_364605b8590d862e[i].type = var_210fff1f5e19cace[i].type;
    var_364605b8590d862e[i].description = var_210fff1f5e19cace[i].description;
  }

  var_d0136de86b77689c = [];

  for(i = 0; i < var_bcaed025eb4399f7.size; i++) {
    var_d0136de86b77689c[i] = spawnStruct();
    var_d0136de86b77689c[i].key = var_bcaed025eb4399f7[i].key;
    var_d0136de86b77689c[i].value = var_bcaed025eb4399f7[i].value;
  }

  var_db801ef369aff73 = autotests_telemetry::function_e25d84dbf53bd8ee(var_1c9b0a70bc56211d, autotests_telemetry::function_141347df00c01588(var_364605b8590d862e), eventtype, file, result, autotests_telemetry::function_f65481dc1156878e(var_d0136de86b77689c));
  autotests_telemetry::function_e05503da4def3d78(var_db801ef369aff73, "spatial_events", undefined, 0);
}

function private function_f99c1f7561e06a09() {
  map_index = int(self.parameters[0]);
  var_e8f1301781a50699 = getdvarint(@ "hash_2e6e24fa707c7726", -1);

  if(map_index != var_e8f1301781a50699) {
    setDvar(@ "hash_2e6e24fa707c7726", map_index);
    function_3abe1f9532a7887b("map_restart");
    wait 3;
    return;
  }

  level waittill(#"matchstarttimer_done");
}

function private function_7dec97e62911f552(num_bots) {
  autotests::function_236bde2f214dc486(@ "hash_aa5c2e28a06af46", 0);
  level.var_f39d8360915f8ce3 = getarraykeys(level.var_6b516f32076b18);
  player = autotests_utility_player::get_player();

  for(var_225d87599e8fd02b = num_bots; var_225d87599e8fd02b > 0; var_225d87599e8fd02b--) {
    bot = namespace_7f6baf0172616aef::function_b04d08d80ae08dcb(player);
    thread function_af9d256b12f14d3d(bot);
  }

  while(level.var_f39d8360915f8ce3.size > 0) {
    waitframe();
  }
}

function private function_5c9cc1b12dec1270(var_5b14b63ab9876cf1) {
  self.results[self.results.size] = var_5b14b63ab9876cf1;
}

function private function_af9d256b12f14d3d(player) {
  while(level.var_f39d8360915f8ce3.size > 0) {
    var_83b8b49ebb084874 = level.var_f39d8360915f8ce3[level.var_f39d8360915f8ce3.size - 1];
    level.var_f39d8360915f8ce3[level.var_f39d8360915f8ce3.size - 1] = undefined;
    callback = spawnStruct();
    callback.var_8b1ba281d4d11a1f = &function_5c9cc1b12dec1270;
    callback.results = [];
    var_ac78084276470130[var_83b8b49ebb084874] = callback;
    callback function_1e189454fa9b104(player, var_83b8b49ebb084874);
  }
}