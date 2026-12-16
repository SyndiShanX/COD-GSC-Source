/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_c130.gsc
***********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_infils_util.gsc;
#using scripts\mp\br\gametypes\br_infils_legacy.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_gametype_truckwar.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_7b1e082b2533e255;
#using scripts\common\debug;
#using scripts\common\math;
#using scripts\common\scripted_widgets;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\parachute;

#namespace br_c130;

function init() {
  flags::gameflaginit("br_ready_to_jump", 0);
  setdvarifuninitialized(@ "hash_4ae50abb410517ab", 2);
}

function spawnc130pathstruct(centeroverride, radiusoverride) {
  pathparamsstruct = makepathparamsstruct(centeroverride, radiusoverride);
  pathstruct = makepathstruct(pathparamsstruct);
  return pathstruct;
}

function makepathparamsstruct(centeroverride, radiusoverride) {
  var_f89d5be7cd32a682 = 160;
  var_f87a45e7cd0c2e68 = 200;

  if(isDefined(centeroverride)) {
    centerpt = centeroverride;
  } else {
    centerpt = (0, 0, 0);
  }

  if(level.mapname == "mp_torez") {
    var_f89d5be7cd32a682 = 165;
    var_f87a45e7cd0c2e68 = 195;
    centerpt = (3000, -2000, 0);
  }

  twopi = 6.28318;
  randomangle = randomfloatrange(0, 360);
  endangleoffset = randomfloatrange(var_f89d5be7cd32a682, var_f87a45e7cd0c2e68);

  if(isDefined(radiusoverride)) {
    r = radiusoverride;
  } else {
    r = level.br_level.br_circleradii[0];
  }

  paramstruct = spawnStruct();
  paramstruct.r = r;
  paramstruct.randomangle = randomangle;
  paramstruct.endangleoffset = endangleoffset;
  paramstruct.centerpt = centerpt;
  return paramstruct;
}

function makepathstruct(pathparamsstruct) {
  r = pathparamsstruct.r;
  randomangle = pathparamsstruct.randomangle;
  endangleoffset = pathparamsstruct.endangleoffset;
  centerpt = pathparamsstruct.centerpt;
  endangle = (randomangle + endangleoffset) % 360;
  startpt = (r * cos(randomangle), r * sin(randomangle), parachute::getc130height()) + centerpt;
  endpt = (r * cos(endangle), r * sin(endangle), parachute::getc130height()) + centerpt;
  pathdir = vectorNormalize(endpt - startpt);
  endpt += pathdir * r;
  startpt -= pathdir * r * 2;
  pathstruct = spawnStruct();
  pathstruct.startpt = startpt;
  pathstruct.endpt = endpt;
  pathstruct.angle = vectortoangles(pathdir);
  return pathstruct;
}

function snappointtomapbounds2d(point) {
  bounds = level.br_level.br_mapbounds;

  if(point[0] < bounds[1][0]) {
    point = (bounds[1][0], point[1], point[2]);
  } else if(point[0] > bounds[0][0]) {
    point = (bounds[0][0], point[1], point[2]);
  }

  if(point[1] < bounds[1][1]) {
    point = (point[0], bounds[1][1], point[2]);
  } else if(point[1] > bounds[0][1]) {
    point = (point[0], bounds[0][1], point[2]);
  }

  return point;
}

function ray_trace_trigger_radius_2d(start, end, triggerradiusents) {
  points = [];

  foreach(triggerradiusent in triggerradiusents) {
    assert(triggerradiusent.classname == "<dev string:x24>");
    point = math::function_d7775bc5c201ec83(start, end, triggerradiusent.origin, triggerradiusent.radius);
    points[points.size] = point;
  }

  closestpt = undefined;
  var_27a4a2c57f9c2b1 = 0;

  foreach(point in points) {
    distsq = distance2dsquared(start, point);

    if(!isDefined(closestpt) || distsq < var_27a4a2c57f9c2b1) {
      closestpt = point;
      var_27a4a2c57f9c2b1 = distsq;
    }
  }

  return closestpt;
}

function snappointtooutofboundstriggertrace(startpoint, var_2f76852c884431d9) {
  if(!isDefined(level.outofboundstriggers) || level.outofboundstriggers.size == 0) {
    return snappointtomapbounds2d(var_2f76852c884431d9);
  }

  if(!isDefined(level.outofboundstriggersplanetrace)) {
    level.outofboundstriggersplanetrace = level.outofboundstriggers;
  }

  contents = physics_createcontents(["physicscontents_trigger"]);
  trace = trace::ray_trace_ents(startpoint, var_2f76852c884431d9, level.outofboundstriggersplanetrace, contents, undefined, undefined, 1);

  if(trace["fraction"] < 1) {
    var_2f76852c884431d9 = trace["position"];
  }

  if(isDefined(level.outofboundstriggersspawned) && level.outofboundstriggersspawned.size > 0 && getdvarint(@ "hash_b6f6771f7d380c01", 0) == 0) {
    var_57ee359f4798a043 = ray_trace_trigger_radius_2d(startpoint, var_2f76852c884431d9, level.outofboundstriggersspawned);

    if(isDefined(var_57ee359f4798a043)) {
      distsqtrace = distance2dsquared(startpoint, var_2f76852c884431d9);
      var_a21a4ede4c9e409f = distance2dsquared(startpoint, var_57ee359f4798a043);

      if(var_a21a4ede4c9e409f < distsqtrace) {
        var_2f76852c884431d9 = (var_57ee359f4798a043[0], var_57ee359f4798a043[1], var_2f76852c884431d9[2]);
      }
    }
  }

  return var_2f76852c884431d9;
}

function getplanepathsaferadiusfromcenter(radiusoverride) {
  var_1fcfc8a1b18f7a7b = level.br_level.var_a8250ecaf9608f68 ?? 0.7;
  var_eb01e133a7abe899 = (level.br_level.br_mapsize[0] / 2 + level.br_level.br_mapsize[1] / 2) / 2;
  var_7369adca4b6a4983 = getdvarfloat(@ "hash_3c1aaa97c32d3ae2", -1);

  if(var_7369adca4b6a4983 > 0) {
    var_1fcfc8a1b18f7a7b = var_7369adca4b6a4983;
  }

  if(isDefined(radiusoverride)) {
    var_eb01e133a7abe899 = radiusoverride;
  } else if(isDefined(level.var_8787421bc2a28389)) {
    var_eb01e133a7abe899 = level.var_8787421bc2a28389;
  }

  saferadius = var_1fcfc8a1b18f7a7b * var_eb01e133a7abe899;
  return saferadius;
}

function function_40c70dc273b74619() {
  offset = (0, 0, 0);

  if(getdvarint(@ "hash_b394d0e649406cc1", 1) == 0) {
    return offset;
  }

  if(isDefined(level.br_level.var_b87f1926d764d03a)) {
    offset = level.br_level.var_b87f1926d764d03a;
  }

  if(getDvar(@ "hash_ab9afcc6db47793e", "") != "") {
    offset = getdvarvector(@ "hash_ab9afcc6db47793e", offset);
  }

  return offset;
}

function iswithinplanepathsaferadius(pt) {
  centerpt = level.br_level.br_mapcenter;
  centerpt += function_40c70dc273b74619();
  saferadius = getplanepathsaferadiusfromcenter();
  dist = distance2d(centerpt, pt);
  return dist < saferadius;
}

