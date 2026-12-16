/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a21e0b6e7d19063.gsc
*********************************************/

#using scripts\common\anim;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle_tracking;

#namespace namespace_222dda57a243d3e3;

function init() {
  level.var_35601369dcb3d272 = {};
  function_85a6e0142f629bf6();
  function_e89d3cb5d42275aa();
}

function function_9f8aa08350249f42(config) {
  if(!isDefined(config)) {
    return;
  }

  var_ae90396137ebe2fc = level.var_35601369dcb3d272;

  if(config.vehicle_name) {
    var_ae90396137ebe2fc.vehicle_name = config.vehicle_name;
  }

  if(config.heli_model) {
    var_ae90396137ebe2fc.heli_model = config.heli_model;
  }

  if(config.var_466f0786618dad60) {
    var_ae90396137ebe2fc.var_466f0786618dad60 = config.var_466f0786618dad60;
  }

  if(config.var_8a837c2360f1b516) {
    var_ae90396137ebe2fc.var_8a837c2360f1b516 = config.var_8a837c2360f1b516;
  }

  if(config.var_b0ef8efbbbbe4a6e) {
    var_ae90396137ebe2fc.var_b0ef8efbbbbe4a6e = config.var_b0ef8efbbbbe4a6e;
  }

  if(config.spawn_height) {
    var_ae90396137ebe2fc.spawn_height = config.spawn_height;
  }

  if(config.var_48b066e7fa4d72ca) {
    var_ae90396137ebe2fc.var_48b066e7fa4d72ca = config.var_48b066e7fa4d72ca;
  }

  if(config.var_aee8649643fd0558) {
    var_ae90396137ebe2fc.var_aee8649643fd0558 = config.var_aee8649643fd0558;
  }

  if(config.speed) {
    var_ae90396137ebe2fc.speed = config.speed;
  }

  if(isDefined(config.accel)) {
    var_ae90396137ebe2fc.accel = config.accel;
  }

  if(isDefined(config.max_pitch)) {
    var_ae90396137ebe2fc.max_pitch = config.max_pitch;
  }

  if(isDefined(config.var_5de23f4e524f9752)) {
    var_ae90396137ebe2fc.var_5de23f4e524f9752 = config.var_5de23f4e524f9752;
  }

  if(config.var_e6fe15db301191a) {
    var_ae90396137ebe2fc.var_e6fe15db301191a = config.var_e6fe15db301191a;
  }

  if(config.var_b5d0e89f86da10d9) {
    var_ae90396137ebe2fc.var_b5d0e89f86da10d9 = config.var_b5d0e89f86da10d9;
  }

  if(isDefined(config.var_aaa098b34258e63a)) {
    var_ae90396137ebe2fc.var_aaa098b34258e63a = config.var_aaa098b34258e63a;
  }

  if(config.var_3d62501f004303a7) {
    var_ae90396137ebe2fc.var_3d62501f004303a7 = config.var_3d62501f004303a7;
  }

  if(isDefined(config.var_d7139abbcb114054)) {
    var_ae90396137ebe2fc.var_d7139abbcb114054 = config.var_d7139abbcb114054;
  }

  if(config.health) {
    var_ae90396137ebe2fc.health = config.health;
  }

  if(isDefined(config.var_cdd74e6c6c15198)) {
    var_ae90396137ebe2fc.var_cdd74e6c6c15198 = config.var_cdd74e6c6c15198;
  }

  if(isDefined(config.var_ef64fba483440788)) {
    var_ae90396137ebe2fc.var_ef64fba483440788 = config.var_ef64fba483440788;
  }

  if(isDefined(config.var_9ac762f11a50692f)) {
    var_ae90396137ebe2fc.var_9ac762f11a50692f = config.var_9ac762f11a50692f;
  }

  if(isDefined(config.var_805f07d030ad594f)) {
    var_ae90396137ebe2fc.var_805f07d030ad594f = config.var_805f07d030ad594f;
  }
}

function function_e5e8ddf0aca9ebe0(site, var_b93327d6e72ffb79 = undefined) {
  groundorg = getgroundposition(site.origin, 1) + (0, 0, -9);
  heli = function_6e5ba89d06c3ef5d(groundorg, site);

  if(getdvarint(@ "hash_b9ee44cbdb5cbd6e", 1) == 1 && var_b93327d6e72ffb79 > 0) {
    heli vehicleshowonminimap(0);
    heli function_d2b8ee2e1275daaf(1);
    heli vehicle_teleport((0, 0, -1000), heli.angles);
    wait 1;
    heli hide();
  }

  if(!isDefined(heli)) {
    return;
  }

  heli.site = site;
  site.heli = heli;
  site.team = self.team;
  heli thread function_e274a56e4c8ad871(site, var_b93327d6e72ffb79);
  return heli;
}

