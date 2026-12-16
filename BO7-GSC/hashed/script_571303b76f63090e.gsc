/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_571303b76f63090e.gsc
**********************************************/

#using script_2202b0478c57bf0d;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\outofbounds;

#namespace namespace_53e78d0e3aa56732;

function private autoexec __init__system__() {
  system::register(#"hash_be920b15eded9ec1", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  utility::registersharedfunc(#"hash_28a0b953fe991701", #"hash_f82cfa5aa048f078", &function_a6b97d86b3d5be99);

  initdevgui();
}

function private function_a6b97d86b3d5be99(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  groundlocation = namespace_9f3964457e09acb7::function_15ad4ce1fcf6748f(var_43afd42204b001ce.var_838640e7c9cf34be.origin) ?? var_43afd42204b001ce.var_838640e7c9cf34be.origin;
  dropheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_ef8325c1086c2688.dropheight;
  droplocation = (groundlocation[0], groundlocation[1], groundlocation[2] + dropheight);
  var_fbd0503fa8434271 = function_8ef70a4df6596aed(var_ef8325c1086c2688, droplocation);
  angles = generateaxisanglesfromforwardvector(droplocation - var_fbd0503fa8434271, (0, 0, 1));
  goto = {
    #angles: angles, #exit: var_fbd0503fa8434271, #groundorigin: groundlocation, #origin: droplocation
  };
  drone = namespace_df4ff65d6946b16b::spawndrone(goto, var_43afd42204b001ce);

  if(getdvarint(@ "hash_c1f2af137f3c7dd3", 0)) {
    line(goto.exit, goto.origin, (0, 1, 0), undefined, undefined, int(60 / level.framedurationseconds));
  }

  drone function_189d2f8a4ccd9ccf();
  return [drone.package];
}

function private function_8ef70a4df6596aed(var_ef8325c1086c2688, droplocation) {
  direction = anglesToForward((0, randomfloatrange(0, 360), 0));
  mapcorners = [level.mapcorners[0].origin - (1, 1, 0) * var_ef8325c1086c2688.var_c19302c2e279c016, level.mapcorners[1].origin + (1, 1, 0) * var_ef8325c1086c2688.var_c19302c2e279c016];
  mapcenter = lerp(mapcorners[0], mapcorners[1], 0.5);
  mapradius = distance2d(mapcorners[0], mapcorners[1]) * 0.5;
  var_fbd0503fa8434271 = mapcenter + direction * (mapradius + var_ef8325c1086c2688.var_c19302c2e279c016);
  var_fbd0503fa8434271 = function_e0921f2068b7c24e(var_fbd0503fa8434271, mapcorners[0], mapcorners[1]);

  if(isDefined(level.br_circle) && isDefined(level.br_circle.dangercircleent)) {
    var_fbd0503fa8434271 = function_c5c62ef62fb61858(var_fbd0503fa8434271, br_circle::getdangercircleorigin(), br_circle::getdangercircleradius() + var_ef8325c1086c2688.var_c19302c2e279c016);
  }

  var_fbd0503fa8434271 = function_83ec641b3775a747(var_fbd0503fa8434271) + (0, 0, var_ef8325c1086c2688.var_bde4c92c3498277a);
  assert(isDefined(var_fbd0503fa8434271));
  return var_fbd0503fa8434271;
}

function private function_83ec641b3775a747(position, var_f65aa040a8270c4e) {
  result = br_public::function_3881e27a5abdb6ff(position, 30000, undefined, trace::create_contents(0, 1, 1, 1, 0, 0, 0));
  var_a066602569cb2158 = result["position"];

  if(result["fraction"] == 0) {
    return (var_a066602569cb2158[0], var_a066602569cb2158[1], var_f65aa040a8270c4e ?? var_a066602569cb2158[2]);
  }

  return var_a066602569cb2158;
}

function private function_ac45fa86bb645272(start, end, var_12555e5084e4e46a = []) {
  var_fd15319d4621523a = 50;
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 0);
  result = trace::sphere_trace(start, end, var_fd15319d4621523a, var_12555e5084e4e46a, contents);

  if(getdvarint(@ "hash_c1f2af137f3c7dd3", 0) && result["<dev string:x24>"] != 1) {
    sphere(result["<dev string:x2d>"], var_fd15319d4621523a, (1, 0, 0), undefined, int(60 / level.framedurationseconds));
  }

  return result["fraction"] == 1;
}

