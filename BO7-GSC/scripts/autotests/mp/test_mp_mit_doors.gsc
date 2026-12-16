/******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\mp\test_mp_mit_doors.gsc
******************************************************/

#using script_6276e85e5a96fa38;
#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\autotests\mp\autotests_utility_mit;
#using scripts\mp\bots\bots_util;

#namespace test_mp_mit_doors;

function event_handler[testautomation] main() {
  namespace_fa5c3c010feea31c::function_45effcfcc139e74a("scripts/autotests/mp/test_mp_mit_doors.gsc", &function_749fab9fb8e11de7, &parameterize);
}

function private function_f4c6ecf86a985532(player, var_53446d7694b6f11a) {
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Valid Door ID?|id_valid", var_53446d7694b6f11a, "scripts/autotests/mp/test_mp_mit_doors.gsc", 23);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  door = level.var_98e28357ae38339b[var_53446d7694b6f11a];
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Door found?|door_found", door, "scripts/autotests/mp/test_mp_mit_doors.gsc", 26);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  autotests::function_6e935ecca01c86b3(var_53446d7694b6f11a);
  doorinfo = function_b5e62c5c6f60111d(door);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Can generate test positions?|positions_valid", doorinfo, "scripts/autotests/mp/test_mp_mit_doors.gsc", 31);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "before_door_pos", "Test start position (before door)", doorinfo.beforedoorpos);
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "door_mid_point", "Door center point", doorinfo.midpoint);
  namespace_fa5c3c010feea31c::function_51e9e46c136ac9c3(player, "after_door_pos", "Test goal position (after door)", doorinfo.afterdoorpos);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "door_origin_x", door.origin[0] * 1);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "door_origin_y", door.origin[1] * 1);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "door_origin_z", door.origin[2] * 1);
  door scriptabledoorclose();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Door closed for pass 1?|door_closed_fwd", function_2d7f01a561c759d4(door), "scripts/autotests/mp/test_mp_mit_doors.gsc", 42);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player autotests_utility_player::function_c197b96f8b3889c(doorinfo.beforedoorpos);
  player botsetpathingstyle("scripted");
  player botsetscriptgoal(doorinfo.afterdoorpos, 32, "tactical");
  player botsetshorttermgoal(1);
  player.var_3319c5a920a1a07d = 0;
  player thread function_272144fdbf662b47(doorinfo);
  results = player bots_util::bot_waittill_goal_or_fail(4.5);
  player notify(#"hash_96f10f18612f8d5e");
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "bot_path_result_fwd", results);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "did_cross_fwd", player.var_3319c5a920a1a07d);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Reached goal (forward)|goal_fwd", results, "goal", "scripts/autotests/mp/test_mp_mit_doors.gsc", 57);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Crossed through door (forward)?|cross_fwd", player.var_3319c5a920a1a07d, "scripts/autotests/mp/test_mp_mit_doors.gsc", 58);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  door scriptabledoorclose();
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Door closed for pass 2?|door_closed_rev", function_2d7f01a561c759d4(door), "scripts/autotests/mp/test_mp_mit_doors.gsc", 62);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  player autotests_utility_player::function_c197b96f8b3889c(doorinfo.afterdoorpos);
  player botsetpathingstyle("scripted");
  player botsetscriptgoal(doorinfo.beforedoorpos, 32, "tactical");
  player botsetshorttermgoal(1);
  player.var_3319c5a920a1a07d = 0;
  player thread function_272144fdbf662b47(doorinfo);
  results = player bots_util::bot_waittill_goal_or_fail(4.5);
  player notify(#"hash_96f10f18612f8d5e");
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "bot_path_result_rev", results);
  namespace_fa5c3c010feea31c::function_fc203072b5b37c65(player, "did_cross_rev", player.var_3319c5a920a1a07d);
  var_63a718d91714219d = autotests::function_e50d1006e5d65c04("Reached goal (reverse)|goal_rev", results, "goal", "scripts/autotests/mp/test_mp_mit_doors.gsc", 77);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Crossed through door (reverse)?|cross_rev", player.var_3319c5a920a1a07d, "scripts/autotests/mp/test_mp_mit_doors.gsc", 78);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  door scriptabledoorclose();
}