#using_animtree("mp_vehicles_always_loaded");

function private function_85a6e0142f629bf6() {
  level.scr_anim["plunder_extract_heli"]["heli_in"] = % iw8_br_plunder_heli_in;
  level.scr_anim["plunder_extract_heli"]["heli_loop"] = % iw8_br_plunder_heli_loop;
  level.scr_anim["plunder_extract_heli"]["heli_out"] = % iw8_br_plunder_heli_out;
}

#using_animtree("script_model");

function private function_e89d3cb5d42275aa() {
  level.scr_animtree["plunder_extract_heli"] = #animtree;
  level.scr_anim["plunder_extract_heli"]["rope_in"] = % iw8_br_plunder_heli_rope_in;
  level.scr_anim["plunder_extract_heli"]["rope_loop"] = % iw8_br_plunder_heli_rope_loop;
  level.scr_anim["plunder_extract_heli"]["rope_out"] = % iw8_br_plunder_heli_rope_out;
  level.scr_anim["plunder_extract_heli"]["bag_in"] = % iw8_br_plunder_heli_bag_in;
  level.scr_anim["plunder_extract_heli"]["bag_loop"] = % iw8_br_plunder_heli_bag_loop;
  level.scr_anim["plunder_extract_heli"]["bag_out"] = % iw8_br_plunder_heli_bag_out;
}

function private function_3339cbd1cfaa93e5(site, var_9bfc3973acf74366, var_db18f8c567bc3349) {
  if(isDefined(site) && isDefined(site.flightyaw)) {
    return site.flightyaw;
  }

  var_5dcd37deb66bc6d3 = 10;
  contents = trace::create_contents(0, 1, 1, 1, 1, 0, 1, 1, 0);
  var_18397e93d9334888 = 0;
  yaw = 0;

  while(yaw < 360) {
    var_18397e93d9334888 += yaw;
    testangles = (0, var_18397e93d9334888, 0);
    approachstartpos = var_9bfc3973acf74366 - anglesToForward(testangles) * 20000;
    approachendpos = var_db18f8c567bc3349;
    approachtrace = trace::sphere_trace(approachstartpos, approachendpos, 100, undefined, contents, 1);

    if(approachtrace["fraction"] == 1) {
      if(isDefined(site)) {
        site.flightyaw = var_18397e93d9334888;
      }

      return var_18397e93d9334888;
    }

    if(yaw % 3 == 0) {
      waitframe();
    }

    yaw += var_5dcd37deb66bc6d3;
  }

  return var_18397e93d9334888;
}

function private function_6e5ba89d06c3ef5d(position, site) {
  config = level.var_35601369dcb3d272;
  extractgroundpos = position;
  var_9370b5c935fd8b21 = extractgroundpos + (0, 0, config.var_b0ef8efbbbbe4a6e ?? 2000);
  spawnposoffset = extractgroundpos + (0, 0, config.spawn_height ?? 8000);
  var_ce1eb256270347b7 = extractgroundpos + (0, 0, config.var_48b066e7fa4d72ca ?? 800);
  flightyaw = 0;
  flightangles = (0, 0, 0);
  flightyaw = function_3339cbd1cfaa93e5(site, spawnposoffset, var_9370b5c935fd8b21);
  flightangles = (0, flightyaw, 0);
  enterposition = spawnposoffset - anglesToForward(flightangles) * (config.var_aee8649643fd0558 ?? 20000);
  heli = function_2f131dfaeed72d8e(self.team, enterposition, var_9370b5c935fd8b21, var_ce1eb256270347b7, extractgroundpos);
  return heli;
}

