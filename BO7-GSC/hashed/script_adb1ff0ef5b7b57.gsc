/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_adb1ff0ef5b7b57.gsc
*********************************************/

#using script_3d2770dc09c1243;
#using scripts\autotests\autotests;
#using scripts\common\utility;
#using scripts\common\vehicle_roads;
#using scripts\common\vehicle_tracking;
#using scripts\mp\utility\game_utility;

#namespace namespace_ddb4497e5cfa385c;

function function_5a030dd4450c1448(var_e0643153a905428) {
  return !isDefined(var_e0643153a905428) || var_e0643153a905428 == 0 || var_e0643153a905428 == 5 || var_e0643153a905428 == 10 || var_e0643153a905428 == 9;
}

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/mp/test_mp_mit_roadnetwork.gsc", #"hash_b8cdae606e5432fa", &function_749fab9fb8e11de7, &setup, &function_36837ec5b1ae54d7);
}

function private function_36837ec5b1ae54d7() {
  level.var_5613c4ec1d021fbf = 0;
}

function private setup() {
  autotests::function_5c8c87763724c132();
  utility::flag_wait("vehicle_init_done");
  level.var_5613c4ec1d021fbf = 0;
  wait 30;
  return true;
}

function private function_749fab9fb8e11de7() {
  var_99c2e1e399b978d5 = 0;
  var_95127e6f3c0e2708 = 0;
  contents = physics_createcontents(["physicscontents_item", "physicscontents_glass", "physicscontents_vehicleclip", "physicscontents_playerclip"]);
  ignore = vehicle_tracking::function_5820a38c9873992e();
  caststhisframe = 0;
  var_27994b09a1d37d56 = [];

  foreach(road in level.roads) {
    var_27994b09a1d37d56 = arraycombineunique(var_27994b09a1d37d56, road.connections, [road.key]);
  }

  visited = [];

  foreach(targetname in var_27994b09a1d37d56) {
    vehiclenode = vehicle_roads::function_d5de32e196353afe(targetname);

    if(visited[vehiclenode.index]) {
      continue;
    }

    visited[vehiclenode.index] = 1;
    vehiclenode.groundpos = utility::drop_to_ground(vehiclenode.origin, 200) + (0, 0, 125);

    if(distance(vehiclenode.origin, vehiclenode.groundpos) > 5000) {
      vehiclenode.groundpos = getclosestpointonnavmesh(vehiclenode.origin, level.vehiclenavmeshlayer) + (0, 0, 125);
    }

    while(vehiclenode.target) {
      var_99c2e1e399b978d5 += 1;
      startorigin = vehiclenode.groundpos;
      vehiclenode = vehicle_roads::function_d5de32e196353afe(vehiclenode.target);

      if(visited[vehiclenode.index]) {
        break;
      }

      visited[vehiclenode.index] = 1;
      vehiclenode.groundpos = utility::drop_to_ground(vehiclenode.origin, 200) + (0, 0, 125);

      if(distance(vehiclenode.origin, vehiclenode.groundpos) > 5000) {
        vehiclenode.groundpos = getclosestpointonnavmesh(vehiclenode.origin, level.vehiclenavmeshlayer) + (0, 0, 125);
      }

      cast = physics_spherecast(startorigin, vehiclenode.groundpos, 50, contents, ignore, "physicsquery_closest", "physicsquery_any", 1);

      if(cast.size > 0 && isDefined(cast[0][0]["position"])) {
        var_f758dc4bc27ef559 = [{
          #targetname: "road_start_" + vehiclenode.index, #origin: startorigin
        }, {
          #targetname: "road_end_" + vehiclenode.index, #origin: vehiclenode.groundpos
        }];
        var_6576387f677aa7f1 = cast[0][0]["position"];
        comment = "blockage_at=" + var_6576387f677aa7f1 + " distance=" + distance(startorigin, var_6576387f677aa7f1);
        report("road_blockage", undefined, startorigin, var_f758dc4bc27ef559, comment);

        line(startorigin, vehiclenode.groundpos, (1, 0, 0), 1, 0, 100000);
        sphere(cast[0][0]["<dev string:x24>"], 20, (1, 0, 0), 0, 100000);

        var_95127e6f3c0e2708 += 1;
      }

      caststhisframe += 1;

      if(caststhisframe >= 50) {
        waitframe();
        caststhisframe = 0;
      }
    }
  }
}

function private report(situation, bot, position, var_fa2f1ff15de136f1, var_451f9627a0d4788b) {
  if(!level.var_5613c4ec1d021fbf) {
    var_f46577c0d4561ee3 = getDvar(@ "hash_9adc8d5f877452cc", "0");
    mapname = game_utility::getmapname();
    logstring("[MIT] Task; " + var_f46577c0d4561ee3 + "; " + mapname);
    header = "#time; #situation; #bot; #lastPosition; #roadSegmentStart; #roadSegmentEnd; #comment";
    mit::outputlog("RoadNetwork", header);
    level.var_5613c4ec1d021fbf = 1;
  }

  botentitynumber = "";

  if(isDefined(bot)) {
    botentitynumber = bot getentitynumber();
  }

  lastposition = "";

  if(isDefined(position)) {
    lastposition = position;
  }

  var_cafab89380860fdb = "";
  var_3111b21a2aff343e = "";

  if(isDefined(var_fa2f1ff15de136f1)) {
    var_cafab89380860fdb = var_fa2f1ff15de136f1[0].origin;
    var_3111b21a2aff343e = var_fa2f1ff15de136f1[1].origin;
  }

  comment = "";

  if(isDefined(var_451f9627a0d4788b)) {
    comment = var_451f9627a0d4788b;
  }

  reportstring = gettime() + "; " + situation + "; " + botentitynumber + "; " + lastposition + "; " + var_cafab89380860fdb + "; " + var_3111b21a2aff343e + "; " + comment;
  mit::outputlog("Roadnetwork", reportstring);
}