/***********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_mit_traversals.gsc
***********************************************************/

#using script_6276e85e5a96fa38;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_mit;

#namespace test_mp_mit_traversals;

function event_handler[testautomation] main() {
  namespace_fa5c3c010feea31c::function_45effcfcc139e74a("scripts/autotests/mp/test_mp_mit_traversals.gsc", &function_749fab9fb8e11de7, &parameterize);
}

function private function_1e189454fa9b104(player, var_83b8b49ebb084874) {
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Valid Traversal ID?|id_valid", var_83b8b49ebb084874, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 23);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  traversal = level.var_98e28357ae38339b[var_83b8b49ebb084874];
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Traversal found?|trav_found", traversal, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 26);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "begin_position", "Traversal begin position", traversal.nodebegin.origin);
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "end_position", "Traversal end position", traversal.nodeend.origin);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "traversal_type", traversal.nodebegin.animscript ?? "");
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "bot_entity", player getentitynumber());
  var_63a718d91714219d = autotests::function_36ed835262a19e53("traversal.startSegmentStart defined?|start_seg_defined", traversal.var_138cf94d3ecdae0d, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 33);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("traversal.endSegmentEnd defined?|end_seg_defined", traversal.var_1009da0b020c58e5, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 34);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_36ed835262a19e53("traversal.navLinkId defined?|navlink_defined", traversal.var_329e163a370b1682, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 35);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  startpos = traversal.var_138cf94d3ecdae0d;
  endpos = traversal.var_1009da0b020c58e5;
  autotests::function_d84657f448aaeef6("Start on NavMesh|start_on_nav", ispointonnavmesh(startpos, player), "scripts/autotests/mp/test_mp_mit_traversals.gsc", 41);
  autotests::function_d84657f448aaeef6("End on NavMesh|end_on_nav", ispointonnavmesh(endpos, player), "scripts/autotests/mp/test_mp_mit_traversals.gsc", 42);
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
  player notify(#"hash_bcfca485846c3cf3");
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "last_position", "Bot position before traversal event", player.origin);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "bot_path_result", results);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "did_traversal", player.var_2a5828c782545493);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Reached goal position|goal_reached", results, "goal", "scripts/autotests/mp/test_mp_mit_traversals.gsc", 67);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Did a traversal?|trav_used", player.var_2a5828c782545493, "scripts/autotests/mp/test_mp_mit_traversals.gsc", 68);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }
}

function private function_33e303076af75275(traversal) {
  self endon(#"hash_bcfca485846c3cf3");

  while(!self botisdoingtraversal(traversal.var_329e163a370b1682)) {
    waitframe();
  }

  self.var_2a5828c782545493 = 1;
}

function private function_dac81a146a1b98db(var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  var_24a5f54ad0fb947a = 10000;
  starttime = gettime();
  endtime = starttime + var_24a5f54ad0fb947a;

  while(true) {
    if(var_c9ebb6fec968f847 && var_beb6c75cc70254c5) {
      result = function_697f36edcf3f254f(var_c9ebb6fec968f847, var_beb6c75cc70254c5);
    } else {
      result = function_697f36edcf3f254f();
    }

    if(isDefined(result)) {
      if(result == 1) {
        return function_d22f464d90780c6d();
      }

      return [];
    }

    wait 1;

    if(gettime() >= endtime) {
      return [];
    }
  }
}

function private function_d22f464d90780c6d() {
  lookup = [];
  var_cfe194ca492ff52c = 122880;

  while(true) {
    traversal = function_c55a3d225ff5d027();

    if(!isDefined(traversal)) {
      break;
    }

    if(!(traversal.usageflag &var_cfe194ca492ff52c)) {
      continue;
    }

    id = string(traversal.var_329e163a370b1682);

    if(isDefined(traversal.nodebegin) && isDefined(traversal.nodebegin.target)) {
      id = traversal.nodebegin.target;
    }

    lookup[id] = traversal;
  }

  return lookup;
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
  var_d51e46999aca9ddb = namespace_fa5c3c010feea31c::function_328c8e9f8f449a0b(self.origin);
  var_93c06ebd39a8462a = namespace_fa5c3c010feea31c::function_328c8e9f8f449a0b(traversal.nodebegin.origin);
  var_7703496ab1a80a7a = namespace_fa5c3c010feea31c::function_328c8e9f8f449a0b(traversal.nodeend.origin);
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
  namespace_fa5c3c010feea31c::function_84dbc5f7b3acce80("traversal_event", "scripts/autotests/mp/test_mp_mit_traversals.gsc", result, var_7f24f12580bdfd9f, var_210fff1f5e19cace, var_bcaed025eb4399f7);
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
  var_93c06ebd39a8462a = namespace_fa5c3c010feea31c::function_328c8e9f8f449a0b(beginposition);
  var_7703496ab1a80a7a = namespace_fa5c3c010feea31c::function_328c8e9f8f449a0b(endposition);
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
  namespace_fa5c3c010feea31c::function_84dbc5f7b3acce80("traversal_event_missing", "scripts/autotests/mp/test_mp_mit_traversals.gsc", result, var_7f24f12580bdfd9f, var_210fff1f5e19cace, var_bcaed025eb4399f7);
}

function private function_ce41dfb6d3100dfd() {
  return {
    #var_7c0ad3ecc4eafdbd: "scripts/autotests/mp/test_mp_mit_traversals.gsc", #var_6b7f0911cb91054a: "traversal_event", #var_db86da194d47f8f2: &function_1e189454fa9b104, #var_4182163638fd37ed: &function_dac81a146a1b98db
  };
}

function private parameterize(var_51f2fb6bd8a20fdc) {
  return namespace_fa5c3c010feea31c::function_b7fe9eed6b7b2a72(var_51f2fb6bd8a20fdc, function_ce41dfb6d3100dfd());
}

function function_749fab9fb8e11de7() {
  namespace_fa5c3c010feea31c::function_a10f1915e22ab0d4(function_ce41dfb6d3100dfd());
}