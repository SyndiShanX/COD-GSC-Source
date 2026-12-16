/*******************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\autotests\test_vehicles_pathing.gsc
*******************************************************/

#using scripts\autotests\autotests;
#using scripts\autotests\autotests_utility_player;
#using scripts\common\math;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace test_vehicles_pathing;

function event_handler[testautomation] main() {
  autotests::function_408dc80eefa6b939("scripts/autotests/test_vehicles_pathing.gsc", #"hash_b8cdae606e5432fa", &function_749fab9fb8e11de7, &setup, &function_36837ec5b1ae54d7);
}

function setup() {
  autotests::function_5c8c87763724c132();
  utility::flag_wait("vehicle_init_done");
  return true;
}

function function_749fab9fb8e11de7() {
  bundle = autotests::function_7e5880a960bfb79c(self.test.var_b7e05896f5147704);
  player = autotests_utility_player::get_player();
  level.autotests.var_2d8db9854390eecd.player = player;
  level.autotests.var_2d8db9854390eecd.bundle = bundle;

  if(bundle.var_a4b59e60379a557) {
    autotests::function_4ddb63d6ba60493b("P2P Pathing");
    var_e0643153a905428 = function_a06249d2bb46c4ed() ?? 0;
    var_e0643153a905428 = autotests::function_e496a326e5d58a25("P2P Pathing", var_e0643153a905428, undefined, undefined, "scripts/autotests/test_vehicles_pathing.gsc", 49);
    autotests::function_6bea76bb2060a98a("P2P Pathing");
    autotests::function_fd908a9139754710(var_e0643153a905428);
  }

  return false;
}

function function_36837ec5b1ae54d7() {
  level notify(#"test_vehicles_pathing_finished");
  veh = level.autotests.var_2d8db9854390eecd.veh;

  if(isDefined(veh)) {
    veh delete();
  }

  player = level.autotests.var_2d8db9854390eecd.player;

  if(isDefined(player)) {
    player autotests_utility_player::function_ce45d131f812afd0();
  }
}

function function_a06249d2bb46c4ed() {
  player = level.autotests.var_2d8db9854390eecd.player;
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  points = player function_b22209e5110e996d();
  var_63a718d91714219d = autotests::function_36ed835262a19e53("[" + (bundle.var_4fa6773281b28978 ?? 10) + "] points were generated?", points, "scripts/autotests/test_vehicles_pathing.gsc", 78);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  veh = function_4298ed01dc62c70d(points);
  var_63a718d91714219d = autotests::function_36ed835262a19e53("Was able to spawn vehicle? [" + bundle.var_1cdd682debbaa95e + "]", veh, "scripts/autotests/test_vehicles_pathing.gsc", 81);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  level.autotests.var_2d8db9854390eecd.veh = veh;
  veh thread function_375ac4c1753c0b95(points);
  player thread function_199c91e38250a08a(veh);
  var_a141b7cf344b5f45 = bundle.testdurationseconds ?? 30;
  result = level utility::waittill_any_timeout(var_a141b7cf344b5f45, "test_vehicles_pathing_finished");
  var_63a718d91714219d = autotests::function_d84657f448aaeef6("Navigated points within " + var_a141b7cf344b5f45 + "s?", result != "timeout", "scripts/autotests/test_vehicles_pathing.gsc", 89);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  var_63a718d91714219d = autotests::function_e5041006e5cc3d56("Made it to destination?", bundle.var_ed386cd288baf38c ?? 100, distance(veh.origin, points[points.size - 1]), "scripts/autotests/test_vehicles_pathing.gsc", 91);

  if(!autotests::function_5a030dd4450c1448(var_63a718d91714219d)) {
    if(autotests::function_561cb32cd7469145()) {
      return;
    }

    autotests::function_fd908a9139754710(var_63a718d91714219d);
  }

  return 0;
}

function private function_b22209e5110e996d() {
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  radius = bundle.var_53c46b49a1ed6c13 ?? 1000;
  num_points = bundle.var_4fa6773281b28978 ?? 10;
  height_offset = bundle.var_486118fd8e2d82a5 ?? 50;

  origin_override = getdvarvector(@ "hash_8862ce25b633d8a9", self.origin);

  if(origin_override != self.origin) {
    self setOrigin(origin_override);
  }

  slice = math::round_float(360 / num_points, 0, 0);
  points = [];
  t = 0;

  while(t < 360) {
    x = radius * cos(t) + self.origin[0];
    y = radius * sin(t) + self.origin[1];
    points[points.size] = (x, y, self.origin[2] + height_offset);
    t += slice;
  }

  if(points.size < num_points) {
    return;
  }

  return points;
}

function private function_4298ed01dc62c70d(points) {
  bundle = level.autotests.var_2d8db9854390eecd.bundle;
  veh_ref = bundle.var_1cdd682debbaa95e ?? "veh_rex_lnd_6x6";
  veh_origin = points[0];
  var_3d756cf9ee2952e6 = vectortoangles(vectorNormalize(points[1] - veh_origin));
  veh = vehicle::spawn(veh_ref, {
    #angles: var_3d756cf9ee2952e6, #origin: veh_origin
  });

  if(!isDefined(veh)) {
    return;
  }

  veh addcomponent("p2p");
  veh function_eb88c4e66edbc855("p2p", "checkStuck", 0);
  veh function_eb88c4e66edbc855("p2p", "brakeAtGoal", 0);
  veh function_eb88c4e66edbc855("p2p", "stopAtGoal", veh vehicle::ishelicopter());
  veh function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(bundle.p2p_speed ?? 45));
  veh function_eb88c4e66edbc855("p2p", "goalThreshold", bundle.var_ed386cd288baf38c ?? 100);
  return veh;
}

function private function_375ac4c1753c0b95(points) {
  level endon(#"game_ended");
  level endon(#"test_vehicles_pathing_finished");

  foreach(index, point in points) {
    sphere(point, 25, (0, 1, 0), 0, 300);

    self function_eb88c4e66edbc855("p2p", "goalPoint", point);
    self waittill(#"near_goal");
    autotests::function_9b1a7c6c9511053d("Made it to point[" + index + "]: " + point);
  }

  level notify(#"test_vehicles_pathing_finished");
}

function private function_199c91e38250a08a(veh) {
  level endon(#"game_ended");
  level endon(#"test_vehicles_pathing_finished");
  bundle = level.autotests.var_2d8db9854390eecd.bundle;

  if(bundle.var_eacccfe4a9ee95c4) {
    self setOrigin(veh.origin * (1, 1, 0) + (300, 0, self.origin[2]));
  }

  childthread autotests_utility_player::function_9275480f08b78840(veh);
}