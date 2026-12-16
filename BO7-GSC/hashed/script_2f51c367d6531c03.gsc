/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2f51c367d6531c03.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using script_4a3480d2e0833b9b;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using script_785265c2027066bf;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\flags;
#using scripts\mp\hud_util;
#using scripts\mp\outofbounds;

#namespace namespace_8a8719417b301743;

function private autoexec __init__system__() {
  system::register(#"hash_38c784e2aa431400", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_FLASHPOINT", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_FLASHPOINT"), &function_323fab1b62a2d5d4);
}

function private function_323fab1b62a2d5d4(eventinfo) {
  if(getdvarint(@ "hash_9b8e64bc81bc4171", 1) == 0) {
    return;
  }

  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["public_events_flashpoint_name"] = "wzan_pefl";
  game["dialog"]["public_events_flashpoint_incoming"] = "wzan_pefm";
  game["dialog"]["public_events_flashpoint_in_zone"] = "wzan_pesq";
  game["dialog"]["public_events_flashpoint_end"] = "wzan_pems";
}

function private activity_type_init() {
  if(getdvarint(@ "hash_9b8e64bc81bc4171", 1) == 0) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLASHPOINT", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLASHPOINT", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLASHPOINT", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_FLASHPOINT", 3, &function_d4acef179eb9f9b2);
  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_676b3d848a4be013", "wz_sat_activity_flashpoint");

  namespace_9085ae059032a84f::function_74af1ab4059e3c06(%"hash_676b3d848a4be013", "<dev string:x2b>");

  var_6c4dc8b49bb673fe = namespace_9085ae059032a84f::function_9129cd8075c85c09(getscriptbundle(%"hash_676b3d848a4be013"));

  if(var_6c4dc8b49bb673fe.var_8a7b3c731d786c37) {
    while(!utility::callsharedfunc(#"hash_530cea7ed197b7ca", #"hash_8f63d751a0b02c71")) {
      wait 1;
    }
  }
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!level.var_feef886c0292b020) {
    iprintln("<dev string:x45>");

    return;
  }

  level.var_feef886c0292b020.states["countdown"] = &function_98cc12233b71933d;

  iprintln("<dev string:x9b>");

  activity_instance_common::function_46135a69bddfec2c(self);
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  flags::gameflagwait("prematch_fade_done");
  var_6c4dc8b49bb673fe = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  self.var_81380b4b337f557b = !(var_6c4dc8b49bb673fe.var_8a7b3c731d786c37 ?? 0);
  self.var_902ef016b9a2caad = getdvarfloat(@ "hash_5cee3dd86eea3f55", var_6c4dc8b49bb673fe.var_6fcce75f56c12 ?? 0);
  self.var_905a72359623c8f7 = getdvarfloat(@ "hash_529010f6e6c0ee49", var_6c4dc8b49bb673fe.var_2818f36234a8dd7d ?? 1000);
  self.var_d101b7f0890cafea = max(self.var_905a72359623c8f7, getdvarfloat(@ "hash_ecee7cb4f205bd95", var_6c4dc8b49bb673fe.var_d101b7f0890cafea ?? 2000));
  self.var_afa9a6c22dbde525 = getdvarfloat(@ "hash_8469601940001e26", var_6c4dc8b49bb673fe.var_afa9a6c22dbde525 ?? 150);
  self.var_2a4d64608995e225 = getdvarfloat(@ "hash_760daf7496890c6c", var_6c4dc8b49bb673fe.var_2a4d64608995e225 ?? 15);
  self.var_532aef113041e7fa = min(self.var_2a4d64608995e225, getdvarfloat(@ "hash_e0ddad70e60fae55", var_6c4dc8b49bb673fe.var_532aef113041e7fa ?? 10));
  self.var_d400e1720cab9fe = getdvarfloat(@ "hash_8e51570f2966e42e", var_6c4dc8b49bb673fe.var_d400e1720cab9fe ?? 1);
  self.gasduration = getdvarfloat(@ "hash_334394cbf2cb814a", var_6c4dc8b49bb673fe.var_d7136839e1ebcde3 ?? 60);
  self.var_5ce296a1ce7d70af = getdvarfloat(@ "hash_f28c9a5ccbb1e027", var_6c4dc8b49bb673fe.var_5ce296a1ce7d70af ?? 0);
  self.var_137f41684759547c = getdvarfloat(@ "hash_c2a7c5229c2e2d74", var_6c4dc8b49bb673fe.var_137f41684759547c ?? 0);
  self.var_b51c02ec19457300 = getdvarfloat(@ "hash_56e6ed9a13df2a58", var_6c4dc8b49bb673fe.var_b51c02ec19457300 ?? 1);
  self.var_4bb9a819dd61aff = getdvarfloat(@ "hash_4ec757cba93607d5", var_6c4dc8b49bb673fe.var_4bb9a819dd61aff ?? 0.5);
  self.var_1e199aa341779d6d = getdvarfloat(@ "hash_4a2833ad9a2d4884", var_6c4dc8b49bb673fe.var_1e199aa341779d6d ?? self.var_472bcba9d956d5b9);
  self.var_54f756320f1349fb = getdvarint(@ "hash_28b2798184f646b3", var_6c4dc8b49bb673fe.var_54f756320f1349fb ?? 1) == 1;
  self.var_517021076b34d299 = getdvarfloat(@ "hash_82e39fd1848ab00c", var_6c4dc8b49bb673fe.var_517021076b34d299 ?? 200);
  self.var_bb77a7a911ee49c9 = getdvarfloat(@ "hash_6bedaae61208192", var_6c4dc8b49bb673fe.var_bb77a7a911ee49c9 ?? 1000);
  self.var_304ba272faf2a8bd = getdvarfloat(@ "hash_76fc4811344baeaf", var_6c4dc8b49bb673fe.var_304ba272faf2a8bd ?? 0.5);
  self.outrodelay = getdvarfloat(@ "hash_5713fd5f62e89087", var_6c4dc8b49bb673fe.outrodelay ?? 5);
  self.var_7cdca0b81ba7e023 = var_6c4dc8b49bb673fe.var_e2d8a86df27eafd8;
  self.targetlocation = function_7c27a36e2a6f8291();

  if(self.var_902ef016b9a2caad > 0) {
    iprintln("<dev string:xb7>" + self.var_902ef016b9a2caad + "<dev string:xd1>");
  }

  wait self.var_902ef016b9a2caad;

  while(level.var_feef886c0292b020.state != "pad") {
    iprintln("<dev string:xda>");

    wait 1;
  }

  function_3b139d380250b6cd();
}

