/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_mit_roaming.gsc
********************************************************/

#using script_6276e85e5a96fa38;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_mit;
#using scripts\common\utility;

#namespace test_mp_mit_roaming;

function event_handler[testautomation] main() {
  namespace_fa5c3c010feea31c::function_45effcfcc139e74a("scripts/autotests/mp/test_mp_mit_roaming.gsc", &function_749fab9fb8e11de7, &parameterize);
}

function private parameterize(var_51f2fb6bd8a20fdc) {
  if(getdvarint(@ "hash_19b4bb343765193f", 1) == 1) {
    return [];
  }

  parsed = var_51f2fb6bd8a20fdc.var_875fc462a0bca171;
  base = function_442610a81ceb0394(parsed);
  return namespace_fa5c3c010feea31c::function_b9d5c5769852731d(base, parsed.var_88974562b3d003ba);
}

function private function_442610a81ceb0394(parsed) {
  level.var_98e28357ae38339b = undefined;
  range = namespace_fa5c3c010feea31c::function_49ecc308f2226722(parsed);

  if(isDefined(range)) {
    return range;
  }

  sample = parsed.named["sample"] ?? "connectivity";
  level.var_98e28357ae38339b = function_cd9e375e6d8f2924(sample, parsed.named);
  return getarraykeys(level.var_98e28357ae38339b);
}

function function_749fab9fb8e11de7() {
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Has parameter?", self.parameters.size >= 1, "scripts/autotests/mp/test_mp_mit_roaming.gsc", 63);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  params = self.var_53c60e40354410ab.params;
  sample = params.named["sample"] ?? "connectivity";

  if(params.arenaindex < 0) {
    if(!isDefined(level.var_98e28357ae38339b)) {
      level.var_98e28357ae38339b = function_cd9e375e6d8f2924(sample, params.named);
    }
  }

  namespace_fa5c3c010feea31c::function_a10f1915e22ab0d4(function_feee0563d4a206d0());
}

function private function_feee0563d4a206d0() {
  return {
    #var_7c0ad3ecc4eafdbd: "scripts/autotests/mp/test_mp_mit_roaming.gsc", #var_6b7f0911cb91054a: "roaming_event", #var_db86da194d47f8f2: &function_35de770b321171d7, #var_4182163638fd37ed: &function_b42686ac93216910
  };
}

function private function_cd9e375e6d8f2924(sample, named) {
  if(sample == "random") {
    count = int(named["count"] ?? 50);
    foundindex = namespace_fa5c3c010feea31c::function_35af25b427c6e001();

    if(foundindex != -1) {
      var_c5067745bf09ec8f = getxhash("multi_arena_map_" + foundindex);
      level.var_3f72be11636d5c5c = count;
      return namespace_fa5c3c010feea31c::function_662871d9ef7d6a6c(var_c5067745bf09ec8f, &function_69e2d5fc2fd7a8a9);
    }

    return namespace_fa5c3c010feea31c::function_8adc45a70f34952d(count, undefined, undefined);
  }

  return namespace_fa5c3c010feea31c::function_67abb87aa75e6351(function_feee0563d4a206d0());
}

function private function_69e2d5fc2fd7a8a9(var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  count = level.var_3f72be11636d5c5c ?? 50;
  return namespace_fa5c3c010feea31c::function_8adc45a70f34952d(count, var_c9ebb6fec968f847, var_beb6c75cc70254c5);
}

function function_b42686ac93216910(var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  lookup = [];
  function_7ca38f9f69bb3e7c(var_c9ebb6fec968f847, var_beb6c75cc70254c5);

  while(mit_hasnextedge()) {
    edgeinfo = mit_getnextedge();
    startpos = edgeinfo.startpos;
    endpos = edgeinfo.endpos;

    if(var_c9ebb6fec968f847 && var_beb6c75cc70254c5) {
      if(!function_65dadd7c402358e7(startpos, var_c9ebb6fec968f847, var_beb6c75cc70254c5) || !function_65dadd7c402358e7(endpos, var_c9ebb6fec968f847, var_beb6c75cc70254c5)) {
        continue;
      }
    }

    id = namespace_fa5c3c010feea31c::function_dc2e211727d1d124(startpos) + "_to_" + namespace_fa5c3c010feea31c::function_dc2e211727d1d124(endpos);
    edge = spawnStruct();
    edge.startpos = startpos;
    edge.endpos = endpos;
    edge.edgeindex = edgeinfo.index;
    lookup[id] = edge;
  }

  return lookup;
}