function function_189d2f8a4ccd9ccf() {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"hash_23d2726520ea7988");
  drone.var_a1e594c2cae42e0b = 0;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  direction = vectornormalize2(drone.goto.origin - drone.goto.exit);

  while(true) {
    var_cc74f38abceb6551 = [drone];

    if(drone.package) {
      var_cc74f38abceb6551[var_cc74f38abceb6551.size] = drone.package;
    }

    nextpoint = function_aae058ee004d27b1(drone.origin, direction, var_ef8325c1086c2688, var_cc74f38abceb6551);
    drone function_394780a9bd37051d(nextpoint.origin, var_ef8325c1086c2688.var_b23dd50afb4efe09 * 20);
    var_30c021a7337760a4 = vectordot(direction, drone.goto.origin - nextpoint.origin) < 0;

    if(var_30c021a7337760a4) {
      drone namespace_df4ff65d6946b16b::function_273cf4bf486db488(var_ef8325c1086c2688);
    }

    if(nextpoint.var_81c9eba782bceba && var_30c021a7337760a4) {
      break;
    }

    if(nextpoint.origin[2] > br_public::function_b4d14b7b48e551af() + var_ef8325c1086c2688.var_bde4c92c3498277a) {
      break;
    }
  }

  exitlocation = drone.origin + direction * 3000 + (0, 0, var_ef8325c1086c2688.var_bde4c92c3498277a - var_ef8325c1086c2688.dropheight);
  drone function_394780a9bd37051d(exitlocation, var_ef8325c1086c2688.var_b23dd50afb4efe09 * 20);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_82fb75eefaf0a89a", drone);
  drone namespace_df4ff65d6946b16b::function_526012cdc7caf315();
  namespace_df4ff65d6946b16b::function_9d0a73236dc5f3dd(drone);
}

function private function_aae058ee004d27b1(start, direction, var_ef8325c1086c2688, var_12555e5084e4e46a = []) {
  step_size = 3000;
  var_72f51b2376d602e2 = outofbounds::ispointinoutofbounds(start);
  nextorigin = undefined;
  var_84c4e7670ed495fa = 0;

  foreach(yawoffset in [0, -22.5, 22.5, -45, 45, -85, 85]) {
    var_40bae6c80e0ca7b3 = start[2] - var_ef8325c1086c2688.dropheight;
    var_a54b537f18f96fa6 = function_83ec641b3775a747(start + rotatevector(direction * step_size, (0, yawoffset, 0)), var_40bae6c80e0ca7b3) + (0, 0, var_ef8325c1086c2688.dropheight);
    var_215aa85a16e92f9c = var_ef8325c1086c2688.var_b23dd50afb4efe09 * 20 * 1;
    var_91988695d86c7d9b = var_a54b537f18f96fa6 + vectorNormalize(var_a54b537f18f96fa6 - start) * var_215aa85a16e92f9c;

    if(var_72f51b2376d602e2 || function_ac45fa86bb645272(start, var_91988695d86c7d9b, var_12555e5084e4e46a)) {
      nextorigin = var_a54b537f18f96fa6;
      var_84c4e7670ed495fa = yawoffset == 0;
      break;
    }

    if(getdvarint(@ "hash_c1f2af137f3c7dd3", 0)) {
      line(start, var_a54b537f18f96fa6, (1, 0, 0), undefined, undefined, int(60 / level.framedurationseconds));
    }
  }

  if(!isDefined(nextorigin)) {
    nextorigin = start + (0, 0, 1000);
  }

  var_81c9eba782bceba = outofbounds::ispointinoutofbounds(nextorigin);
  var_39f26ca6ba7bde46 = 3000;

  if(isDefined(level.br_circle) && isDefined(level.br_circle.dangercircleent)) {
    var_81c9eba782bceba |= !br_circle::function_52d62d96409e20b(nextorigin, var_39f26ca6ba7bde46);
  }

  if(getdvarint(@ "hash_c1f2af137f3c7dd3", 0)) {
    line(start, nextorigin, var_81c9eba782bceba ? (1, 1, 0) : (0, 1, 0), undefined, undefined, int(60 / level.framedurationseconds));
  }

  return {
    #var_81c9eba782bceba: var_81c9eba782bceba, #var_84c4e7670ed495fa: var_84c4e7670ed495fa, #origin: nextorigin
  };
}

