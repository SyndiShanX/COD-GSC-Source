/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_709d18f95842bb08.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2202b0478c57bf0d;
#using script_26633cc19c31f1db;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\loot\common_item;
#using scripts\mp\poi;

#namespace namespace_7b0a77fff21d2364;

function private autoexec __init__system__() {
  system::register(#"hash_20b69f2e04df3783", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_SPECIAL_LOOT_DRONE", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_SPECIAL_LOOT_DRONE"), &function_323fab1b62a2d5d4);
}

function private function_323fab1b62a2d5d4(eventinfo) {
  if(getdvarint(@ "hash_5530ad2b1d46cd31", 0) == 1) {
    return;
  }

  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["public_events_special_loot_drone_start"] = "wzan_sld_start";
  game["dialog"]["public_events_special_loot_drone_end"] = "wzan_sld_end";
  var_f9e4b4b0e9f9b7c9 = namespace_9085ae059032a84f::function_74af1ab4059e3c06(hashcat(%"activitydefinition:", eventinfo.event), eventinfo.event);
  var_6be487d5d348ad9 = namespace_9085ae059032a84f::function_9129cd8075c85c09(var_f9e4b4b0e9f9b7c9);

  if(var_6be487d5d348ad9.var_6c0951b0e7828e19) {
    namespace_9085ae059032a84f::function_74af1ab4059e3c06(var_6be487d5d348ad9.var_6c0951b0e7828e19, eventinfo.event + "_camocase");
  }
}

function private activity_type_init() {
  if(getdvarint(@ "hash_5530ad2b1d46cd31", 0) == 1) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_SPECIAL_LOOT_DRONE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_SPECIAL_LOOT_DRONE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_SPECIAL_LOOT_DRONE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_SPECIAL_LOOT_DRONE", 3, &function_d4acef179eb9f9b2);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_SPECIAL_LOOT_DRONE", 4, &function_cd1743780b21e3b9);
}

function private activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);

  if(!namespace_9f3964457e09acb7::function_fa19528c206bd43(self.var_332f929de1894b2b.airdropasset)) {
    var_80bfe8b1a7e67c58 = self.var_332f929de1894b2b.airdropasset ?? "airdrop_special_loot_drone";
    namespace_9f3964457e09acb7::function_d95b296cb7d6b294(var_80bfe8b1a7e67c58);
    namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_852023c9f529dca6", &function_ec3482c907885a90);
    namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_e9a6accd033eb4b9", &function_18064d72dd94f140);
    namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_82fb75eefaf0a89a", &function_c331e257529feedc);
    namespace_9f3964457e09acb7::function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_cb68d69fe85eb56f", &function_6fcc5ed947b41e9d);
  }

  activity_instance_common::function_46135a69bddfec2c(self);
  utility::registersharedfunc(#"hash_a66e7abea1bd7742", #"hash_40f17a51b123cbc", &function_61c78a7faf37bfa9);
}

function private activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  eventduration = getdvarfloat(@ "hash_89177d89b244ba21", activity_instance.var_332f929de1894b2b.eventduration ?? 600);
  circleorigin = br_circle::getsafecircleorigin();
  circleradius = br_circle::getsafecircleradius();
  spawnradius = min(activity_instance.var_332f929de1894b2b.var_73a79e72129811f5 ?? 3000, circleradius);
  var_66fc06bea8b7b09b = getdvarint(@ "hash_21df8e7e358b1d4a", activity_instance.var_332f929de1894b2b.var_bd15178aa8dbab44 ?? 5000);
  var_80bfe8b1a7e67c58 = activity_instance.var_332f929de1894b2b.airdropasset ?? "airdrop_special_loot_drone";
  var_6caee27d04b166c3 = function_a43bb408537a2217(activity_instance);
  activity_instance.var_5d497cb6387efd85 = 1;
  activity_instance.eventduration = eventduration;
  droporigin = function_a527be0838563efe(circleorigin, spawnradius, var_6caee27d04b166c3);
  activity_instance.var_36d8f8fa22cc14f6 = droporigin;

  thread function_32facb95ca254f8f(activity_instance);

  var_ec8f5831d8e9e300 = {
    #extradata: {
      #activity_instance: activity_instance
    }, #dropradius: activity_instance.var_332f929de1894b2b.var_8bbc9a83f266ac43 ?? 100, #droporigin: droporigin
  };
  level.var_9261f0f8b80230ec = activity_instance.varianttag;
  airdropbundle = level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58];
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[airdropbundle.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_9515ae8f5098529b) {
    var_9515ae8f5098529b.var_33edd4c7a2707d3e = eventduration;
  }

  thread namespace_9f3964457e09acb7::function_879c6e5ae52233df(var_80bfe8b1a7e67c58, undefined, undefined, var_ec8f5831d8e9e300);
  thread function_ce44061c9d1d92b7(activity_instance, spawnradius, var_6caee27d04b166c3);
  var_c3eb528b7a35b871 = activity_instance_common::function_776ee11e7acc64a5(activity_instance);
  var_f438b4e0dbebfa34 = function_3f45c9a665df2b01(var_c3eb528b7a35b871, var_66fc06bea8b7b09b);
  var_198601c721963c04 = {
    #playerlist: var_f438b4e0dbebfa34
  };
  activity_instance_common::function_5e2f9c673ccd965f(activity_instance, "br_pe_special_loot_drone_start", var_198601c721963c04);
  br_public::brleaderdialog("public_events_special_loot_drone_start", 1, var_f438b4e0dbebfa34, 0, 0, undefined, "dx_br_brfe_sld_");
  activity_instance.eventendtime = gettime() + int(eventduration * 1000);
  function_64f89731b13ded4b(activity_instance, eventduration);
  activity_instance_common::endactivity(activity_instance, 1);
}