function spawnc130pathstructnew(var_a3c9ad165e5a13d7, radiusoverride, mapcenteroverride, var_a509af2362b11bb2) {
  centerpt = level.br_level.br_mapcenter;

  if(getdvarint(@ "hash_7bcd9309c87506", 1) == 1) {
    if(br_gametypes::isfeatureenabled(#"hash_157c5a44d6ce8df6")) {
      centerpt = level.br_level.br_circlecenters[1];
    }
  }

  if(isDefined(var_a3c9ad165e5a13d7)) {
    centerpt = var_a3c9ad165e5a13d7;
  } else {
    centerpt += function_40c70dc273b74619();
  }

  saferadius = getplanepathsaferadiusfromcenter(radiusoverride);
  randomyaw = randomfloat(360);

  if(br_public::isbrpracticemode()) {
    if(isDefined(level.infilplaneyaw)) {
      randomyaw = level.infilplaneyaw;
    } else {
      randomyaw = 75;
    }
  }

  offsetvec = anglesToForward((0, randomyaw, 0));
  offsetvec *= saferadius * randomfloatrange(-1, 1);
  offsetvec += (0, 0, getc130knownsafeheight());

  if(!br_gametypes::isfeaturedisabled(#"randomizecirclecenter")) {
    centerpt += offsetvec;
  }

  if(!br_public::isbrpracticemode() && !br_public::isdmzbotpracticematch()) {
    centerpt = getdvarvector(@ "hash_3956f0ca6c9c5f89", centerpt);
  }

  randomangles = (0, randomfloatrange(0, 360), 0);

  if(br_gametypes::isfeaturedisabled(#"randomizecirclecenter")) {
    if(isDefined(var_a509af2362b11bb2)) {
      offsetvec = anglesToForward((0, randomyaw, 0)) * var_a509af2362b11bb2;
      offsetvec += (0, 0, getc130knownsafeheight());
    }

    var_9ba8b2b3b7e42137 = level.br_level.br_mapcenter + offsetvec;

    if(isDefined(mapcenteroverride)) {
      var_9ba8b2b3b7e42137 = mapcenteroverride + offsetvec;
    }

    planedir = centerpt - var_9ba8b2b3b7e42137;

    if(utility::cointoss() && getdvarint(@ "hash_4a9026a0d0f3719a", 0) == 0) {
      planedir *= -1;
    }

    planeyaw = vectortoyaw(planedir);
    randomangles = (0, planeyaw, 0);
  }

  if(br_public::isbrpracticemode()) {
    randomangles = (0, 75, 0);
  } else {
    randomangles = (0, getdvarfloat(@ "hash_7343d5620b46bbc3", randomangles[1]), 0);
  }

  var_34c22c12b7584968 = 0;

  if(getdvarint(@ "hash_7bcd9309c87506", 1) == 1) {
    if(br_gametypes::isfeatureenabled(#"hash_157c5a44d6ce8df6")) {
      var_34c22c12b7584968 = 1;
    }
  }

  circleradius = level.br_level.br_circleradii[var_34c22c12b7584968];

  if(isDefined(radiusoverride)) {
    circleradius = radiusoverride;
  }

  pathradius = circleradius * 2;

  if(br_gametypes::isfeatureenabled(#"planeusecircleradius")) {
    pathradius = circleradius;
  }

  c130height = parachute::getc130height();
  pathstruct = spawnc130pathstructnewinternal(centerpt, randomangles, c130height, pathradius);

  println("<dev string:x33>" + pathstruct.startpt + "<dev string:x46>" + centerpt + "<dev string:x51>" + pathstruct.endpt);
  println("<dev string:x60>" + randomangles[1] + "<dev string:x73>" + pathstruct.pathdir + "<dev string:x7c>" + pathradius);

  return pathstruct;
}

function spawnc130pathstructnewinternal(centerpt, angles, planeheight, pathradius) {
  pathdir = anglesToForward(angles);

  if(!isDefined(pathradius)) {
    pathradius = level.br_level.br_circleradii[0] * 2;

    if(br_public::isbrpracticemode()) {
      pathradius = level.br_level.br_circleradii[2] * 2;
    }
  }

  if(isDefined(level.var_38a0aa7c7b051fe6)) {
    centerpt = function_f032b4f66402c297(centerpt, pathradius + getc130speed() * getdvarfloat(@ "hash_a7872d3e53452e4e", 10));
    pathdir = function_ab4a8ed318d03b04(centerpt, pathdir, pathradius + getc130speed() * getdvarfloat(@ "hash_a7872d3e53452e4e", 10));
  }

  startpt = centerpt - pathdir * pathradius;
  endpt = centerpt + pathdir * pathradius;

  if(br_gametypes::isfeatureenabled(#"infiluseplaneheightoob")) {
    startpt += (0, 0, planeheight);
    endpt += (0, 0, planeheight);
  }

  if(!br_gametypes::isfeaturedisabled(#"planesnaptooob")) {
    startpt = snappointtooutofboundstriggertrace(centerpt, startpt);
    endpt = snappointtooutofboundstriggertrace(centerpt, endpt);
  }

  startptui = startpt;
  endptui = endpt;

  if(br_gametypes::isfeaturedisabled(#"planesnaptooob")) {
    if(!ispointinbounds(startpt)) {
      startptui = snappointtooutofboundstriggertrace(centerpt, startpt);
    }

    if(!ispointinbounds(endpt)) {
      endptui = snappointtooutofboundstriggertrace(centerpt, endpt);
    }
  }

  pathdir = vectorNormalize(endpt - startpt);
  var_73b2c778a5902c41 = function_1a0e2af4b3229059();
  startpt -= pathdir * getc130speed() * var_73b2c778a5902c41;
  endpt += pathdir * 100000;

  if(br_public::isbrpracticemode()) {
    startpt -= pathdir * getc130speed() * 20;
  }

  pathstruct = spawnStruct();
  pathstruct.startpt = (startpt[0], startpt[1], planeheight);
  pathstruct.endpt = (endpt[0], endpt[1], planeheight);
  pathstruct.startptui = startptui;
  pathstruct.endptui = endptui;
  pathstruct.angle = angles;
  pathstruct.pathdir = pathdir;
  pathstruct.centerpt = centerpt;
  return pathstruct;
}

function function_1a0e2af4b3229059() {
  var_73b2c778a5902c41 = getdvarfloat(@ "hash_a7872d3e53452e4e", 10);

  if(game_utility::getgametype() == "mini") {
    var_73b2c778a5902c41 = getdvarfloat(@ "hash_599be2cfeff57084", 2);
  }

  if(isDefined(level.infilstruct) && isDefined(level.infilstruct.var_a72a5e92d12b538a)) {
    var_73b2c778a5902c41 += level.infilstruct.var_a72a5e92d12b538a;
  }

  return var_73b2c778a5902c41;
}

function getc130speed() {
  speed = getdvarint(@ "hash_4f7a3e87feacf190", -1);

  if(speed > 0) {
    return speed;
  }

  if(isDefined(level.br_level) && isDefined(level.br_level.c130_speedoverride)) {
    return level.br_level.c130_speedoverride;
  }

  setdvarifuninitialized(@ "hash_c25457fbe123d92f", "<dev string:x87>");

  if(getdvarint(@ "hash_c25457fbe123d92f") > 0) {
    return 12000;
  }

  return 3044;
}

function getc130knownsafeheight() {
  return 8000;
}

function setc130heightoverrides(heightoverride, sealeveloverride) {
  if(isDefined(heightoverride)) {
    level.br_level.c130_heightoverride = heightoverride;
  }

  if(isDefined(sealeveloverride)) {
    level.br_level.c130_sealeveloverride = sealeveloverride;
  }

  setomnvar("ui_br_altimeter_c130_height", parachute::getc130height());
  setomnvar("ui_br_altimeter_sea_height", parachute::getc130sealevel());
}

function updatec130pathomnvars(c130path) {
  if(!isDefined(c130path)) {
    return;
  }

  if(!(isDefined(c130path.startpt) && isDefined(c130path.endpt) && isDefined(c130path.angle))) {
    return;
  }

  setomnvar("ui_br_c130_path_start_x", int(c130path.startptui[0]));
  setomnvar("ui_br_c130_path_start_y", int(c130path.startptui[1]));
  setomnvar("ui_br_c130_path_end_x", int(c130path.endptui[0]));
  setomnvar("ui_br_c130_path_end_y", int(c130path.endptui[1]));
}

function createtestc130path(var_a3c9ad165e5a13d7, radiusoverride, mapcenteroverride, var_a509af2362b11bb2) {
  self notify(#"hash_c7866a074ee8aff2");

  if(isDefined(level.br_level.br_mapcenter) && isDefined(level.br_level.br_mapsize)) {
    pathstruct = spawnc130pathstructnew(var_a3c9ad165e5a13d7, radiusoverride, mapcenteroverride, var_a509af2362b11bb2);
    level thread br_analytics::branalytics_planepath(pathstruct.centerpt, pathstruct.angle[1], pathstruct.startptui, pathstruct.endptui);
  } else {
    pathstruct = spawnc130pathstruct(var_a3c9ad165e5a13d7, radiusoverride);
  }

  updatec130pathomnvars(pathstruct);
  return pathstruct;
}

function function_846aa620c236442a(origin, radius) {
  if(!isDefined(level.var_38a0aa7c7b051fe6)) {
    level.var_38a0aa7c7b051fe6 = [];
  }

  Obstruction = {
    #radius_sq: squared(radius), #radius: radius, #origin: (origin[0], origin[1], parachute::getc130height())
  };

  if(getDvar(@ "hash_8b5049db7521ffbb")) {
    debug::cylinder(Obstruction.origin, Obstruction.origin + (0, 0, 1), Obstruction.radius, "<dev string:x88>");
  }

  level.var_38a0aa7c7b051fe6[level.var_38a0aa7c7b051fe6.size] = Obstruction;
}

function function_30a5a355a83ccfa7(value, key) {
  if(!isDefined(level.var_38a0aa7c7b051fe6)) {
    level.var_38a0aa7c7b051fe6 = [];
  }

  var_4f37297c69d386ed = utility::getStructArray(value, key);

  foreach(struct in var_4f37297c69d386ed) {
    Obstruction = {
      #radius_sq: squared(struct.radius), #radius: struct.radius, #origin: (struct.origin[0], struct.origin[1], parachute::getc130height())
    };

    if(getDvar(@ "hash_8b5049db7521ffbb")) {
      debug::cylinder(Obstruction.origin, Obstruction.origin + (0, 0, 1), Obstruction.radius, "<dev string:x88>");
    }

    level.var_38a0aa7c7b051fe6[level.var_38a0aa7c7b051fe6.size] = Obstruction;
  }
}

function function_f032b4f66402c297(centerpt, pathradius) {
  centerpt = (centerpt[0], centerpt[1], parachute::getc130height());

  foreach(Obstruction in level.var_38a0aa7c7b051fe6) {
    if(distancesquared(centerpt, Obstruction.origin) < Obstruction.radius_sq) {
      if(getDvar(@ "hash_8b5049db7521ffbb")) {
        var_ecdae1e3cc8e20b8 = centerpt;
        debug::sphere(centerpt, 100, "<dev string:x88>");
      }

      var_ad2fcbf325b39601 = randomint(360);
      pathstruct = function_d17e8047ce0b14e7(var_ad2fcbf325b39601, Obstruction, pathradius);

      if(getDvar(@ "hash_8b5049db7521ffbb")) {
        debug::line(var_ecdae1e3cc8e20b8, pathstruct.centerpt, "<dev string:x8c>");
      }

      while(function_101982607af051d(pathstruct.startpt, pathstruct.endpt)) {
        var_ad2fcbf325b39601 += 10;
        pathstruct = function_d17e8047ce0b14e7(var_ad2fcbf325b39601, Obstruction, pathradius);
        centerpt = pathstruct.centerpt;
      }
    }
  }

  return centerpt;
}

function function_d17e8047ce0b14e7(var_ad2fcbf325b39601, Obstruction, pathradius) {
  centerpt = Obstruction.origin + anglesToForward((0, var_ad2fcbf325b39601, 0)) * (Obstruction.radius + 100);
  pathdir = anglestoright((0, var_ad2fcbf325b39601, 0));
  pathstruct = {
    #endpt: centerpt + pathdir * pathradius, #centerpt: centerpt, #startpt: centerpt - pathdir * pathradius
  };
  return pathstruct;
}

function function_ab4a8ed318d03b04(centerpt, pathdir, pathradius) {
  startpt = centerpt - pathdir * pathradius;
  endpt = centerpt + pathdir * pathradius;
  Obstruction = function_101982607af051d(startpt, endpt);

  if(Obstruction) {
    return function_bb9f40ca8b2f9f75(Obstruction, centerpt, startpt, endpt, pathdir, pathradius);
  }

  return pathdir;
}

function function_101982607af051d(startpt, endpt) {
  var_317e96ad67839360 = undefined;

  var_afe25efafe80120d = (startpt[0], startpt[1], parachute::getc130height());
  var_923693441f5ec72e = (endpt[0], endpt[1], parachute::getc130height());
  var_15b40fb5adaf1ea = (var_afe25efafe80120d + var_923693441f5ec72e) / 2;
  pathradius = distance2d(var_afe25efafe80120d, var_15b40fb5adaf1ea);

  foreach(Obstruction in level.var_38a0aa7c7b051fe6) {
    if(math::function_f0bb04c1592d3497(var_afe25efafe80120d, var_923693441f5ec72e, Obstruction.origin) < Obstruction.radius_sq) {
      if(distance2d(var_15b40fb5adaf1ea, Obstruction.origin) - Obstruction.radius > pathradius) {
        continue;
      }

      if(getDvar(@ "hash_8b5049db7521ffbb")) {
        debug::sphere((startpt[0], startpt[1], parachute::getc130height()), 100, (0, 0.3, 0));
        debug::sphere((endpt[0], endpt[1], parachute::getc130height()), 100, (0.3, 0, 0));
        debug::line((startpt[0], startpt[1], parachute::getc130height()), (endpt[0], endpt[1], parachute::getc130height()), (0.3, 0, 0));
        debug::print3d(((startpt[0] + endpt[0]) / 2, (startpt[1] + endpt[1]) / 2, parachute::getc130height()), int(vectortoangles(endpt - startpt)[1]), (0.3, 0, 0), undefined, undefined, undefined, undefined, 50, -2000);
      }

      var_317e96ad67839360 = Obstruction;
      continue;

      return Obstruction;
    }
  }

  if(isDefined(var_317e96ad67839360)) {
    return var_317e96ad67839360;
  }

  if(getDvar(@ "hash_8b5049db7521ffbb")) {
    debug::sphere(((startpt[0], startpt[1], parachute::getc130height()) + (endpt[0], endpt[1], parachute::getc130height())) / 2, 100, "<dev string:x93>");
    debug::sphere((startpt[0], startpt[1], parachute::getc130height()), 100, (0, 0.5, 0));
    debug::sphere((endpt[0], endpt[1], parachute::getc130height()), 100, (0.5, 0, 0));
    debug::line((startpt[0], startpt[1], parachute::getc130height()), (endpt[0], endpt[1], parachute::getc130height()), (0.5, 0.5, 0.5));
  }
}

function function_bb9f40ca8b2f9f75(Obstruction, centerpt, startpt, endpt, pathdir, pathradius) {
  var_27802af6ba865f36 = [];
  var_fad4cf8dab2d7e9b = (centerpt[0], centerpt[1], parachute::getc130height());

  foreach(Obstruction in level.var_38a0aa7c7b051fe6) {
    var_45b6a1dadf2ebe3a = vectortoangles(Obstruction.origin - var_fad4cf8dab2d7e9b)[1];
    dist = distance2d(Obstruction.origin, var_fad4cf8dab2d7e9b);

    if(distance2d(var_fad4cf8dab2d7e9b, Obstruction.origin) - Obstruction.radius > pathradius) {
      continue;
    }

    yaw_delta = asin(Obstruction.radius / dist);
    var_8ea38bb47c022763 = {
      #yaw_max: (var_45b6a1dadf2ebe3a + yaw_delta + 360) % 360, #yaw_min: (var_45b6a1dadf2ebe3a - yaw_delta + 360) % 360
    };
    var_27802af6ba865f36[var_27802af6ba865f36.size] = var_8ea38bb47c022763;
    var_8ea38bb47c022763 = {
      #yaw_max: (var_45b6a1dadf2ebe3a + yaw_delta + 180 + 360) % 360, #yaw_min: (var_45b6a1dadf2ebe3a - yaw_delta + 180 + 360) % 360
    };
    var_27802af6ba865f36[var_27802af6ba865f36.size] = var_8ea38bb47c022763;
  }

  updated = 1;

  while(updated && var_27802af6ba865f36.size >= 2) {
    updated = 0;

    for(i = 0; i < var_27802af6ba865f36.size - 1; i++) {
      for(j = 1; j < var_27802af6ba865f36.size; j++) {
        var_fad4cf8dab2d7e9b = (centerpt[0], centerpt[1], parachute::getc130height());
        var_50211745afbe0e97 = var_fad4cf8dab2d7e9b + anglesToForward((0, var_27802af6ba865f36[i].yaw_min, 0)) * pathradius + (0, 0, -1000);
        var_6ce8c3684e374a01 = var_fad4cf8dab2d7e9b + anglesToForward((0, var_27802af6ba865f36[i].yaw_max, 0)) * pathradius + (0, 0, -1000);
        var_565184cb1963c56 = var_fad4cf8dab2d7e9b + anglesToForward((0, var_27802af6ba865f36[j].yaw_min, 0)) * pathradius + (0, 0, -1000);
        var_2501fa6e7e70d98c = var_fad4cf8dab2d7e9b + anglesToForward((0, var_27802af6ba865f36[j].yaw_max, 0)) * pathradius + (0, 0, -1000);
        var_924416d00a3cd260 = vectorNormalize((var_50211745afbe0e97 + var_6ce8c3684e374a01) / 2 - var_fad4cf8dab2d7e9b);
        var_c2d55c460353ac76 = vectordot(vectorNormalize(var_50211745afbe0e97 - var_fad4cf8dab2d7e9b), var_924416d00a3cd260);
        var_f9a75c67fa060f7c = vectordot(vectorNormalize(var_6ce8c3684e374a01 - var_fad4cf8dab2d7e9b), var_924416d00a3cd260);
        var_9223d34c5d654c97 = vectordot(vectorNormalize(var_565184cb1963c56 - var_fad4cf8dab2d7e9b), var_924416d00a3cd260);
        var_97b5616ed2048f31 = vectordot(vectorNormalize(var_2501fa6e7e70d98c - var_fad4cf8dab2d7e9b), var_924416d00a3cd260);

        if(var_c2d55c460353ac76 < var_9223d34c5d654c97 && var_f9a75c67fa060f7c < var_97b5616ed2048f31) {
          var_27802af6ba865f36 = arrayremove(var_27802af6ba865f36, var_27802af6ba865f36[j]);
          updated = 1;
          break;
        }

        var_92497b78465a1339 = vectorNormalize((var_565184cb1963c56 + var_2501fa6e7e70d98c) / 2 - var_fad4cf8dab2d7e9b);
        var_c2d55c460353ac76 = vectordot(vectorNormalize(var_50211745afbe0e97 - var_fad4cf8dab2d7e9b), var_92497b78465a1339);
        var_f9a75c67fa060f7c = vectordot(vectorNormalize(var_6ce8c3684e374a01 - var_fad4cf8dab2d7e9b), var_92497b78465a1339);
        var_9223d34c5d654c97 = vectordot(vectorNormalize(var_565184cb1963c56 - var_fad4cf8dab2d7e9b), var_92497b78465a1339);
        var_97b5616ed2048f31 = vectordot(vectorNormalize(var_2501fa6e7e70d98c - var_fad4cf8dab2d7e9b), var_92497b78465a1339);

        if(var_c2d55c460353ac76 > var_9223d34c5d654c97 && var_f9a75c67fa060f7c > var_97b5616ed2048f31) {
          var_27802af6ba865f36 = arrayremove(var_27802af6ba865f36, var_27802af6ba865f36[i]);
          updated = 1;
          break;
        }

        if(var_c2d55c460353ac76 > var_9223d34c5d654c97 && var_f9a75c67fa060f7c < var_97b5616ed2048f31) {
          var_3106fb9d2e34caa7 = {
            #yaw_max: var_27802af6ba865f36[i].yaw_max, #yaw_min: var_27802af6ba865f36[j].yaw_min
          };
          var_27802af6ba865f36 = arrayremove(var_27802af6ba865f36, var_27802af6ba865f36[j]);
          var_27802af6ba865f36[i] = var_3106fb9d2e34caa7;
          updated = 1;
          break;
        }

        if(var_c2d55c460353ac76 < var_9223d34c5d654c97 && var_f9a75c67fa060f7c > var_97b5616ed2048f31) {
          var_3106fb9d2e34caa7 = {
            #yaw_max: var_27802af6ba865f36[j].yaw_max, #yaw_min: var_27802af6ba865f36[i].yaw_min
          };
          var_27802af6ba865f36[i] = var_3106fb9d2e34caa7;
          var_27802af6ba865f36 = arrayremove(var_27802af6ba865f36, var_27802af6ba865f36[j]);
          updated = 1;
          break;
        }
      }

      if(updated) {
        break;
      }
    }
  }

  if(getDvar(@ "hash_8b5049db7521ffbb")) {
    foreach(s in var_27802af6ba865f36) {
      var_fad4cf8dab2d7e9b = (centerpt[0], centerpt[1], parachute::getc130height());
      debug::line(var_fad4cf8dab2d7e9b, var_fad4cf8dab2d7e9b + anglesToForward((0, s.yaw_min, 0)) * pathradius, "<dev string:x99>");
      debug::line(var_fad4cf8dab2d7e9b, var_fad4cf8dab2d7e9b + anglesToForward((0, s.yaw_max, 0)) * pathradius, "<dev string:x99>");
      debug::line(var_fad4cf8dab2d7e9b + anglesToForward((0, s.yaw_min, 0)) * pathradius, var_fad4cf8dab2d7e9b + anglesToForward((0, s.yaw_max, 0)) * pathradius, "<dev string:x88>");
      debug::print3d(var_fad4cf8dab2d7e9b + anglesToForward((0, s.yaw_min, 0)) * pathradius, int(s.yaw_min), "<dev string:x88>", undefined, undefined, undefined, undefined, 50);
      debug::print3d(var_fad4cf8dab2d7e9b + anglesToForward((0, s.yaw_max, 0)) * pathradius, int(s.yaw_max), "<dev string:x88>", undefined, undefined, undefined, undefined, 50);
    }
  }

  var_1b04e2c6ae4d58d = 360;

  foreach(var_4834e88ec6c91b65 in var_27802af6ba865f36) {
    diff = var_4834e88ec6c91b65.yaw_max - var_4834e88ec6c91b65.yaw_min;

    if(diff < 0) {
      diff += 360;
    }

    var_1b04e2c6ae4d58d -= diff;
  }

  var_27802af6ba865f36 = arraysort(var_27802af6ba865f36, undefined, &function_77ce7cb91781434b);
  var_339ae55119864ecf = randomfloat(var_1b04e2c6ae4d58d);
  yaw = 0;

  for(i = 0; i < var_27802af6ba865f36.size; i++) {
    if(isDefined(var_27802af6ba865f36[i + 1])) {
      diff = var_27802af6ba865f36[i + 1].yaw_min - var_27802af6ba865f36[i].yaw_max;

      if(diff < 0) {
        diff += 360;
      }

      if(var_339ae55119864ecf < diff) {
        yaw = var_27802af6ba865f36[i].yaw_max + var_339ae55119864ecf;
        break;
      } else {
        var_339ae55119864ecf -= diff;
      }

      continue;
    }

    yaw = var_27802af6ba865f36[i].yaw_max + var_339ae55119864ecf;
  }

  pathdir = anglesToForward((0, yaw, 0));

  if(getDvar(@ "hash_8b5049db7521ffbb")) {
    var_fad4cf8dab2d7e9b = (centerpt[0], centerpt[1], parachute::getc130height());
    debug::line(var_fad4cf8dab2d7e9b + anglesToForward((0, yaw, 0)) * pathradius, var_fad4cf8dab2d7e9b + -1 * anglesToForward((0, yaw, 0)) * pathradius, "<dev string:x9e>");
    debug::sphere(var_fad4cf8dab2d7e9b, 100, "<dev string:x93>");
    debug::sphere(var_fad4cf8dab2d7e9b + anglesToForward((0, yaw, 0)) * pathradius, 100, "<dev string:x88>");
    debug::sphere(var_fad4cf8dab2d7e9b + -1 * anglesToForward((0, yaw, 0)) * pathradius, 100, "<dev string:x9e>");
    debug::print3d(var_fad4cf8dab2d7e9b, yaw, "<dev string:x9e>", undefined, undefined, undefined, undefined, 50, 500);
  }

  return pathdir;
}

function function_77ce7cb91781434b(var_55fb988e1d953037, var_55fb998e1d95326a) {
  return var_55fb988e1d953037.yaw_max < var_55fb998e1d95326a.yaw_max;
}

function spawnc130(planemodel, var_f5576feec9bc607c, var_126599f183b9e231, objectiveicon, pathstruct, var_e66697f5eb22b0cf, soundalias) {
  dist = distance(pathstruct.startpt, pathstruct.endpt);
  time = dist / getc130speed();
  var_51a368f8cb1a9054 = 1;
  level.br_ac130 = gunship_spawn(planemodel, var_f5576feec9bc607c, var_126599f183b9e231, objectiveicon, pathstruct.startpt, pathstruct.endpt, time, var_51a368f8cb1a9054, var_e66697f5eb22b0cf, soundalias);
  level.br_ac130.pathstruct = pathstruct;
  return time;
}

function spawnplayertoc130() {
  if(level.infil_vignette_anim_type == "script_model") {
    self unlink();
  }

  br_infils_util::endprematchskydiving();
  thread playerputinc130(level.br_ac130);

  if(self isnoclip()) {
    self noclip();
  }

  if(self isufo()) {
    self ufo();
  }

  self.brneverlanded = 1;
  self.var_fec1009788ed39b6 = 1;
  issolo = game_utility::function_f24780eadd3fb772() == 1 || isDefined(self.team) && teams::getteamdata(self.team, "players").size == 1;

  if(self.isbrsquadleader && !level.brgametype.var_6c04507ebf9c1226 && !issolo) {
    level br_public::brleaderdialogplayer("deploy_squad_leader", self, 1, 0, undefined, undefined, level.brgametype.dialogprefix);
  }
}

function playerputinc130(c130) {
  self.angles = c130.angles;
  self allowcrouch(0);
  self allowprone(0);
  self allowfire(0);
  self allowmelee(0);
  thread listenjump(c130, 0);
  thread listenkick(c130, 0);
  self.br_infil_type = "c130";

  if(!getdvarint(@ "hash_187e8c5233803ac8", 0)) {
    thread orbitcam(c130);
  }

  self setclientomnvar("ui_hide_nameplate_strings", 1);

  if(getdvarint(@ "hash_976e5e0349a9a3ad", 0) != 0) {
    sw_challenges = scripted_widgets::function_652736891a41e948("scripted_widget_challenges");
    scripted_widgets::create("sw_challenges", sw_challenges);
  }

  thread br::function_61e2f390df19d678();
}

function orbitcam(gunship) {
  self endon(#"death");

  if(level.infil_vignette_anim_type == "script_model") {
    self.angles = gunship.angles;
    self playerlinkTo(gunship, "");
    player_utility::function_dbe5a52a6654a982();
    player_utility::function_9d378d725bb4831e("br_c130::orbitCam()");
  }

  var_d35003a1dac10f81 = "";
  basetime = 0;

  if(isDefined(level.var_cd027313d113e09b)) {
    var_d35003a1dac10f81 = level.var_cd027313d113e09b;
    basetime = 1;
  }

  if(!isai(self)) {
    self visionsetnakedforplayer(var_d35003a1dac10f81, basetime);
  }

  self setplayerangles(gunship.angles);
  cameraassetname = undefined;

  if(br_infils_legacy::function_bb14cfd60cc8058()) {
    slotnumber = 1;

    if(isDefined(self.infilanimindex)) {
      slotnumber = self.infilanimindex;
    }

    if(slotnumber >= 5) {
      slotnumber = 1;
    }

    cameraassetname = "cam_orbit_br_ac130_player" + slotnumber;
  } else {
    cameraassetname = br_infils_util::function_33bc0165dc649d12();
  }

  self cameraset(cameraassetname);
}

function private gunship_sound(soundalias) {
  self endon(#"death");
  self waittill(#"start_moving");
  self playLoopSound(soundalias);
}

function gunship_spawn(planemodel, var_f5576feec9bc607c, var_126599f183b9e231, objectiveicon, startpt, endpt, time, var_51a368f8cb1a9054, var_e66697f5eb22b0cf, soundalias) {
  if(!isDefined(planemodel)) {
    planemodel = "veh8_mil_air_acharlie130_magma_animated";
    var_f5576feec9bc607c = "veh8_mil_air_acharlie130_magma_rigid";
  }

  if(!isDefined(var_51a368f8cb1a9054)) {
    var_51a368f8cb1a9054 = 1;
  }

  if(!isDefined(objectiveicon)) {
    objectiveicon = "hud_icon_minimap_killstreak_gunship";
  }

  gunship = spawn("script_model", startpt);
  gunship setModel(planemodel);
  gunship forcenetfieldhighlod(1);
  gunship setCanDamage(0);
  gunship.maxhealth = 100000;
  gunship.health = gunship.maxhealth;
  gunship.cleanme = 1;
  gunship.startpt = startpt;

  if(isstring(soundalias)) {
    gunship thread gunship_sound(soundalias);
  }

  gunship.dir = vectorNormalize(endpt - startpt);
  gunship.angles = vectortoangles(gunship.dir);

  if(isDefined(var_f5576feec9bc607c)) {
    if(!isDefined(var_126599f183b9e231)) {
      var_126599f183b9e231 = "";
    }

    gunship.innards = spawn("script_model", startpt);
    gunship.innards setModel(var_f5576feec9bc607c);
    gunship.innards forcenetfieldhighlod(1);
    gunship.innards.cleanme = 1;
    gunship.innards linkTo(gunship, var_126599f183b9e231, (0, 0, 0), (0, 0, 0));
  }

  gunship.playeroffsets = [(32, 30, -500), (-32, 30, -500), (0, 30, -500), (16, 30, -500), (-16, 30, -500)];
  gunship.currentplayeroffset = 0;

  if(var_51a368f8cb1a9054) {
    gunship thread kickwhenoutofbounds("c130");
  }

  if(isDefined(var_e66697f5eb22b0cf)) {
    gunship thread[[var_e66697f5eb22b0cf]](endpt, time);
  } else {
    gunship thread gunship_handlemovement(endpt, time);
  }

  gunship thread function_25057578e4168ad0(objectiveicon);
  gunship thread function_bb2baa15b6e96769();
  return gunship;
}

function private function_25057578e4168ad0(objectiveicon) {
  level endon(#"game_ended");
  self endon(#"death");
  self waittill(#"start_moving");
  function_41b436568563cdb1(objectiveicon);
}

function private function_d76260fc75848c() {
  gunship = self;

  if(isDefined(gunship.objectiveid)) {
    objidpoolmanager::returnobjectiveid(gunship.objectiveid);
  }
}

function private function_41b436568563cdb1(objectiveicon) {
  gunship = self;
  gunship function_d76260fc75848c();
  gunship.objectiveid = gunship objidpoolmanager::createobjective(objectiveicon, undefined, undefined, 1, 1, "icon_regular");
  objective_setlabel(gunship.objectiveid, &"mp_br_ingame/plane_callout");
}

function gunship_handlemovement(movedestination, movetime) {
  level endon(#"game_ended");
  self endon(#"death");
  self hide();

  if(isDefined(self.innards)) {
    self.innards hide();
  }

  self waittill(#"start_moving");
  self show();

  if(isDefined(self.innards)) {
    self.innards show();
  }

  self moveTo(movedestination, movetime);

  if(getdvarint(@ "hash_c25457fbe123d92f")) {
    movetime -= 10;
  }

  thread killaftertime(movetime, "c130");
  thread gunship_spawnvfx();
}

function gunship_spawnvfx() {
  level endon(#"game_ended");

  if(!br_infils_legacy::function_bb14cfd60cc8058()) {
    return;
  }

  if(isbrgamemode()) {
    wait 0.1;
    self setscriptablepartstate("br_fx", "clouds");
    return;
  }

  cloudfx = level._effect["vfx_snatch_ac130_clouds"];

  if(!isDefined(cloudfx)) {
    return;
  }

  wait 0.1;
  playFXOnTag(cloudfx, self, "tag_body");
}

function private function_bb2baa15b6e96769() {
  level endon(#"game_ended");
  self endon(#"death");
  self waittill(#"start_moving");
  self.var_2c86924721507731 = 1;
}

function inmapbounds(pt) {
  bounds = level.br_level.br_mapbounds;

  if(isDefined(level.br_level.br_mapboundsfull)) {
    bounds = level.br_level.br_mapboundsfull;
  }

  if((br_public::isdmzbotpracticematch() || br_public::isbrpracticemode()) && isDefined(level.br_ac130)) {
    inmapbounds = pt[0] < bounds[1][0] && pt[0] > bounds[0][0] && pt[1] < bounds[1][1] && pt[1] > bounds[0][1];
  } else {
    inmapbounds = pt[0] < bounds[0][0] && pt[0] > bounds[1][0] && pt[1] < bounds[0][1] && pt[1] > bounds[1][1];
  }

  return inmapbounds;
}

function ispointinbounds(pt, checkplayerradius) {
  inmapbounds = inmapbounds(pt);

  if((br_public::isbrpracticemode() || br_public::isdmzbotpracticematch()) && isDefined(level.br_ac130)) {
    return inmapbounds;
  }

  if(!inmapbounds) {
    return 0;
  }

  if(iswithinplanepathsaferadius(pt)) {
    return 1;
  }

  outofbounds = outofbounds::ispointinoutofbounds(pt);

  if(outofbounds) {
    return 0;
  }

  if(checkplayerradius) {
    player_radius = 16;
    contents = physics_createcontents(["physicscontents_trigger"]);
    results = physics_spherecast(pt, pt, player_radius, contents, undefined, "physicsquery_all");

    foreach(result in results) {
      ent = result["entity"];

      if(isDefined(ent) && ent.targetname == "OutOfBounds") {
        return 0;
      }
    }
  }

  return 1;
}

function function_3817a624426a8b3() {
  if(!isDefined(level.var_3817a624426a8b3)) {
    level.var_3817a624426a8b3 = 1;
    level thread function_630d20d372ba56e2();
    return;
  }

  level notify(#"devtestpointinbounds");
  level.var_3817a624426a8b3 = undefined;
}

function function_630d20d372ba56e2() {
  level endon(#"devtestpointinbounds");
  host = gamelogic_mp::gethostplayer();

  if(!isDefined(host)) {
    return;
  }

  while(true) {
    angles = host getplayerangles();
    dir = anglesToForward(angles);
    eye = host getEye();
    testpoint = eye + dir * 50;
    inbounds = ispointinbounds(host.origin, 1);
    color = inbounds ? (0, 1, 0) : (1, 0, 0);
    sphere(testpoint, 5, color);
    waitframe();
  }
}

function planewaittillcandrop() {
  assert(isDefined(self.pathstruct));
  planedir = anglesToForward(self.angles);

  while(true) {
    tostart = vectorNormalize(self.pathstruct.startptui - self.origin);
    paststart = vectordot(planedir, tostart) < 0;

    if(paststart) {
      break;
    }

    waitframe();
  }
}

function function_500f3f43cc65814a(players, flighttype, frames) {
  if(frames <= 0) {
    function_18bde48c632c3922(players, flighttype);
    level.var_9273c8c213ba56ec = undefined;
    return;
  }

  assert(isDefined(level.var_9273c8c213ba56ec));

  for(i = frames - 1; i >= 0; i--) {
    if(i == 0) {
      function_18bde48c632c3922(players, flighttype);
    } else {
      function_69474c1110cec6f4(players, flighttype);

      for(animindex = 0; animindex < 4; animindex++) {
        if(level.var_9273c8c213ba56ec[animindex].size > i) {
          player = level.var_9273c8c213ba56ec[animindex][0];
          player.jumptype = "outOfBounds";
          player notify(#"halo_kick_c130");
        }
      }
    }

    waitframe();
  }

  level.var_9273c8c213ba56ec = undefined;
}

function function_18bde48c632c3922(players, flighttype) {
  foreach(player in players) {
    if(isDefined(player) && player.br_infil_type == flighttype && !isDefined(player.jumptype)) {
      player.jumptype = "outOfBounds";
      player notify(#"halo_kick_c130");
    }
  }
}

function function_69474c1110cec6f4(players, flighttype) {
  level.var_9273c8c213ba56ec = [[], [], [], []];

  foreach(player in players) {
    if(isDefined(player) && isDefined(player.infilanimindex)) {
      if(isDefined(player.jumptype)) {
        continue;
      }

      if(isDefined(player.br_infil_type) && player.br_infil_type != flighttype) {
        continue;
      }

      animindex = player.infilanimindex % 4 + 1;
      assert(animindex > 0 && animindex <= 4);
      level.var_9273c8c213ba56ec[animindex - 1][level.var_9273c8c213ba56ec[animindex - 1].size] = player;
    }
  }

  maxcount = 0;

  for(i = 0; i < 4; i++) {
    maxcount = maxint(maxcount, level.var_9273c8c213ba56ec[i].size);
  }

  return maxcount;
}

function kickwhenoutofbounds(flighttype) {
  level endon(#"game_ended");
  self endon(#"death");

  if(!game_utility::function_d3f8957534dc62af()) {
    setomnvarforallclients("ui_hide_minimap", 1);
  }

  waitframe();
  planewaittillcandrop();
  c130knownsafeheight = getc130knownsafeheight();

  while(!ispointinbounds((self.origin[0], self.origin[1], c130knownsafeheight))) {
    waitframe();
  }

  var_c0d36e9165875af5 = getdvarint(@ "hash_3ade460504ff5346", 1);

  if(var_c0d36e9165875af5) {
    while(true) {
      circleactive = 1;
      circleradii = br_circle_util::function_1a92b7a87aa9aec6();

      foreach(circleradius in circleradii) {
        if(circleradius <= 0) {
          circleactive = 0;
        }
      }

      if(!circleactive || br_circle_util::ispointindangercircle(self.origin)) {
        break;
      }

      waitframe();
    }
  }

  level.br_latejoininfilready = 1;
  level.c130inbounds = 1;
  level notify(#"br_c130_in_bounds");
  println("<dev string:xa4>");

  if(!game_utility::function_d3f8957534dc62af()) {
    setomnvarforallclients("ui_hide_minimap", 0);
  }

  while(true) {
    planedir = anglesToForward(self.angles);
    tocenter = vectorNormalize(self.pathstruct.centerpt - self.origin);
    pasthalfway = vectordot(planedir, tocenter) < 0;

    if(pasthalfway) {
      break;
    }

    waitframe();
  }

  var_161ebf5f1f5d2368 = getdvarint(@ "hash_44a8d75a62db0d9d", 1);
  var_5e3759a510027715 = 0;
  var_8cdcdbf6c9ecee1d = getdvarint(@ "scr_br_project_kick", 3500);

  while(true) {
    if(var_161ebf5f1f5d2368) {
      var_5e3759a510027715 = function_69474c1110cec6f4(level.players, flighttype);
      var_b18e2f7448945a78 = var_5e3759a510027715 * level.framedurationseconds * getc130speed();
    } else {
      var_b18e2f7448945a78 = 0;
    }

    planedir = anglesToForward(self.angles);
    var_a9db05832be82251 = self.origin + planedir * (var_8cdcdbf6c9ecee1d + var_b18e2f7448945a78);
    var_a9db05832be82251 = (var_a9db05832be82251[0], var_a9db05832be82251[1], c130knownsafeheight);

    if(!ispointinbounds(var_a9db05832be82251)) {
      level.br_c130spawndone = 1;
      level function_500f3f43cc65814a(level.players, flighttype, var_5e3759a510027715);
      break;
    }

    if(var_c0d36e9165875af5) {
      circleactive = 1;
      circleradii = br_circle_util::function_1a92b7a87aa9aec6();

      foreach(circleradius in circleradii) {
        if(circleradius <= 0) {
          circleactive = 0;
        }
      }

      if(circleactive && !br_circle_util::ispointindangercircle(var_a9db05832be82251)) {
        level.br_c130spawndone = 1;
        level function_500f3f43cc65814a(level.players, flighttype, var_5e3759a510027715);
        break;
      }
    }

    waitframe();
  }

  level.c130inbounds = undefined;
  level notify(#"br_c130_left_bounds");
  level.infilstruct.playersinc130 = 0;
  setomnvar("ui_br_players_left_in_plane", level.infilstruct.playersinc130);
  println("<dev string:xcd>");
}

function killaftertime(time, flighttype) {
  level endon(#"game_ended");
  self endon(#"death");
  wait time;

  if(isDefined(self.players)) {
    function_18bde48c632c3922(self.players, flighttype);
  } else {
    function_18bde48c632c3922(level.players, flighttype);
  }

  function_d76260fc75848c();
  self stoploopsound();

  if(isDefined(self.animstruct.var_751e0e63f6c6f6ec)) {
    self[[self.animstruct.var_751e0e63f6c6f6ec]]();
  }

  wait 0.1;

  if(isDefined(self.animstruct)) {
    var_676eaa49920d233e = 1;

    while(var_676eaa49920d233e) {
      var_676eaa49920d233e = 0;

      foreach(player in level.players) {
        if(isDefined(player.br_infil_type)) {
          var_676eaa49920d233e = 1;
          break;
        }
      }

      if(var_676eaa49920d233e) {
        wait 0.5;
      }
    }

    if(isDefined(self.animstruct.cleanupfunc)) {
      self.animstruct thread[[self.animstruct.cleanupfunc]]();
    } else {
      level thread br_public::cleanac130struct(self.animstruct);
    }

    return;
  }

  if(isDefined(self.innards)) {
    self.innards delete();
  }

  self delete();
}

function calctrailpoint() {
  droppoint = self.origin - anglesToForward(self.angles) * 150;
  return droppoint;
}

function listenkick(c130, forcechute) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_b6accb860df79b5f");
  self endon(#"br_jump");
  self waittill(#"halo_kick_c130", viewanglesoverride);

  if(!isDefined(viewanglesoverride)) {
    viewanglesoverride = (0, c130.angles[1] + 180, 0);
  }

  self.brkickedfromplane = 1;
  thread leaveplane(c130, forcechute, viewanglesoverride, 0);
}

function function_1021438640ffb82a(teammates) {
  retteammates = [];

  foreach(player in teammates) {
    if(player == self) {
      continue;
    }

    if(!player br_public::function_e6445d548e426852()) {
      continue;
    }

    if(isbot(player)) {
      continue;
    }

    retteammates[retteammates.size] = player;
  }

  return retteammates;
}

function listenjump(c130, var_3a969995f41ba818) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"hash_b6accb860df79b5f");
  self endon(#"br_jump");
  var_75a668e52554375 = undefined;
  self.redeployenabled = 0;
  var_e45d660c455f3324 = getdvarint(@ "hash_5c93dcd7535822e6", 0);
  c130 planewaittillcandrop();

  while(true) {
    result = utility::waittill_any_return("halo_jump_c130", "halo_jump_solo_c130", "halo_jump_parachute_c130", "halo_jump_parachute_solo_c130");

    if(!isDefined(result)) {
      result = "halo_jump_c130";
    }

    var_e45d660c455f3324 = getdvarint(@ "hash_5c93dcd7535822e6", 0);

    teammates = teams::function_d032b36d01bbbab3(self.team, self.sessionsquadid);

    if(!var_e45d660c455f3324) {
      var_75a668e52554375 = c130 calctrailpoint();

      if(ispointinbounds(var_75a668e52554375)) {
        self.jumptype = "solo";
        self notify(#"halo_kick_c130");
        utility::thread_on_notify("infil_jump_done", &br_public::updatebrscoreboardstat, undefined, undefined, undefined, "jumpMasterState", 0);
        break;
      } else {
        self iprintlnbold(&"mp_br_ingame/not_playable");
      }

      continue;
    }

    squadleader = br_public::isplayerbrsquadleader() || self.sessionuimemberindex == 0;

    if(!squadleader && teammates.size > 1) {
      if(result == "halo_jump_solo_c130" || !br_public::function_e6445d548e426852()) {
        var_75a668e52554375 = c130 calctrailpoint();

        if(ispointinbounds(var_75a668e52554375)) {
          self.jumptype = "solo";
          self notify(#"halo_kick_c130");
          utility::thread_on_notify("infil_jump_done", &br_public::updatebrscoreboardstat, undefined, undefined, undefined, "jumpMasterState", 0);
          break;
        } else {
          self iprintlnbold(&"mp_br_ingame/not_playable");
        }
      }

      continue;
    }

    var_75a668e52554375 = c130 calctrailpoint();

    if(ispointinbounds(var_75a668e52554375)) {
      if(squadleader) {
        self.jumptype = "leader";
        usingsquads = isDefined(level.squaddata);

        if(usingsquads) {
          squad = level.squaddata[self.team][self.sessionsquadid];
          teammates = squad.players;
        }

        foreach(player in teammates) {
          if(player != self && isDefined(player.br_infil_type) && !isDefined(player.jumptype)) {
            player.jumptype = "follower";
            player notify(#"halo_kick_c130", self getplayerangles());
          }
        }

        if(result != "halo_jump_solo_c130" && getdvarint(@ "hash_d649575e14a3dc9f", 0)) {
          thread holdteammatestosquadleader(teammates);
        } else {
          foreach(player in teammates) {
            if(isDefined(player.br_infil_type)) {
              setteammateomnvarsforplayer(player, teammates, 0);
            }
          }
        }
      }

      break;
    } else {
      self iprintlnbold(&"mp_br_ingame/not_playable");
    }

    var_75a668e52554375 = c130 calctrailpoint();
    waitframe();
  }

  thread leaveplane(c130, var_3a969995f41ba818, self getplayerangles(), 0);
  println("<dev string:xfa>");
}

function leaveplane(c130, forcechute, viewanglesoverride, inheritvelocity) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_b6accb860df79b5f");
  setdvarifuninitialized(@ "hash_8bbef9dfe5efa122", 1);
  assert(isDefined(self.jumptype));
  self notify(#"br_jump");
  self allowcrouch(1);
  self allowprone(1);
  self allowfire(1);
  self allowmelee(1);
  self.plotarmor = undefined;
  self.c130 = undefined;
  br_public::updatebrscoreboardstat("isInInfilPlane", 0);

  if(isDefined(level.infilstruct) && level.infilstruct.playersinc130 > 0) {
    level.infilstruct.playersinc130--;
  }

  if(getdvarint(@ "hash_57377f405b99ecd2", 0) && isDefined(level.infilstruct.var_8d204c31b1b2bdde) && level.infilstruct.var_8d204c31b1b2bdde > 0) {
    level.infilstruct.var_8d204c31b1b2bdde--;
  }

  self notifyonplayercommandremove("halo_jump_c130", "+gostand");
  self notifyonplayercommandremove("halo_jump_solo_c130", "+gostand");

  if(!isbot(self)) {
    self notifyonplayercommandremove("halo_jump_parachute_c130", "+open_parachute");
    self notifyonplayercommandremove("halo_jump_parachute_solo_c130", "+open_parachute");
  }

  self notifyonplayercommandremove("abandon_fireteam_leader", "+frag");
  self notifyonplayercommandremove("br_pass_squad_leader", "+usereload");
  self notifyonplayercommandremove("br_pass_squad_leader", "+activate");
  self waittill(#"infil_jump_done");
  self cameradefault();
  self.br_infil_type = undefined;
  self function_11d1451480b85d27(1);

  if(getdvarint(@ "hash_976e5e0349a9a3ad", 0) != 0) {
    scripted_widgets::destroy("sw_challenges");
  }

  thread parachute(c130, forcechute, viewanglesoverride, inheritvelocity);

  if(game_utility::getgametype() == "truckwar") {
    br_gametype_truckwar::getspawnpoint(1);
    self setOrigin(self.redeployspawn.origin, 1);
    self setplayerangles(self.redeployspawn.angles);
  }
}

function holdteammatestosquadleader(teammates) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  thread watchforsquadleaddisconnect(teammates);
  squadleader = self;
  wait 0.2;
  spots = [(-250, 0, 0), (-150, -150, 0), (-150, 150, 0)];
  num = 0;

  foreach(player in teammates) {
    if(!isalive(player)) {
      continue;
    }

    if(player != squadleader) {
      if(isDefined(player.jumptype) && player.jumptype != "solo") {
        player thread pushplayertoplayeroffset(squadleader, spots[num]);
        num++;
        continue;
      }

      setteammateomnvarsforplayer(player, teammates, 0);
    }
  }

  deployheight = 2700;
  offground = 999999999;

  while(!self useButtonPressed() && offground > deployheight) {
    gpos = utility::groundpos(squadleader.origin);
    offground = squadleader.origin[2] - gpos[2];

    if(squadleader isparachuting()) {
      break;
    }

    waitframe();
  }

  foreach(teammate in teammates) {
    if(!isalive(teammate)) {
      continue;
    }

    if(teammate != self && teammate.beingpushed) {
      teammate notify(#"stop_push");
      teammate.beingpushed = undefined;
    }

    setteammateomnvarsforplayer(teammate, teammates, 0);
  }

  self notify(#"hold_teammates_complete");
}

function watchforsquadleaddisconnect(teammates) {
  level endon(#"game_ended");
  self endon(#"hold_teammates_complete");
  utility::waittill_any("death", "disconnect");

  foreach(teammate in teammates) {
    if(!isDefined(teammate)) {
      continue;
    }

    if(teammate != self && teammate.beingpushed) {
      teammate notify(#"stop_push");
      teammate.beingpushed = undefined;
    }

    setteammateomnvarsforplayer(teammate, teammates, 0);
  }
}

function setteammateomnvarsforplayer(player, teamplayers, defaultvalue) {
  attachedvalue = player br_public::isplayerbrsquadleader() ? 2 : defaultvalue;
  player br_public::updatebrscoreboardstat("jumpMasterState", attachedvalue);
}

function playerparachutedetachresetomnvars() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"stop_push");
  self waittill(#"skydive_deployparachute");
  teammates = teams::getteamdata(self.team, "players");
  setteammateomnvarsforplayer(self, teammates, 0);
}

function function_41d963a517bef64f(squadleader) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"stop_push");

  while(!self isonground() && isDefined(squadleader) && self != squadleader) {
    if(squadleader isparachuting() && !self isparachuting()) {
      self notify(#"skydive_deployparachute");
      self skydive_deployparachute();
    } else if(!squadleader isparachuting() && self isparachuting()) {
      self function_5777e2cf26388d15();
    }

    waitframe();
  }
}

function function_ff444c4e6280ff75() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self waittill(#"stop_push");
  self.beingpushed = undefined;
  teammates = teams::getteamdata(self.team, "players");
  setteammateomnvarsforplayer(self, teammates, 0);
  self function_ca5b467fc63e424a(0);
  br_public::function_63526e8677d58de8(0);
}

function pushplayertoplayeroffset(squadleader, offset) {
  level endon(#"game_ended");
  self.beingpushed = 1;
  linkedplayer = self;
  linkedplayer endon(#"death_or_disconnect");
  linkedplayer endon(#"stop_push");
  linkedplayer thread playerparachutedetachresetomnvars();
  offsetlength = length(offset);

  while(!linkedplayer isonground() && !linkedplayer useButtonPressed() && isDefined(squadleader) && !linkedplayer isparachuting()) {
    angle = squadleader getplayerangles();
    newoffset = rotatepointaroundvector((0, 0, 1), offset, angle[1]);
    forcevector = squadleader.origin + newoffset - linkedplayer.origin;
    dist = length(forcevector);

    if(dist > offsetlength) {
      var_6d8f3b482935d48 = linkedplayer getvelocity();
      linkedplayer setvelocity(forcevector + var_6d8f3b482935d48 * 0.9);
    }

    waitframe();
  }

  linkedplayer notify(#"stop_push");
  linkedplayer.beingpushed = undefined;
  teammates = teams::getteamdata(linkedplayer.team, "players");
  setteammateomnvarsforplayer(linkedplayer, teammates, 0);
}

function parachute(c130, var_3a969995f41ba818, var_f727b9f5d8e087b, inheritvelocity) {
  self endon(#"disconnect");
  self setclientomnvar("ui_br_infiled", 1);

  if(self function_5c766d1d0140b86("ui_hide_nameplate_strings")) {
    self setclientomnvar("ui_hide_nameplate_strings", 0);
  }

  self unlink();

  if(isDefined(self.br_orbitcam)) {
    self.br_orbitcam delete();
  }

  thread infilfreefallparachuteaudio(c130);
  var_6d75568296c9af6d = getmatchrulesdata("commonOption", "disableExecutionOnPlaneJumpTime");

  if(var_6d75568296c9af6d > 0) {
    val::set("plane_exit", "execution_victim", 0);
    utility::delaythread(var_6d75568296c9af6d, &val::reset_all, "plane_exit");
  }

  waitframe();
  player_utility::function_b54a1e23734ef07(1);

  if(isDefined(var_f727b9f5d8e087b)) {
    self setplayerangles(var_f727b9f5d8e087b);
  }

  if(isbrgamemode()) {
    self.br_isplayerbeforeinitialinfildeploy = undefined;
    br_analytics::branalytics_deploytriggered(self);
  }

  velocity = (0, 0, 0);

  if(inheritvelocity) {
    velocity = anglesToForward(c130.angles) * getc130speed();
  }

  self.ignorefalldamagetime = gettime() + 5000;
  self skydive_setdeploymentstatus(0);
  var_d63bff38e54eb6e9 = getdvarfloat(@ "hash_4ae50abb410517ab", 2);
  thread parachute::startfreefall(var_d63bff38e54eb6e9, var_3a969995f41ba818, undefined, velocity);
}

function infilfreefallparachuteaudio(c130) {
  self endon(#"disconnect");
  player = self;

  if(isDefined(c130)) {
    flyby_soundalias = "veh_br_c17_flyby";

    if(isDefined(c130.model)) {
      if(issubstr(c130.model, "130")) {
        flyby_soundalias = "br_ac130_flyby";
      } else if(issubstr(c130.model, "heli")) {
        flyby_soundalias = "veh_br_heli_flyby";
      }
    }

    c130 playsoundtoplayer(flyby_soundalias, player, c130);
  }

  wait 1;
  player clearclienttriggeraudiozone(1);
}

function setplayervarinrespawnc130(value) {
  if(isDefined(self.inrespawnc130) && self.inrespawnc130 == value) {
    return;
  }

  self.inrespawnc130 = value;
  level notify(#"update_circle_hide");
}

function waittoplayinfildialog() {
  level endon(#"game_ended");
  assert(isDefined(level.br_ac130));
  level.br_ac130 endon(#"death");
  level.br_ac130 planewaittillcandrop();

  while(true) {
    var_75a668e52554375 = level.br_ac130 calctrailpoint();

    if(ispointinbounds(var_75a668e52554375)) {
      foreach(player in level.players) {
        if(isPlayer(player)) {
          player playlocalsound("evt_br_infil_jump_buzzer");
        }
      }

      wait 1;
      flags::gameflagset("br_ready_to_jump");
      br_analytics::branalytics_deployallowed();
      return;
    }

    waitframe();
  }
}

function function_f30ca7005ed4e05b() {
  host = gamelogic_mp::gethostplayer();

  if(!isDefined(level.var_b00856f48aa7a56c)) {
    if(isDefined(host)) {
      host setclientomnvar("<dev string:x11b>", 0);
    }

    level.var_b00856f48aa7a56c = 1;
    level endon(#"hash_1be83a1d49c97e01");
  } else {
    if(isDefined(host)) {
      host setclientomnvar("<dev string:x11b>", 1);
    }

    level.var_b00856f48aa7a56c = undefined;
    level notify(#"hash_1be83a1d49c97e01");
    return;
  }

  while(true) {
    host = gamelogic_mp::gethostplayer();

    if(isDefined(host)) {
      pathradius = level.br_level.br_circleradii[0] * 2;
      c130height = parachute::getc130height();
      pathstruct = spawnc130pathstructnewinternal(host.origin, host.angles, c130height, pathradius);
      host updatec130pathomnvars(pathstruct);
      var_8cdcdbf6c9ecee1d = 600;
      dir = anglesToForward(host.angles);
      forwardorg = host.origin + dir * getdvarint(@ "scr_br_project_kick", 3500);
      inbounds = ispointinbounds(forwardorg);
      color = (0, 1, 0);

      if(!inbounds) {
        color = (1, 0, 0);
      }

      sphere(forwardorg, 10, color);
    }

    waitframe();
  }
}

function function_ef24f22c617da156(host) {
  if(level.var_ef24f22c617da156) {
    if(isDefined(level.var_885a98380b9fc123)) {
      level.var_885a98380b9fc123 delete();
    }

    level.var_ef24f22c617da156 = undefined;
    level notify(#"hash_a96f546f0a0776bf");
    return;
  }

  level endon(#"hash_a96f546f0a0776bf");
  level.var_ef24f22c617da156 = 1;
  centerpt = level.br_level.br_mapcenter + (0, 0, parachute::getc130height());
  centerpt += function_40c70dc273b74619();
  saferadius = getplanepathsaferadiusfromcenter();
  level.var_885a98380b9fc123 = spawnquestcircle("<dev string:x129>", centerpt[0], centerpt[1], saferadius, host);

  while(true) {
    utility::draw_circle(centerpt, saferadius, (0, 1, 0), 1, 0, 1);
    waitframe();
  }
}

function function_e5ae8db74e375db2(num) {
  level notify(#"hash_a65a02fb1c4a0363");
  level endon(#"hash_a65a02fb1c4a0363");
  host = gamelogic_mp::gethostplayer();

  if(!isDefined(host)) {
    return;
  }

  if(!level.var_ef24f22c617da156) {
    thread function_ef24f22c617da156(host);
  }

  if(!isDefined(num)) {
    num = 1000;
  } else {
    num = int(num);
  }

  host setclientomnvar("<dev string:x11b>", 1);
  smallestdist = undefined;
  chosenpath = undefined;

  for(i = 0; i < num; i++) {
    originoverride = undefined;
    radiusoverride = undefined;

    if(br_gametypes::isfeaturedisabled(#"randomizecirclecenter")) {
      originoverride = (level.br_level.br_circlecenters[1][0], level.br_level.br_circlecenters[1][1], 0);
      radiusoverride = level.br_level.br_circleradii[1];
    }

    pathstruct = spawnc130pathstructnew(originoverride, radiusoverride);
    distsq = distance2d(pathstruct.startptui, pathstruct.endptui);

    if(!isDefined(smallestdist) || distsq < smallestdist) {
      chosenpath = pathstruct;
      smallestdist = distsq;
    }

    if(i % 100 == 0) {
      host setclientomnvar("<dev string:x11b>", 0);
      host updatec130pathomnvars(chosenpath);
      waitframe();
    }
  }

  host setclientomnvar("<dev string:x11b>", 0);
  host updatec130pathomnvars(chosenpath);
  host iprintlnbold("<dev string:x134>");
  level.infilstruct.c130pathstruct = chosenpath;
}

# /