function private function_7ca38f9f69bb3e7c(var_c9ebb6fec968f847 = undefined, var_beb6c75cc70254c5 = undefined) {
  if(var_c9ebb6fec968f847 && var_beb6c75cc70254c5) {
    z = level.var_c9730d48ae5087bf ?? 0;
    var_1242bdda5611f171 = (var_c9ebb6fec968f847[0], var_c9ebb6fec968f847[1], z);
    var_be028c9439f58c73 = (var_beb6c75cc70254c5[0], var_beb6c75cc70254c5[1], z);
    function_ebf5a806f463e44d(var_1242bdda5611f171, var_be028c9439f58c73, 0.1);
    return;
  }

  var_2f9dde80821b48cc = [];

  foreach(gulag in utility::getStructArray("gulag", "targetname")) {
    var_2f9dde80821b48cc[var_2f9dde80821b48cc.size] = gulag.origin;
  }

  if(var_2f9dde80821b48cc.size == 0) {
    mit_initializeedgesdata(0.1);
    return;
  }

  mit_initializeedgesdata(0.1, var_2f9dde80821b48cc, 1500, 600);
}

function private function_65dadd7c402358e7(pos, var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  return pos[0] >= var_c9ebb6fec968f847[0] && pos[0] <= var_beb6c75cc70254c5[0] && pos[1] >= var_c9ebb6fec968f847[1] && pos[1] <= var_beb6c75cc70254c5[1];
}

function function_35de770b321171d7(player, var_70031b9244365f37) {
  autotests::function_6e935ecca01c86b3(var_70031b9244365f37);
  edge = level.var_98e28357ae38339b[var_70031b9244365f37];
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Edge found?|edge_found", edge, "scripts/autotests/mp/test_mp_mit_roaming.gsc", 187);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  function_628909df3176a421(player, var_70031b9244365f37, edge.startpos, edge.endpos);
}

function private function_628909df3176a421(player, var_70031b9244365f37, startpos, endpos) {
  player autotests_utility_player::function_c197b96f8b3889c(startpos);
  player botsetpathingstyle("scripted");
  player botsetdifficultysetting("slideChance", 0);
  player botsetscriptgoal(endpos, 32, "tactical");
  player botsetshorttermgoal(1);
  player.var_5d7906f2287d6c6e = [startpos];
  player.var_f69be254765b155f = undefined;
  player.var_5359ae9cc2ac77ee = undefined;
  player.var_b3fae8081f376f0a = undefined;
  player childthread function_8ce92892a08d5915();
  player childthread function_f8ff99d5c8ad4770(endpos);
  player childthread function_770f0ae41bf1d343(endpos);
  player childthread function_f7ff8c4b3ca6a912(endpos);
  player utility::waittill_any_in_array(["roaming_fall_check_done", "roaming_stuck_check_done", "roaming_path_check_done"]);
  player notify(#"hash_31a0b91a4646d799");
  situation = player.var_f69be254765b155f;
  comment = player.var_5359ae9cc2ac77ee;

  if(situation == "bad_path_no_path_to_script_goal") {
    var_bbdc6e75f37f9899 = function_c9b6697f593d5c1b(player, endpos, startpos);

    if(var_bbdc6e75f37f9899 == "goal") {
      situation = "bad_path_no_path_to_script_goal_reversed_ok";
      comment = "forward had no path; reverse succeeded";
    }
  }

  result = situation == "goal" || situation == "bad_path_no_path_to_script_goal_reversed_ok" ? 0 : 1;
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "bot_position", "Player position when test ended", player.origin);
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "start_position", "Edge start (teleport position)", startpos);
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "end_position", "Edge end (script goal)", endpos);
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "fall_position", "Position where fall was first detected (-1,-1,-1 if none)", player.var_b3fae8081f376f0a);
  var_962931af720304f8 = "";

  if(isDefined(player.var_5d7906f2287d6c6e)) {
    foreach(point in player.var_5d7906f2287d6c6e) {
      var_962931af720304f8 += point + " ";
    }

    if(var_962931af720304f8.size > 800) {
      HISTORY = player.var_5d7906f2287d6c6e;
      step = int(max(1, HISTORY.size / 26.6667));
      var_962931af720304f8 = "";
      i = 0;

      while(i < HISTORY.size) {
        var_962931af720304f8 += HISTORY[i] + " ";
        i += step;
      }
    }
  }

  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "situation", situation ?? "");
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "comment", comment ?? "");
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "track", var_962931af720304f8);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Reached goal?|goal_reached", result, 0, "scripts/autotests/mp/test_mp_mit_roaming.gsc", 254);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player.var_f69be254765b155f = undefined;
  player.var_5359ae9cc2ac77ee = undefined;
  player.var_5d7906f2287d6c6e = undefined;
  player.var_b3fae8081f376f0a = undefined;
}