function private function_61c78a7faf37bfa9() {
  return level.var_9261f0f8b80230ec;
}

function private function_3f45c9a665df2b01(droporigin, radius = 5000) {
  switch (radius) {
    case -1:
      return level.players;
    case 0:
      return [];
    default:
      return function_c44b31a67523b336(level.players, droporigin, radius);
  }
}

function private function_cd1743780b21e3b9() {
  return self.var_36d8f8fa22cc14f6;
}

function private function_6fcc5ed947b41e9d(drone) {
  if(!drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata.activity_instance) {
    return;
  }

  drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata.activity_instance.var_ab003be494980a36 = drone;
}

function private function_ce44061c9d1d92b7(activity_instance, var_8ad66498c2bca923, var_6caee27d04b166c3) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  while(true) {
    level waittill(#"br_circle_set");
    circleorigin = br_circle::getsafecircleorigin();
    circleradius = br_circle::getsafecircleradius();
    var_68c55dd97522e111 = min(var_8ad66498c2bca923, circleradius);
    var_9baf832fa024b3bb = function_a527be0838563efe(circleorigin, var_68c55dd97522e111, var_6caee27d04b166c3);

    if(!isDefined(var_9baf832fa024b3bb)) {
      continue;
    }

    activity_instance.var_36d8f8fa22cc14f6 = var_9baf832fa024b3bb;
    drone = activity_instance.var_ab003be494980a36;

    if(drone) {
      drone.droporigin = var_9baf832fa024b3bb;
    }
  }
}

function private function_ec3482c907885a90(drone, eattacker) {
  if(!drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata) {
    return;
  }

  extradata = drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata;
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  itemspawnlist = var_9515ae8f5098529b.itemspawnlist;
  itemsquantity = var_9515ae8f5098529b.itemsquantity ?? 1;

  if(itemspawnlist) {
    spawnoptions = common_item::function_65c7b093a7001815(drone.origin);
    level common_item::function_38cde6a6acb68ea6(itemspawnlist, itemsquantity, spawnoptions);
  }

  function_91d1c79276d02f0(drone);

  if(isPlayer(eattacker)) {
    challenges::function_37e945722d6497f3(eattacker, "saw_special_loot_drone_destruction", 1, 0);
  }

  if(extradata.activity_instance.var_5d497cb6387efd85 > 0) {
    extradata.activity_instance.var_5d497cb6387efd85--;
  }
}

function private function_18064d72dd94f140(drone, eattacker) {
  if(!isDefined(drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata)) {
    return;
  }

  if(!isDefined(drone.package)) {
    return;
  }

  extradata = drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata;
  drone.package.var_d4999499c4bc719 = extradata.activity_instance.varianttag + "_camocase";
}