function private function_394780a9bd37051d(end, speed) {
  self notify(#"hash_94316aa43ae7c788");
  self endon(#"hash_94316aa43ae7c788");
  var_99fa459137a100e = 0.25;
  var_d1bfee838b42e90d = 0.25;
  drone = self;

  if(!isDefined(drone.velocity)) {
    drone.velocity = (0, 0, 0);
  }

  startvelocity = drone.velocity;
  start = drone.origin;
  drone setscriptablepartstate("redeploy_drone_relocation_sfx", "kiosk_drone_move_sfx");
  var_bc8436790619d11 = 1.5;
  var_96df756199c99128 = 10;
  prevposition = start;

  for(i = 1; i <= var_96df756199c99128; i++) {
    blend = float(i) / var_96df756199c99128;
    position = math::smoothstep(start + startvelocity * blend * var_bc8436790619d11, math::function_b642fd3e37ae7eb4(start, end, blend * var_bc8436790619d11 * speed), blend);
    movetime = var_bc8436790619d11 / var_96df756199c99128;
    var_f4f580c81232414 = drone.velocity;
    drone.velocity = (position - prevposition) / movetime;
    Swerve = vectorNormalize((0, 0, 1) + var_99fa459137a100e * (drone.velocity - var_f4f580c81232414) / movetime / speed + var_d1bfee838b42e90d * drone.velocity / speed);
    prevposition = position;
    drone moveTo(position, movetime);
    drone rotateTo(generateaxisanglesfromupvector(Swerve, drone.angles), movetime);
    wait movetime;
  }

  movetime = distance(drone.origin, end) / speed;
  drone.velocity = (end - drone.origin) / movetime;
  Swerve = vectorNormalize((0, 0, 1) + var_d1bfee838b42e90d * drone.velocity / speed);
  drone moveTo(end, movetime);
  drone rotateTo(generateaxisanglesfromupvector(Swerve, drone.angles), min(var_bc8436790619d11, movetime));
  wait movetime;
  drone setscriptablepartstate("redeploy_drone_relocation_sfx", "kiosk_drone_idle_sfx");
}

function private function_977dafe3d7f3dc2a(data) {
  thread namespace_df4ff65d6946b16b::function_e083636f4fa9aab3(data.attacker);
}

function private function_e0921f2068b7c24e(position, mincorner, maxcorner) {
  profilestart();
  minx = min(mincorner[0], maxcorner[0]);
  maxx = max(mincorner[0], maxcorner[0]);
  miny = min(mincorner[1], maxcorner[1]);
  maxy = max(mincorner[1], maxcorner[1]);
  x = clamp(position[0], minx, maxx);
  y = clamp(position[1], miny, maxy);
  z = position[2];
  result = (x, y, z);

  if(getdvarint(@ "hash_c1f2af137f3c7dd3", 0)) {
    orientedbox(lerp((minx, miny, z), (maxx, maxy, z), 0.5), (maxx - minx, maxy - miny, 0), (0, 0, 0), (0, 1, 0), undefined, int(60 / level.framedurationseconds));
    line(position, result, (0, 1, 0), undefined, undefined, int(60 / level.framedurationseconds));
  }

  profilestop();
  return result;
}

function private function_c5c62ef62fb61858(position, center, radius) {
  profilestart();
  distancesq = distance2dsquared(position, center);

  if(distancesq > squared(radius)) {
    result = center + vectornormalize2(position - center) * radius;
    result = (result[0], result[1], position[2]);

    if(getdvarint(@ "hash_c1f2af137f3c7dd3", 0)) {
      circle(center, radius, undefined, (0, 1, 0), undefined, int(60 / level.framedurationseconds), 32);
      line(position, result, (0, 1, 0), undefined, undefined, int(60 / level.framedurationseconds));
    }

    profilestop();
    return result;
  } else {
    profilestop();
    return position;
  }

  profilestop();
}

function private initdevgui() {
  devgui::function_9082edeb5db93280("<dev string:x3c>");
  devgui::function_cd4e263c1f3018ae("<dev string:x5a>", "<dev string:x7a>", &function_fbc90b1faef1d768);
  devgui::function_77df7fe7dd273e10();
}

function private function_fbc90b1faef1d768(params) {
  var_43afd42204b001ce = level.package_airdrop.var_7ddb05aec45027d8["<dev string:x97>"];
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  for(i = 0; i < int(params[0]); i++) {
    droplocation = namespace_9f3964457e09acb7::function_4c196eb0fa6f3ddb();
    prev = function_8ef70a4df6596aed(var_ef8325c1086c2688, droplocation);
    direction = vectornormalize2(droplocation - prev);

    for(j = 0; j < int(params[1]); j++) {
      nextpoint = function_aae058ee004d27b1(prev, direction, var_ef8325c1086c2688);
      prev = nextpoint.origin;
      waitframe();
      var_30c021a7337760a4 = vectordot(direction, droplocation - nextpoint.origin) < 0;

      if(nextpoint.var_81c9eba782bceba && var_30c021a7337760a4) {
        break;
      }
    }
  }
}

# /