function private function_79015fa3e25a9593() {
  self endon(#"death");
  self endon(#"hash_8c8d8512d8835926");
  level waittill(#"game_ended");
  thread heli_leave();
}

function private function_e274a56e4c8ad871(var_f86f567e81b7b547, var_b93327d6e72ffb79) {
  self endon(#"death");
  self endon(#"leaving");
  self.flytime = 25;
  thread function_79015fa3e25a9593();
  self.preventleave = 1;

  if(var_b93327d6e72ffb79 > 0) {
    wait var_b93327d6e72ffb79;

    if(getdvarint(@ "hash_b9ee44cbdb5cbd6e", 1) == 1) {
      self vehicleshowonminimap(1);
      self function_d2b8ee2e1275daaf(0);
      self show();
    }
  }

  function_45fcb5c8a7063293();
  self makeusable();

  if(var_f86f567e81b7b547.var_c2528ae64573b7a4) {
    var_f86f567e81b7b547[[var_f86f567e81b7b547.var_c2528ae64573b7a4]](var_f86f567e81b7b547.type, var_f86f567e81b7b547.var_7f332a185f67270d);
  }

  utility::waittill_any_timeout(level.var_35601369dcb3d272.var_9ac762f11a50692f ?? 60, "item_extraction_successful");
  self.preventleave = undefined;
  thread heli_leave();
}

function private heli_leave() {
  if(self.tryingtoleave || self.leaving) {
    return;
  }

  self endon(#"death");
  self notify(#"hash_8c8d8512d8835926");
  self.tryingtoleave = 1;
  var_f86f567e81b7b547 = self.site;

  if(isDefined(var_f86f567e81b7b547)) {
    if(var_f86f567e81b7b547.heli == self) {
      var_f86f567e81b7b547.heli = undefined;
      var_f86f567e81b7b547.team = undefined;
      var_f86f567e81b7b547 notify(#"hash_9c0cd27aba1401bb");
    }

    var_f86f567e81b7b547 thread function_4fa4257f14fe2811(self.site.type, self.site.var_7f332a185f67270d);
    self.site = undefined;
  }

  self.readytoleave = 1;
  self waittill(#"hash_8182ff35fd9e24b8");
  self notify(#"leaving");
  self.leaving = 1;
  self.tryingtoleave = undefined;
  animtime_out = getanimlength(level.scr_anim[self.animname]["heli_out"]);
  self.scenenode thread animation::anim_single_solo(self, "heli_out");
  self.ropenode thread animation::anim_single_solo(self.rope, "rope_out", "tag_origin");
  self.ropenode thread animation::anim_single_solo(self.crate, "bag_out", "tag_origin");
  thread function_596840781d36d28e(self, 2);
  wait animtime_out;
  self stoploopsound();
  self notify(#"heli_gone");
  function_8f589afa27f9e468();
}

function function_8f589afa27f9e468() {
  function_8a0c596232d6169d();
  vehicle_tracking::delete_vehicle(self);
}

function function_403c50a1735db98c(heli) {
  self hide();

  if(isDefined(heli)) {
    heli.crate = undefined;
  }

  waitframe();
  self delete();
}

function function_8a0c596232d6169d() {
  if(isDefined(self.rope)) {
    self.rope delete();
  }

  if(isDefined(self.crate)) {
    self.crate thread function_403c50a1735db98c(self);
  }

  if(isDefined(self.scenenode)) {
    self.scenenode delete();
  }

  if(isDefined(self.ropenode)) {
    self.ropenode delete();
  }
}

function function_596840781d36d28e(vehicle, sequence) {
  switch (sequence) {
    case 0:
      vehicle setscriptablepartstate("plunder_sfx", "heli_in");
      break;
    case 1:
      vehicle setscriptablepartstate("plunder_sfx", "heli_loop");
      break;
    case 2:
      vehicle setscriptablepartstate("plunder_sfx", "heli_out");
      break;
  }
}

function function_4fa4257f14fe2811(type, var_7f332a185f67270d) {
  if(self.var_d0a84259190947be) {
    self[[self.var_d0a84259190947be]](type, var_7f332a185f67270d);
  }

  wait level.var_35601369dcb3d272.var_805f07d030ad594f ?? 6;

  if(self.var_106bc96555268bdf) {
    self[[self.var_106bc96555268bdf]](type, var_7f332a185f67270d);
  }
}

function function_45fcb5c8a7063293() {
  self endon(#"death");
  thread function_596840781d36d28e(self, 0);
  animtime_in = getanimlength(level.scr_anim[self.animname]["heli_in"]);
  self.scenenode thread animation::anim_single_solo(self, "heli_in");
  self.ropenode thread animation::anim_single_solo(self.rope, "rope_in", "tag_origin");
  self.ropenode thread animation::anim_single_solo(self.crate, "bag_in", "tag_origin");
  wait animtime_in;
  thread function_215c4a6859106c30();
  thread function_e60cdf0672d9e42f();
  thread function_1fb18f3439cf92d0();
}

function function_215c4a6859106c30() {
  self endon(#"death");
  self.scenenode endon(#"death");
  animtime = getanimlength(level.scr_anim[self.animname]["heli_loop"]);

  while(true) {
    self.scenenode thread animation::anim_single_solo(self, "heli_loop");
    wait animtime;

    if(self.readytoleave && !self.preventleave) {
      self notify(#"hash_8182ff35fd9e24b8");
      break;
    }
  }
}

function function_e60cdf0672d9e42f() {
  self endon(#"death");
  animtime = getanimlength(level.scr_anim[self.animname]["rope_loop"]);

  while(true) {
    self.ropenode thread animation::anim_single_solo(self.rope, "rope_loop", "tag_origin");
    wait animtime;

    if(self.readytoleave) {
      break;
    }
  }
}

function function_1fb18f3439cf92d0() {
  self endon(#"death");
  animtime = getanimlength(level.scr_anim[self.animname]["bag_loop"]);

  while(true) {
    self.ropenode thread animation::anim_single_solo(self.crate, "bag_loop", "tag_origin");
    wait animtime;

    if(self.readytoleave) {
      break;
    }
  }
}

function private function_2f131dfaeed72d8e(team, enterpos, descendpos, hoverpos, extractgroundpos) {
  config = level.var_35601369dcb3d272;
  owner = undefined;
  flightangle = vectortoangles(descendpos * (1, 1, 0) - enterpos * (1, 1, 0));
  modelname = config.heli_model ?? "xcomp_veh_t10_mil_us_heli_medium_trans_mp_extraction_plunder";
  vehiclename = config.vehicle_name ?? "veh_cer_mil_heli_little_bird";
  groundposoffset = (126, 0, -20);
  groundposoffset = rotatevector(groundposoffset, flightangle);
  heli = vehicle_tracking::spawn_helicopter(owner, enterpos, flightangle, vehiclename, modelname);

  if(!isDefined(heli)) {
    return;
  }

  heli.speed = config.speed ?? 100;
  heli.accel = config.accel ?? 125;
  heli.health = config.health ?? 1000;
  heli.maxhealth = heli.health;
  heli.team = team;
  heli.owner = owner;
  heli.lifeid = 0;
  heli.flaresreservecount = config.var_cdd74e6c6c15198 ?? 1;
  heli.enterpos = enterpos;
  heli.descendpos = descendpos;
  heli.hoverpos = hoverpos;
  heli.extractgroundpos = extractgroundpos;
  heli.sceneangles = flightangle;
  heli.vehiclename = vehiclename;
  heli.animname = "plunder_extract_heli";
  heli setCanDamage(config.var_ef64fba483440788 ?? 0);
  heli setmaxpitchroll(config.max_pitch ?? 10, config.var_5de23f4e524f9752 ?? 25);
  heli vehicle_setspeed(heli.speed, heli.accel);
  heli sethoverparams(1, 1, 1);
  heli setturningability(config.var_e6fe15db301191a ?? 0.05);
  heli setyawspeed(config.var_b5d0e89f86da10d9 ?? 45, config.var_aaa098b34258e63a ?? 25, config.var_3d62501f004303a7 ?? 25, config.var_d7139abbcb114054 ?? 0.5);
  heli setotherent(owner);
  heli setvehicleteam(heli.team);
  heli setscriptablepartstate("engine", "on");
  heli setscriptablepartstate("infil_lights", "on");
  heli.scenenode = spawn("script_model", heli.extractgroundpos + groundposoffset);
  heli.scenenode.angles = heli.sceneangles;
  heli.scenenode setModel("tag_origin");
  heli.scenenode animation::anim_first_frame_solo(heli, "heli_in");
  function_a9d72ad5fd20ff11(heli);
  return heli;
}

function private function_a9d72ad5fd20ff11(heli) {
  config = level.var_35601369dcb3d272;
  ropenode = spawn("script_model", (0, 0, 0));
  ropenode setModel("tag_origin");
  ropenode linkTo(heli, "origin_animate_jnt", (-142.719, 0, 22.931), (0, 0, 0));
  rope = spawn("script_model", (0, 0, 0));
  rope setModel(config.var_466f0786618dad60 ?? "misc_rapelling_rope_01_fiber_br");
  rope linkTo(ropenode, "tag_origin");
  rope.animname = heli.animname;
  rope animation::setanimtree();
  ropenode animation::anim_first_frame_solo(rope, "rope_in", "tag_origin");
  crate = spawn("script_model", (0, 0, 0));
  crate setModel(config.var_8a837c2360f1b516 ?? "br_plunder2_extraction_delivery_bag");
  crate linkTo(ropenode, "tag_origin");
  crate.animname = heli.animname;
  crate animation::setanimtree();
  ropenode animation::anim_first_frame_solo(crate, "bag_in", "tag_origin");
  heli.rope = rope;
  heli.crate = crate;
  heli.ropenode = ropenode;
}