function private function_272144fdbf662b47(doorinfo) {
  self endon(#"hash_96f10f18612f8d5e");
  var_70195448bdbc410c = doorinfo.door.origin;
  var_bd6776c6c10617d5 = var_70195448bdbc410c + anglesToForward(doorinfo.originangle) * 64;

  for(lastpos = self.origin; true; lastpos = self.origin) {
    waitframe();

    if(function_57b388b15cd6d2a5(lastpos, self.origin, var_70195448bdbc410c, var_bd6776c6c10617d5)) {
      self.var_3319c5a920a1a07d = 1;
    }
  }
}

function private function_2d7f01a561c759d4(door) {
  if(door scriptabledoorisclosed()) {
    return 1;
  }

  door scriptabledoorclose();
  wait 1;
  return door scriptabledoorisclosed();
}

function private function_b5e62c5c6f60111d(door) {
  distances = [100, 70, 50];
  doormidpoint = door function_50ddcb729a6c2820();

  foreach(dis in distances) {
    beforedoorpos = namespace_c54aa8935cdfac9f::function_1882f18076610076(doormidpoint + anglesToForward(door.angles + (0, -90, 0)) * dis);
    afterdoorpos = namespace_c54aa8935cdfac9f::function_1882f18076610076(doormidpoint + anglesToForward(door.angles + (0, 90, 0)) * dis);

    if(distance(beforedoorpos, afterdoorpos) <= 2 * dis * 1.25) {
      return {
        #midpoint: doormidpoint, #afterdoorpos: afterdoorpos, #beforedoorpos: beforedoorpos, #originangle: door.angles, #door: door
      };
    }
  }
}

function private function_57b388b15cd6d2a5(p1, p2, q1, q2) {
  pxmax = p1[0] > p2[0] ? p1[0] : p2[0];
  pxmin = p1[0] > p2[0] ? p2[0] : p1[0];
  var_c0656b4974739ad = p1[1] > p2[1] ? p1[1] : p2[1];
  var_be340b49720c193 = p1[1] > p2[1] ? p2[1] : p1[1];
  var_9739b72758b9a263 = q1[0] > q2[0] ? q1[0] : q2[0];
  var_975dad2758e2071d = q1[0] > q2[0] ? q2[0] : q1[0];
  var_6750351558997656 = q1[1] > q2[1] ? q1[1] : q2[1];
  var_672d471558735634 = q1[1] > q2[1] ? q2[1] : q1[1];

  if(pxmax < var_975dad2758e2071d || var_9739b72758b9a263 < pxmin || var_c0656b4974739ad < var_672d471558735634 || var_6750351558997656 < var_be340b49720c193) {
    return false;
  }

  res1 = (p1[0] - p2[0]) * (q1[1] - p2[1]) - (p1[1] - p2[1]) * (q1[0] - p2[0]);
  res2 = (p1[0] - p2[0]) * (q2[1] - p2[1]) - (p1[1] - p2[1]) * (q2[0] - p2[0]);
  res3 = (q1[0] - q2[0]) * (p1[1] - q2[1]) - (q1[1] - q2[1]) * (p1[0] - q2[0]);
  res4 = (q1[0] - q2[0]) * (p2[1] - q2[1]) - (q1[1] - q2[1]) * (p2[0] - q2[0]);
  return res1 * res2 <= 0 && res3 * res4 <= 0;
}

function private function_ddbc6442c74c8911(var_c9ebb6fec968f847, var_beb6c75cc70254c5) {
  lookup = [];
  doors = getentitylessscriptablearray(undefined, undefined, undefined, undefined, "door");

  foreach(door in doors) {
    if(!door scriptableisdoor() || door function_4f79c45e0fd47b7f()) {
      continue;
    }

    state = door getscriptablepartstate("door", 1);

    if(state != "closed") {
      continue;
    }

    doormidpoint = door function_50ddcb729a6c2820();

    if(isDefined(var_c9ebb6fec968f847) && isDefined(var_beb6c75cc70254c5)) {
      if(doormidpoint[0] < var_c9ebb6fec968f847[0] || doormidpoint[0] > var_beb6c75cc70254c5[0] || doormidpoint[1] < var_c9ebb6fec968f847[1] || doormidpoint[1] > var_beb6c75cc70254c5[1]) {
        continue;
      }
    }

    if(!ispointonnavmesh(doormidpoint)) {
      continue;
    }

    id = namespace_fa5c3c010feea31c::function_dc2e211727d1d124(doormidpoint);

    if(door.targetname) {
      id = door.targetname;
    }

    lookup[id] = door;
  }

  return lookup;
}

function private function_ce41dfb6d3100dfd() {
  return {
    #var_7c0ad3ecc4eafdbd: "scripts/autotests/mp/test_mp_mit_doors.gsc", #var_6b7f0911cb91054a: "door_event", #var_db86da194d47f8f2: &function_f4c6ecf86a985532, #var_4182163638fd37ed: &function_ddbc6442c74c8911
  };
}

function private parameterize(var_51f2fb6bd8a20fdc) {
  return namespace_fa5c3c010feea31c::function_b7fe9eed6b7b2a72(var_51f2fb6bd8a20fdc, function_ce41dfb6d3100dfd());
}

function function_749fab9fb8e11de7() {
  namespace_fa5c3c010feea31c::function_a10f1915e22ab0d4(function_ce41dfb6d3100dfd());
}