function private function_3b139d380250b6cd() {
  thread function_cfa94f3819f998ac(self.var_2a4d64608995e225 - 40 - self.var_d400e1720cab9fe);
  self.var_74061b94b21d14b1 = spawnStruct();
  self.var_74061b94b21d14b1 game_utility::questcircle_create("flashpoint_impact", self.targetlocation, self.var_d101b7f0890cafea);
  self.var_74061b94b21d14b1 game_utility::questcircle_showtoall();
  activity_instance_common::function_5e2f9c673ccd965f(self, "br_pe_flashpoint_launch_start");
  br_public::brleaderdialog("public_events_flashpoint_name", 1, undefined, 0, 0, undefined, "dx_br_brfe_flev_");

  debug::cylinder(self.targetlocation + (0, 0, self.targetlocation[2] * -1), self.targetlocation + (0, 0, 9000), self.var_d101b7f0890cafea, (1, 1, 0), self.var_2a4d64608995e225);

  debug::cylinder(self.targetlocation + (0, 0, self.targetlocation[2] * -1), self.targetlocation + (0, 0, 9000), self.var_905a72359623c8f7, (1, 0.5, 0), self.var_2a4d64608995e225);

  iprintln("<dev string:x112>");

  self.report = {
    #players_at_impact: getplayersinradius(self.targetlocation, self.var_d101b7f0890cafea), #countdown_timer: self.var_2a4d64608995e225, #impact_radius: self.var_d101b7f0890cafea, #target_location_y: self.targetlocation[1], #target_location_x: self.targetlocation[0], #circle_index: level.br_circle.circleindex + 1
  };
  var_6787895101874fb4 = 0;

  while(var_6787895101874fb4 < self.report.players_at_impact.size) {
    player = self.report.players_at_impact[var_6787895101874fb4];

    if(!isalive(player) || isbot(player)) {
      self.report.players_at_impact[var_6787895101874fb4] = undefined;
    }

    var_6787895101874fb4 += 1;
  }

  self.var_6e0050dd00ba235 = gettime() + self.var_2a4d64608995e225 * 1000;
  self.var_952631494c350cfe = self.var_d101b7f0890cafea * self.var_d101b7f0890cafea;

  foreach(player in level.players) {
    if(!isbot(player)) {
      player thread function_e60790821c7c1ec2(self);
    }
  }

  if(self.var_532aef113041e7fa < self.var_2a4d64608995e225) {
    thread function_9b7a3950df46f928();
  }

  wait self.var_2a4d64608995e225;
  self notify(#"hash_bb3c9ff518505083");
  setomnvarforallclients("ui_br_flashpoint_timer_state", 0);
  function_5bf3aaa9c04e2b79();
}

function private function_cfa94f3819f998ac(delay) {
  if(self.var_81380b4b337f557b) {
    if(delay > 0) {
      wait delay;
    }

    while(!utility::callsharedfunc(#"hash_530cea7ed197b7ca", #"hash_8f63d751a0b02c71")) {
      wait 1;
    }
  }
}

function private function_e60790821c7c1ec2(activity) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  activity endon(#"hash_bb3c9ff518505083");

  activity function_56202a9fe9767255(self, activity.var_2a4d64608995e225);

  callback::add(#"player_spawned", &function_e9187537facb6dcf);
  self setclientomnvar("ui_br_flashpoint_time", activity.var_2a4d64608995e225);

  while(activity.var_6e0050dd00ba235 > gettime()) {
    if(self.var_e7a73f16d11a0000) {
      self.var_e7a73f16d11a0000 = undefined;
      self setclientomnvar("ui_br_flashpoint_time", (activity.var_6e0050dd00ba235 - gettime()) / 1000);
      callback::add(#"player_spawned", &function_e9187537facb6dcf);
    }

    if(isalive(self)) {
      var_3008f89c2073cf6e = distance2dsquared(self.origin, activity.targetlocation) < activity.var_952631494c350cfe;
      self setclientomnvar("ui_br_flashpoint_timer_state", var_3008f89c2073cf6e ? 1 : 2);
    } else {
      self setclientomnvar("ui_br_flashpoint_timer_state", 2);
    }

    wait 0.5;
  }

  callback::remove(#"player_spawned", &function_e9187537facb6dcf);
}

function private function_e9187537facb6dcf(var_743d637fca7a3851) {
  self.var_e7a73f16d11a0000 = 1;
  callback::remove(#"player_spawned", &function_e9187537facb6dcf);
}

function private function_9b7a3950df46f928() {
  level endon(#"game_ended");
  wait self.var_2a4d64608995e225 - self.var_532aef113041e7fa;
  var_8b1d738307ccd310 = getplayersinradius(self.targetlocation, self.var_d101b7f0890cafea);
  var_59426f06c7823a99 = arraydifference(level.players, var_8b1d738307ccd310);
  br_public::brleaderdialog("public_events_flashpoint_in_zone", 1, var_8b1d738307ccd310, 0, 0, undefined, "dx_br_brfe_flev_");
  br_public::brleaderdialog("public_events_flashpoint_incoming", 1, var_59426f06c7823a99, 0, 0, undefined, "dx_br_brfe_flev_");
}

function private function_5bf3aaa9c04e2b79() {
  debug::cylinder(self.targetlocation + (0, 0, self.targetlocation[2] * -1), self.targetlocation + (0, 0, 9000), self.var_905a72359623c8f7, (1, 0, 0), self.var_16971297882658b9);

  debug::sphere(self.targetlocation, 50, (0, 0, 0.8), self.var_16971297882658b9);

  function_db52e10e6ac57b51();
  function_571c2c2133b4001e();
}

function private function_db52e10e6ac57b51() {
  var_600f38a4d8b18788 = level.var_feef886c0292b020.rocket;
  var_7d7c334929749bc8 = self.targetlocation + (var_600f38a4d8b18788 ? (0, 0, var_600f38a4d8b18788.origin[2]) : (0, 0, 9000));
  self.var_8ee5e6e5cecedbc4 = spawn("script_model", var_7d7c334929749bc8);
  self.var_e3eb715bf2ee4173 = spawnscriptable(%"wz_sat_activity_flashpoint_missile_drop", (0, 0, 0), (0, 0, 180), self.var_8ee5e6e5cecedbc4);
  self.var_8ee5e6e5cecedbc4 moveTo(self.targetlocation, self.var_d400e1720cab9fe);

  if(var_600f38a4d8b18788) {
    var_600f38a4d8b18788.scriptable freescriptable();
    var_600f38a4d8b18788 delete();
  }

  wait self.var_d400e1720cab9fe;
  self.report.players_killed = [];
  thread impact_vfx();
  thread function_53a5dd3adc1a6939();
  self.var_e6bff7a617695427 = self.var_905a72359623c8f7 * self.var_905a72359623c8f7;
  var_ef8fc5d47f6777a0 = getplayersinradius(self.targetlocation, self.var_d101b7f0890cafea + 1000);

  foreach(player in var_ef8fc5d47f6777a0) {
    thread function_ec9ab0b29c0db98b(player);
  }

  function_f93f3afaa38999ee();
  function_7031273007ead942();
  br_public::brleaderdialog("public_events_flashpoint_end", 1, undefined, 0, self.outrodelay, undefined, "dx_br_brfe_flev_");
  wait self.var_5ce296a1ce7d70af;
  var_9e02bca6b7f5979 = self.var_d101b7f0890cafea * self.var_137f41684759547c;
  var_e57a27720b8d6564 = exclusion_zones::function_13326ea977bfb539(self.targetlocation, (1, 1, 1) * var_9e02bca6b7f5979 * 2, (0, 0, 0), 1, 1);
  self.var_859ab0c613736365 = level.exclusionzones[var_e57a27720b8d6564];
  self.var_859ab0c613736365 exclusion_zones::function_a1a887e23f767ba0((1, 1, 1) * self.var_d101b7f0890cafea * 2, self.var_b51c02ec19457300);

  foreach(player in level.players) {
    if(isalive(player) && !isbot(player)) {
      function_56202a9fe9767255(player, self.gasduration);
    }
  }

  wait self.var_b51c02ec19457300;
  self.var_74061b94b21d14b1 game_utility::questcircle_delete();
  wait self.gasduration;
  self.var_859ab0c613736365 exclusion_zones::function_a1a887e23f767ba0((0, 0, 0), self.var_b51c02ec19457300);
  wait self.var_b51c02ec19457300;
  exclusion_zones::function_5fc2ac1152c0aa19(self.var_859ab0c613736365);
}

function private function_94516df18981143c(location) {
  var_b2c9e6a6402fde36 = clamp(distance2dsquared(location, self.targetlocation) / self.var_e6bff7a617695427, 0, 1);
  return self.var_4bb9a819dd61aff + var_b2c9e6a6402fde36 * self.var_1e199aa341779d6d;
}

function private function_ec9ab0b29c0db98b(player) {
  level endon(#"game_ended");
  player endon(#"disconnect");
  wait function_94516df18981143c(player.origin);

  if(!player::isreallyalive(player)) {
    return;
  }

  var_410e09061414a4c5 = distance2dsquared(player.origin, self.targetlocation);

  if(var_410e09061414a4c5 <= self.var_952631494c350cfe) {
    if(var_410e09061414a4c5 <= self.var_e6bff7a617695427) {
      if(!isbot(player)) {
        self.report.players_killed[player getentitynumber()] = 1;
      }

      player notify(#"enter_live_ragdoll");
      player sethidenameplate(1);
      player.var_24834e79caa4ab28 = 1;
      player kill(self.targetlocation, self.var_8ee5e6e5cecedbc4, self.var_8ee5e6e5cecedbc4, "MOD_EXPLOSIVE", self.var_7cdca0b81ba7e023);
      corpse = player getcorpseentity();
      var_5da98d1f08d4f0f6 = vectorNormalize(player.origin - self.targetlocation);

      if(corpse) {
        var_12bed86b076c8833 = clamp(var_5da98d1f08d4f0f6[0] * 50000, -10000, 10000);
        var_12bed76b076c8600 = clamp(var_5da98d1f08d4f0f6[1] * 50000, -10000, 10000);
        var_12beda6b076c8c99 = clamp((var_5da98d1f08d4f0f6[2] + 150) * 50000, 0, 3000);
        var_d4925e4fd8b6b282 = (var_12bed86b076c8833, var_12bed76b076c8600, var_12beda6b076c8c99);
        corpse startragdollfromimpact("torso_lower", var_d4925e4fd8b6b282);
      }

      if(self.var_54f756320f1349fb) {
        var_610d2db191d0ce5e = var_5da98d1f08d4f0f6 * (self.var_d101b7f0890cafea + self.var_517021076b34d299);
        player.spectatepoint = {
          #angles: vectortoangles(var_610d2db191d0ce5e * -1), #origin: self.targetlocation + var_610d2db191d0ce5e + (0, 0, self.var_bb77a7a911ee49c9)
        };
      }

      return;
    }

    player dodamage(self.var_afa9a6c22dbde525, self.targetlocation, player, self.var_8ee5e6e5cecedbc4, "MOD_EXPLOSIVE", self.var_7cdca0b81ba7e023);
  }
}

function private function_f93f3afaa38999ee() {
  var_62b2fec029f2b4d9 = vehicle_getarrayinradius(self.targetlocation, self.var_d101b7f0890cafea + 1000);

  foreach(vehicle in var_62b2fec029f2b4d9) {
    thread function_913845078a19e69d(vehicle);
  }
}

function private function_913845078a19e69d(vehicle) {
  level endon(#"game_ended");
  wait function_94516df18981143c(vehicle.origin);

  if(vehicle && !vehicle vehicle::is_destroyed()) {
    var_410e09061414a4c5 = distance2dsquared(vehicle.origin, self.targetlocation);

    if(var_410e09061414a4c5 <= self.var_952631494c350cfe) {
      if(vehicle.helperdronetype) {
        vehicle helper_drone::helperdrone_explode(1);
        return;
      }

      vehicle vehicle::explode();
    }
  }
}

function private function_7031273007ead942() {
  typemask = createentitytypemask(["etype_turret", "etype_item", "etype_scriptmover", "etype_missile", "etype_vehicle"]);
  var_a6837441d5d7df5b = getentitiesinradiusfrompartitiongrid(self.targetlocation, self.var_d101b7f0890cafea + 1000, typemask);

  foreach(entity in var_a6837441d5d7df5b) {
    if(entity.streakinfo || entity.isequipment || entity.issuper) {
      thread function_39a9fe8d2c755d85(entity);
    }
  }
}

function private function_39a9fe8d2c755d85(entity) {
  level endon(#"game_ended");
  wait function_94516df18981143c(entity.origin);

  if(entity) {
    entity utility::callsharedfunc(#"killstreak", #"hash_a32facf8aac952e6", 10000, undefined, self.var_8ee5e6e5cecedbc4, undefined, self.targetlocation, "MOD_EXPLOSIVE", self.var_7cdca0b81ba7e023);
  }
}

function private function_571c2c2133b4001e() {
  if(self.var_e06069e38e546de6) {
    foreach(timer in self.var_e06069e38e546de6) {
      timer hud_util::hideelem();
    }
  }

  if(self.var_e3eb715bf2ee4173) {
    self.var_e3eb715bf2ee4173 freescriptable();
    self.var_8ee5e6e5cecedbc4 delete();
  }

  foreach(player in level.players) {
    if(isalive(player) && !isbot(player)) {
      player.var_24834e79caa4ab28 = 0;
    }
  }

  activity_instance_common::endactivity(self, 1);
}

function activity_ended(activity_succeeded) {
  self endon(#"instance_destroyed");
  function_4b06aa2dc0a97073();

  iprintln("<dev string:x125>");
}

function function_d4acef179eb9f9b2() {
  self endon(#"instance_destroyed");

  iprintln("<dev string:x138>");
}

function private function_7c27a36e2a6f8291() {
  if(self.varianttag == "<dev string:x2b>") {
    return getgroundposition(level.players[0].origin, 32, level.players[0].origin[2], 9000);
  }

  if(isdvardefined(@ "hash_2007de8ea7d8e004")) {
    var_e36f4a860b2549e1 = getdvarvector(@ "hash_2007de8ea7d8e004");
    return getgroundposition(var_e36f4a860b2549e1, 32, var_e36f4a860b2549e1[2], 9000);
  }

  var_6c4dc8b49bb673fe = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  currentcircle = level.br_circle.circleindex + 1;
  var_32a72d63d850c582 = level.br_level.br_circlecenters[currentcircle];
  var_4d5ce318b73a8f8d = level.br_level.br_circleradii[currentcircle];
  var_b13011bb9b4ec322 = var_6c4dc8b49bb673fe.var_f1870dc957c9f687 ?? 0.25;
  var_9c77dd4bf233574d = max(var_b13011bb9b4ec322, var_6c4dc8b49bb673fe.var_b5f2e845e3e8a348 ?? 0.75);
  validtarget = 0;
  attempts = 0;

  while(!validtarget && attempts < 20) {
    targetangle = randomfloatrange(0, 360);
    targetradius = lerp(0, var_4d5ce318b73a8f8d, randomfloatrange(var_b13011bb9b4ec322, var_9c77dd4bf233574d));
    attempts++;
    targetloc = var_32a72d63d850c582 + (cos(targetangle), sin(targetangle), 0) * targetradius;
    validtarget = 1;

    if(outofbounds::ispointinoutofbounds(targetloc)) {
      validtarget = 0;
      continue;
    }

    foreach(dirvector in [(1, 0, 0), (0, 1, 0), (-1, 0, 0), (0, -1, 0)]) {
      if(outofbounds::ispointinoutofbounds(targetloc + dirvector * self.var_d101b7f0890cafea)) {
        validtarget = 0;
        break;
      }
    }
  }

  assert(validtarget, "<dev string:x14a>");
  targetloc = getgroundposition(targetloc, 32, targetloc[2], 9000);
  return targetloc;
}

function private impact_vfx() {
  self.var_8ee5e6e5cecedbc4.origin = self.targetlocation;
  self.var_e3eb715bf2ee4173 setscriptablepartstate("payload", "hide");
  self.var_e3eb715bf2ee4173 setscriptablepartstate("explosion", "detonate");
}

function private function_53a5dd3adc1a6939() {
  affectedplayers = [];

  foreach(player in getplayersinradius(self.targetlocation, self.var_d101b7f0890cafea)) {
    if(isalive(player)) {
      pbgpostfxbundlestart(player, %"saw_flashpoint_blinding_flash");
      affectedplayers[affectedplayers.size] = player;
    }
  }

  wait self.var_304ba272faf2a8bd;

  foreach(player in affectedplayers) {
    pbgpostfxbundleend(player, %"saw_flashpoint_blinding_flash");
  }
}

function private function_4b06aa2dc0a97073() {
  dlog_recordevent("dlog_event_br_flashpoint_info", ["target_location_x", self.report.target_location_x, "target_location_y", self.report.target_location_y, "circle_index", self.report.circle_index, "countdown_timer", self.report.countdown_timer, "impact_radius", self.report.impact_radius, "players_at_impact", self.report.players_at_impact.size, "players_killed", self.report.players_killed.size]);
}

function private function_98cc12233b71933d() {}

function private function_56202a9fe9767255(player, var_ad3ff314c1292464) {
  if(!isDefined(self.var_e06069e38e546de6)) {
    self.var_e06069e38e546de6 = [];
  }

  if(self.var_e06069e38e546de6[player.name]) {
    self.var_e06069e38e546de6[player.name] hud_util::showelem();
  } else {
    self.var_e06069e38e546de6[player.name] = player hud_util::createtimer("<dev string:x1aa>", 1.5);
    self.var_e06069e38e546de6[player.name] hud_util::setpoint("<dev string:x1b2>", "<dev string:x1b2>", 0, -20);
  }

  self.var_e06069e38e546de6[player.name] settenthstimer(var_ad3ff314c1292464);
}

# /