function private function_c331e257529feedc(drone) {
  if(!drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata) {
    return;
  }

  drone namespace_df4ff65d6946b16b::function_3168a034ee7decb5();
  extradata = drone.var_43afd42204b001ce.var_ec8f5831d8e9e300.extradata;

  if(extradata.activity_instance.var_5d497cb6387efd85 > 0) {
    extradata.activity_instance.var_5d497cb6387efd85--;
  }
}

function private function_91d1c79276d02f0(drone) {
  foreach(player in drone.var_904083cc887feb96) {
    if(isPlayer(player)) {
      player namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_4f796c46651afc0d");
    }
  }
}

function private function_64f89731b13ded4b(activity_instance, eventduration) {
  endtime = activity_instance.eventendtime;

  while(gettime() < endtime) {
    if(activity_instance.var_5d497cb6387efd85 <= 0) {
      return;
    }

    wait 1;
  }
}

function private function_a43bb408537a2217(activity_instance) {
  var_6caee27d04b166c3 = [];
  var_69d609198d84d7ce = getDvar(@ "hash_5f312b7872c12115", "");

  if(var_69d609198d84d7ce == "") {
    var_69d609198d84d7ce = activity_instance.var_332f929de1894b2b.var_6caee27d04b166c3 ?? "";
  }

  foreach(poiname in strtok(var_69d609198d84d7ce, ",")) {
    var_6caee27d04b166c3[poiname] = 1;
  }

  return var_6caee27d04b166c3;
}

function private function_2e71fafdbf4cd952(origin, var_6caee27d04b166c3) {
  if(!var_6caee27d04b166c3.size) {
    return false;
  }

  poiname = poi::poi_findpoioriginisin(origin, 1);
  return isDefined(poiname) && var_6caee27d04b166c3[poiname];
}

function private function_a527be0838563efe(center, radius, var_6caee27d04b166c3 = []) {
  for(attempt = 0; attempt < 10; attempt++) {
    angle = randomint(360);
    dist = randomintrange(int(radius * 0.2), int(radius));
    x = center[0] + dist * cos(angle);
    y = center[1] + dist * sin(angle);
    testpos = (x, y, center[2] + 1000);
    groundpos = getgroundposition(testpos, 1);

    if(groundpos && utility::function_d9f2bbbeb0e054b8(groundpos) && !function_2e71fafdbf4cd952(groundpos, var_6caee27d04b166c3)) {
      return groundpos;
    }
  }

  assertmsg("<dev string:x2b>");
}

function private activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");
  br_public::brleaderdialog("public_events_special_loot_drone_end", 1, undefined, 0, 0, undefined, "dx_br_brfe_sld_");
  drone = activity_instance.var_ab003be494980a36;
  eventduration = activity_instance.eventduration;

  if(drone && !drone.var_a1e594c2cae42e0b && !drone.var_f97ddc37d2cacd36 && !drone.var_dcf7b7678590b6c5 && !drone.var_44f52ace6119ee1d) {
    var_68d5c64e3eb8bc82 = activity_instance.eventendtime ? max(0, activity_instance.eventendtime - gettime()) : 0;
    drone thread function_cc5fb9c879406db1(eventduration, var_68d5c64e3eb8bc82 * 0.001);
  }
}

function private function_cc5fb9c879406db1(eventduration, delay) {
  level endon(#"game_ended");
  drone = self;

  if(delay > 0) {
    wait delay;
  }

  if(!isDefined(drone) || drone.var_a1e594c2cae42e0b || drone.var_f97ddc37d2cacd36 || drone.var_dcf7b7678590b6c5 || drone.var_44f52ace6119ee1d) {
    return;
  }

  drone.var_8c1d0084a4f03151 = 1;
  drone.var_c6f24c128f315724 = gettime() - int(eventduration * 1000) - 1000;
}

function private function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  namespace_5c4d20478f7c27fb::function_f24cad5d113f4f52();
}

function __debug() {}

function private function_32facb95ca254f8f(activity_instance) {
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  droplocation = activity_instance.var_36d8f8fa22cc14f6;

  if(!droplocation) {
    return;
  }

  dropradius = activity_instance.var_332f929de1894b2b.var_8bbc9a83f266ac43 ?? 100;
  color = (1, 0.6, 0);

  while(true) {
    print3d(droplocation + (0, 0, 50), "<dev string:x6f>", color, 1, 1, 1);
    line(droplocation, droplocation + (0, 0, 200), color, 1, 0, 1);
    utility::draw_circle(droplocation, dropradius, color, 1, 0, 1);
    waitframe();
  }
}

# /