function private function_c9b6697f593d5c1b(player, var_253b37320b038631, var_b8b66816c4790f50) {
  player autotests_utility_player::function_c197b96f8b3889c(var_253b37320b038631);
  player botsetscriptgoal(var_b8b66816c4790f50, 32, "tactical");
  player botsetshorttermgoal(1);
  return player bots_util::bot_waittill_goal_or_fail(120);
}

function private function_8ce92892a08d5915() {
  self endon(#"hash_31a0b91a4646d799");
  lastorigin = self.origin;

  while(true) {
    wait 0.5;

    if(distancesquared(lastorigin, self.origin) > 100) {
      lastorigin = self.origin;
      self.var_5d7906f2287d6c6e[self.var_5d7906f2287d6c6e.size] = lastorigin;
    }
  }
}

function private function_f8ff99d5c8ad4770(target) {
  self endon(#"hash_31a0b91a4646d799");
  lastpos = undefined;
  startfalltime = undefined;

  while(true) {
    wait 0.5;

    if(self isonground() || self isswimming() || self botisdoingtraversal()) {
      lastpos = undefined;
      startfalltime = undefined;
      continue;
    }

    curpos = self.origin;

    if(isDefined(lastpos)) {
      fallingspeed = (lastpos[2] - curpos[2]) / 0.5;

      if(fallingspeed > 100) {
        if(!isDefined(startfalltime)) {
          startfalltime = gettime();
          self.var_b3fae8081f376f0a = lastpos;
        }

        if(gettime() - startfalltime >= 4000) {
          self.var_f69be254765b155f = "custom_fall";
          self.var_5359ae9cc2ac77ee = undefined;
          self notify(#"roaming_fall_check_done");
          return;
        }
      } else {
        startfalltime = undefined;
      }
    }

    lastpos = curpos;
  }
}

function private function_770f0ae41bf1d343(target) {
  self endon(#"hash_31a0b91a4646d799");

  for(lastpos = self.origin; true; lastpos = self.origin) {
    wait 10;
    var_d5e1531f15c27603 = gettime();

    while(distance(lastpos, self.origin) < 32) {
      if(gettime() - var_d5e1531f15c27603 < 5000) {
        waitframe();
        continue;
      }

      reason = function_4d9c50f9a7a17f5c(self, 64);

      if(!isDefined(reason)) {
        reason = function_111ec4c1057da138(self, 64);
      }

      self.var_f69be254765b155f = "custom_stuck";
      self.var_5359ae9cc2ac77ee = reason;
      self notify(#"roaming_stuck_check_done");
      return;
    }
  }
}

function private function_f7ff8c4b3ca6a912(target) {
  self endon(#"hash_31a0b91a4646d799");
  pathevents = ["goal", "off_navmesh", "bad_path_door_blocker_door_owner", "bad_path_door_blocker_invalid_client", "bad_path_stuck", "bad_path_stuck_in_traversal", "bad_path_fell_over_edge", "bad_path_fell_over_edge_when_jumping", "bad_path_no_path_to_script_goal", "bad_path_no_path_to_zone_goal", "bad_path_goal_cleared", "bad_path_owner_collide", "bad_path_tacpoint_invalid", "bad_path_no_tac_point", "bad_path_dvar"];
  endtime = gettime() + 120000;

  while(true) {
    result = utility::waittill_any_in_array_or_timeout(pathevents, 2);

    if(result == "timeout") {
      if(gettime() < endtime) {
        continue;
      }

      self.var_f69be254765b155f = "timeout";
      self.var_5359ae9cc2ac77ee = undefined;
    } else {
      self.var_f69be254765b155f = result;
      self.var_5359ae9cc2ac77ee = undefined;
    }

    self notify(#"roaming_path_check_done");
    return;
  }
}

function private function_111ec4c1057da138(bot, dist) {
  nodes = getnodesinradius(bot.origin, dist, 0);

  foreach(node in nodes) {
    if(isDefined(node.animscript) && issubstr(node.animscript, "ladder")) {
      return "ladder";
    }
  }
}

function private function_4d9c50f9a7a17f5c(bot, dist) {
  traceresult = navtrace(bot.origin, anglesToForward(bot.angles) * dist + bot.origin);

  if(traceresult) {
    doors = getentitylessscriptablearray(undefined, undefined, bot.origin, dist, "door");

    foreach(door in doors) {
      includedangle = anglesdelta(door.angles, bot.angles);
      var_7708693957d4270e = includedangle < 100 && includedangle > 80;

      if(var_7708693957d4270e) {
        return (door scriptabledoorisclosed() ? "closed_door" : "opened_door");
      }
    }
  }
}