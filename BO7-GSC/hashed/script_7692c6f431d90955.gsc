/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7692c6f431d90955.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\objidpoolmanager;

#namespace namespace_d3fbfe58dd81a4f;

function private autoexec __init__system__() {
  system::register(#"hash_1ab959acb31b6f8e", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  utility::registersharedfunc(#"hash_28a0b953fe991701", #"plane", &function_672bddac5319e7c1);
}

function private function_672bddac5319e7c1(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  planescount = var_43afd42204b001ce.var_ec8f5831d8e9e300.planescount ?? var_ef8325c1086c2688.planescount;
  var_e99a789e113b7ba4 = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_e99a789e113b7ba4 ?? var_ef8325c1086c2688.var_e99a789e113b7ba4;

  if(!namespace_9f3964457e09acb7::function_db12c5dff94a61c5(var_43afd42204b001ce) && var_e99a789e113b7ba4 == 1 && var_ef8325c1086c2688.var_bfe41a56ee5786f4 == 1 && planescount == 1) {
    var_9879959f256d5c55 = namespace_9f3964457e09acb7::function_9bb59dc8e54b24b6(var_43afd42204b001ce.var_838640e7c9cf34be);

    if(isDefined(var_9879959f256d5c55)) {
      var_43afd42204b001ce.var_838640e7c9cf34be = {
        #radius: 1, #origin: var_9879959f256d5c55
      };
    }
  }

  var_3879149c92fb1302 = function_c8f0ee8ed686b47e(var_43afd42204b001ce);
  var_1a42c8fdb124ea5c = var_e99a789e113b7ba4;
  var_9d3b548cb3ab0ff = int(ceil(var_e99a789e113b7ba4 / var_3879149c92fb1302.size));

  foreach(plane in var_3879149c92fb1302) {
    plane.var_98f68feda456c65f = minint(var_9d3b548cb3ab0ff, var_1a42c8fdb124ea5c);
    plane thread function_69e60b34fd3f8300(var_43afd42204b001ce);
    var_1a42c8fdb124ea5c -= var_9d3b548cb3ab0ff;
  }

  var_3879149c92fb1302[var_3879149c92fb1302.size - 1] waittill(#"hash_f774a7b82f6e431c");
  var_3b1160404edc6b89 = [];

  foreach(plane in var_3879149c92fb1302) {
    if(plane) {
      var_3b1160404edc6b89 = arraycombine(var_3b1160404edc6b89, plane.var_3b1160404edc6b89);
    }
  }

  return var_3b1160404edc6b89;
}

function private function_c8f0ee8ed686b47e(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  planescount = var_43afd42204b001ce.var_ec8f5831d8e9e300.planescount ?? var_ef8325c1086c2688.planescount;

  if(planescount <= 0) {
    return [];
  }

  if(planescount > 1) {
    switch (var_ef8325c1086c2688.var_bc03076cd80bd03f) {
      case #"hash_eb00cb01bd7a6e7b":
        return function_f4cd692075dc51be(var_43afd42204b001ce);
      case #"hash_3bb1bfa4daffa801":
        return function_eec927f40aec5e14(var_43afd42204b001ce);
    }
  }

  flightangles = var_43afd42204b001ce.extradata.planeangles ?? (0, randomfloat(360), 0);
  planeheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_ef8325c1086c2688.planeheight;
  var_f000e8a089715ed8 = function_868dcd0d59a4b711(var_43afd42204b001ce, var_43afd42204b001ce.var_838640e7c9cf34be.origin, var_43afd42204b001ce.var_838640e7c9cf34be, flightangles, planeheight);
  return [var_f000e8a089715ed8];
}

function private function_868dcd0d59a4b711(var_43afd42204b001ce, targetorigin, var_838640e7c9cf34be, angles, height) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_73b2c778a5902c41 = br_c130::function_1a0e2af4b3229059();
  pathradius = max(var_43afd42204b001ce.var_ec8f5831d8e9e300.var_4015f4909a7722e5 ?? var_838640e7c9cf34be.radius, var_838640e7c9cf34be.radius);
  var_fd90398b8ec3286f = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_a238f8847e16057e ?? var_ef8325c1086c2688.planespeed * var_73b2c778a5902c41;
  var_bc7bfaf3b359259c = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_7ce84f7710a333d1 ?? 100000;
  direction = anglesToForward(angles);
  startorigin = targetorigin - direction * pathradius;
  endorigin = targetorigin + direction * pathradius;
  startorigin -= direction * var_fd90398b8ec3286f;
  endorigin += direction * var_bc7bfaf3b359259c;

  if(var_ef8325c1086c2688.var_ea019c07729190a8) {
    height = targetorigin[2] + height;
  }

  startorigin = (startorigin[0], startorigin[1], height);
  endorigin = (endorigin[0], endorigin[1], height);
  distance = distance(startorigin, endorigin);
  time = distance / var_ef8325c1086c2688.planespeed;
  plane = spawn("script_model", startorigin);
  plane setModel(var_ef8325c1086c2688.planemodel);
  plane setscriptablepartstate("objective", "inactive");
  plane setCanDamage(0);
  plane.maxhealth = 100000;
  plane.health = plane.maxhealth;
  plane.startpt = startorigin;
  plane.endpt = endorigin;
  plane.centerpt = targetorigin;
  plane.dir = direction;
  plane.angles = angles;
  plane.pathdist = distance;
  plane.speed = var_ef8325c1086c2688.planespeed;
  plane.lifetime = time;
  plane.owner = var_43afd42204b001ce.ownerplayer;
  plane.team = var_43afd42204b001ce.ownerteam;
  plane.var_838640e7c9cf34be = var_838640e7c9cf34be;
  plane.height = height;
  plane.minimapid = plane objidpoolmanager::createobjective(var_ef8325c1086c2688.planeobjectiveicon, undefined, undefined, 1, 1);

  if(isDefined(var_ef8325c1086c2688.var_cae7b1dbaa7b8150) && plane.minimapid > -1) {
    rgbcolor = utility::function_c5d9978d36c9459e(var_ef8325c1086c2688.var_cae7b1dbaa7b8150);
    objidpoolmanager::function_373aaf492aabde6f(plane.minimapid, rgbcolor[0], rgbcolor[1], rgbcolor[2]);
  }

  level.package_airdrop.activeplanes[level.package_airdrop.activeplanes.size] = plane;
  return plane;
}

function private function_eec927f40aec5e14(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  planescount = var_43afd42204b001ce.var_ec8f5831d8e9e300.planescount ?? var_ef8325c1086c2688.planescount;

  if(planescount < 1) {
    script::demoforcesre("Scriptbundle Package Airdrop: Delta formation requires at least 1 plane.");
    return [];
  }

  dropradius = var_43afd42204b001ce.var_838640e7c9cf34be.radius;
  var_efc7fe88772d8b54 = dropradius * 1.5 / max(2, planescount - 1);
  planeheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_ef8325c1086c2688.planeheight;
  planes = [];
  flightangles = (0, randomfloat(360), 0);
  flightdirection = anglesToForward(flightangles);
  var_977005b9f0ba4639 = anglestoright(flightangles);
  var_94768ffc1eabb14c = 0;
  sideoffset = 0;

  for(i = 0; i < planescount; i++) {
    isright = !(i & 1);
    var_fe99ea1f7aee0a8 = isright ? 1 : -1;
    offset = sideoffset * var_fe99ea1f7aee0a8 * var_977005b9f0ba4639 - flightdirection * var_94768ffc1eabb14c;
    var_d9115cd9c3fc0fab = var_43afd42204b001ce.var_838640e7c9cf34be.origin + offset;
    plane = function_868dcd0d59a4b711(var_43afd42204b001ce, var_d9115cd9c3fc0fab, var_43afd42204b001ce.var_838640e7c9cf34be, flightangles, planeheight);
    planes[planes.size] = plane;

    if(isright) {
      var_94768ffc1eabb14c += var_efc7fe88772d8b54;
      sideoffset += var_efc7fe88772d8b54;
    }
  }

  return planes;
}

function private function_f4cd692075dc51be(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  planescount = var_43afd42204b001ce.var_ec8f5831d8e9e300.planescount ?? var_ef8325c1086c2688.planescount;
  var_52ba350fdcfcc2fc = int(ceil(360 / planescount));
  var_2b3d24a375141680 = 250;
  planeheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_ef8325c1086c2688.planeheight;
  flightangles = (0, randomfloat(360), 0);
  planes = [];

  for(i = 0; i < planescount; i++) {
    plane = function_868dcd0d59a4b711(var_43afd42204b001ce, var_43afd42204b001ce.var_838640e7c9cf34be.origin, var_43afd42204b001ce.var_838640e7c9cf34be, flightangles, planeheight);
    plane.dropdelay = randomfloatrange(0, plane.var_838640e7c9cf34be.radius / plane.speed);
    planes[planes.size] = plane;
    planeheight += var_2b3d24a375141680;
    flightangles = (0, (flightangles[1] + var_52ba350fdcfcc2fc) % 360, 0);
  }

  return planes;
}

function private function_69e60b34fd3f8300(var_43afd42204b001ce) {
  plane = self;
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  plane.var_43afd42204b001ce = var_43afd42204b001ce;

  if(var_ef8325c1086c2688.planesound) {
    self playLoopSound(var_ef8325c1086c2688.planesound);
  }

  plane moveTo(plane.endpt, plane.lifetime);
  plane thread function_7b9bbfef1858d117();

  if(var_43afd42204b001ce.var_ec8f5831d8e9e300.var_55c241b661fa662f) {
    plane.var_3b1160404edc6b89 = plane[[var_43afd42204b001ce.var_ec8f5831d8e9e300.var_55c241b661fa662f]](var_43afd42204b001ce);
    plane notify(#"hash_f774a7b82f6e431c");
    return plane.var_3b1160404edc6b89;
  }

  if(var_9515ae8f5098529b.type == #"custom") {
    if(var_43afd42204b001ce.var_a4021a4bc7d38fea) {
      plane[[var_43afd42204b001ce.var_a4021a4bc7d38fea]](var_43afd42204b001ce);
    }

    return [];
  }

  return plane function_dc5cb0c70d811c40(var_43afd42204b001ce);
}

function private function_7b9bbfef1858d117() {
  plane = self;
  level endon(#"game_ended");
  utility::function_1e67f95b5bdb410(plane.lifetime - 1, plane, "death");

  if(isDefined(plane)) {
    var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[self.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

    if(var_ef8325c1086c2688.var_cd41ad1ab85f0baf) {
      plane playSound(var_ef8325c1086c2688.var_cd41ad1ab85f0baf);
    }
  }

  wait 1;

  if(isDefined(plane)) {
    if(isDefined(plane.minimapid)) {
      objidpoolmanager::returnobjectiveid(plane.minimapid);
    }

    level.package_airdrop.activeplanes = arrayremove(level.package_airdrop.activeplanes, plane);
    plane delete();
    return;
  }

  level.package_airdrop.activeplanes = function_5713d46873b29625(level.package_airdrop.activeplanes);
}

function private function_dc5cb0c70d811c40(var_43afd42204b001ce) {
  plane = self;
  plane.var_3b1160404edc6b89 = [];
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_f9627035c5111f66 = math::function_14a305b0209b352c(plane.startpt, plane.endpt, var_43afd42204b001ce.var_838640e7c9cf34be.origin, var_43afd42204b001ce.var_838640e7c9cf34be.radius);

  if(!isDefined(var_f9627035c5111f66)) {
    script::demoforcesre("Scriptbundle Package Airdrop: Could not find intersection between plane path and drop area.");
    return;
  }

  if(var_f9627035c5111f66.size == 1) {
    script::demoforcesre("Scriptbundle Package Airdrop: Only one intersection found between plane path and drop area.");
    return;
  }

  var_1caa25312d00b8e7 = distance2d(var_f9627035c5111f66[0], var_f9627035c5111f66[1]);
  var_c73c4aba5bc1e21b = min(distance2d(plane.startpt, var_f9627035c5111f66[0]), distance2d(plane.startpt, var_f9627035c5111f66[1]));

  if(plane.var_98f68feda456c65f <= 2) {
    var_35e3a2954e7da837 = var_1caa25312d00b8e7 / (plane.var_98f68feda456c65f + 1);
    var_c73c4aba5bc1e21b += var_35e3a2954e7da837;
  } else {
    var_7d27cc838d71abc = min(1000, var_1caa25312d00b8e7 / (plane.var_98f68feda456c65f - 1));
    var_35e3a2954e7da837 = (var_1caa25312d00b8e7 - var_7d27cc838d71abc * 2) / (plane.var_98f68feda456c65f - 1);
    var_c73c4aba5bc1e21b += var_7d27cc838d71abc;
  }

  thread function_4b638bbe31d58d4e(plane, var_c73c4aba5bc1e21b, var_35e3a2954e7da837);

  var_eb9f3b2c1683ab1b = 0;

  if(var_9515ae8f5098529b.useparachute) {
    var_eb9f3b2c1683ab1b = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_aa2bfcf28487c0ca ?? 500;
  }

  var_c73c4aba5bc1e21b = max(0, var_c73c4aba5bc1e21b - var_eb9f3b2c1683ab1b);
  var_cc15719857f38dfa = var_c73c4aba5bc1e21b / plane.speed + (plane.dropdelay ?? 0);
  var_ec82431c093a286e = var_35e3a2954e7da837 / plane.speed;

  for(i = 0; i < plane.var_98f68feda456c65f; i++) {
    wait var_cc15719857f38dfa;
    var_cc15719857f38dfa = var_ec82431c093a286e;
    droppoint = plane.startpt + plane.dir * var_c73c4aba5bc1e21b + plane.dir * var_35e3a2954e7da837 * i;
    var_3b1160404edc6b89 = namespace_9f3964457e09acb7::function_b206a99da8ce60c6(var_43afd42204b001ce, droppoint, plane.origin[2] - 100, plane.angles);
    plane.var_3b1160404edc6b89 = arraycombine(plane.var_3b1160404edc6b89, var_3b1160404edc6b89);
  }

  plane notify(#"hash_f774a7b82f6e431c");
}

function private function_4b638bbe31d58d4e(plane, var_c73c4aba5bc1e21b, var_35e3a2954e7da837) {
  if(!getdvarint(@ "hash_e46152cbdde53253", 0)) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_bee8fbe5e51d87e5");
  direction = plane.dir;
  var_a1133d82efb42b21 = plane.var_98f68feda456c65f;
  startorigin = plane.startpt;
  dropheight = plane.height;

  while(getdvarint(@ "hash_e46152cbdde53253", 0)) {
    for(i = 0; i < var_a1133d82efb42b21; i++) {
      droppoint = startorigin + direction * var_c73c4aba5bc1e21b + direction * var_35e3a2954e7da837 * i;
      line(droppoint - (0, 0, dropheight), droppoint, (1, 0, 0), undefined, undefined, 1);
    }

    waitframe();
  }
}

# /