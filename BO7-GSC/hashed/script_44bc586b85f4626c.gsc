/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_44bc586b85f4626c.gsc
**********************************************/

#using script_1284b3cfbb3c5dff;
#using script_169d47bdecd29782;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\puzzles\signal_detected.gsc;
#using scripts\mp\interaction.gsc;
#using script_2a9058c1321cd25d;
#using scripts\mp\killstreaks\ground_drone_unit_mp.gsc;
#using script_4fa7e9e11630166c;
#using script_53c2c322b3861114;
#using script_60cd1c57e94be8d7;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\ai\ai_spawn_director;
#using scripts\common\callbacks;
#using scripts\common\math;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\ai_behavior;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\objidpoolmanager;
#using scripts\ob\activities\ob_activity_definition_utils;
#using scripts\ob\ob_interactions_util;
#using scripts\ob\ob_soldier_util;

#namespace namespace_cf136834c00d8aca;

function private autoexec __init__system__() {
  system::register(#"hash_ca84fa980cf94a7f", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_CRASH_SITES", &function_81af6315a8a4e0c2);
}

function function_81af6315a8a4e0c2() {
  activity_common::function_944074f3079c1d4e("REV_OB_CRASH_SITES", 0, &function_4bc378d04ce62e0c);
  activity_common::function_944074f3079c1d4e("REV_OB_CRASH_SITES", 1, &function_def250a5ceb654c);
  activity_common::function_944074f3079c1d4e("REV_OB_CRASH_SITES", 2, &function_4538a4146da19608);
  activity_common::function_944074f3079c1d4e("REV_OB_CRASH_SITES", 3, &function_9e0e140aba771743);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &function_156b36e77af03dcf, "REV_OB_CRASH_SITES");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_a0dfbfb33c31b5a, "REV_OB_CRASH_SITES");
  activity_common::function_2dd4f07fa5c3e911("PlayerEnteredAwarenessZone", &function_51bd85635fe3e31c, "REV_OB_CRASH_SITES");
  utility::registersharedfunc("ob_crash_site_black_box", #"hack", &function_89c19f1f3ca5803c);
  scriptable::scriptable_addusedcallbackbypart("crash_sites_blackbox", &function_c2e57268652c4dcc);
}

function function_4bc378d04ce62e0c(var_2e469e2ca7ba40b9 = 0, var_41e1b59c986d6905 = 1) {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_87ee818ee1ffc11e = utility::getStruct(self.varianttag, "targetname");
  self.var_636c6f3137e2110c = utility::getStruct(self.var_87ee818ee1ffc11e.target, "targetname");
  self.var_186e1a98e3f75769 = utility::getStruct(self.var_636c6f3137e2110c.target, "targetname");
  assert(isDefined(self.var_87ee818ee1ffc11e) && isDefined(self.var_636c6f3137e2110c) && isDefined(self.var_186e1a98e3f75769), "<dev string:x24>" + activity_instance.varianttag + "<dev string:x58>");
  self.var_cdc0e4d6d9288be8 = self.var_186e1a98e3f75769.radius;
  script_structs = utility::getStructArray(self.var_186e1a98e3f75769.target, "targetname");

  foreach(struct in script_structs) {
    if(struct.script_noteworthy == "black_box") {
      self.var_592dc8a2007f64fd = struct;
    }
  }

  if(!isDefined(self.difficulty_region)) {
    self.difficulty_region = region_difficulty_manager::function_e95a73996d4d3229(self.var_592dc8a2007f64fd.origin);
  }

  self.var_c61a2284c5526ca0 = 120;

  self.var_2e469e2ca7ba40b9 = var_2e469e2ca7ba40b9;
  self.var_41e1b59c986d6905 = var_41e1b59c986d6905;

  if(self.var_2e469e2ca7ba40b9 == 0) {
    activity_instance_common::function_46135a69bddfec2c(self);
  }
}

function function_2a8f4e7c0e61486() {
  return self.var_2e469e2ca7ba40b9 == 1;
}

function function_245cd68471b30a68(origin, angles) {
  var_b1b6dfe35fc16b0a = getdvarint(@ "hash_e29fa96e88baf457", 0);
  planemodel = var_b1b6dfe35fc16b0a ? % "hash_7f5154211f44751b" : % "xcomp_veh_sat_ob_activity_crash_site_mil_air_uav_gear_up";
  plane = namespace_10644456bd81b45c::function_3d53a3c4bd631ec3("script_model", origin);
  plane setModel(planemodel);
  plane.angles = angles;
  self.plane = plane;
  plane setscriptablepartstate(#"hash_c62470ae8c9fe1d0", #"on");

  if(var_b1b6dfe35fc16b0a == 1) {
    self.var_b1b6dfe35fc16b0a = 1;
    plane setscriptablepartstate(#"bodyfx_intro", #"on");
    plane setscriptablepartstate(#"objective", #"hash_c2a95b9a6a1a9528", 0);
    plane setscriptablepartstate(#"contrails", #"on", 0);
  }

  return plane;
}

function function_313c478a8827aa4() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_dc3be236543f1358 = self.var_87ee818ee1ffc11e.origin[2];
  var_5de21a10a873b53b = 15000;
  var_920fd855d8e69eec = (self.var_186e1a98e3f75769.origin[0], self.var_186e1a98e3f75769.origin[1], var_dc3be236543f1358);
  spawn_origin = var_920fd855d8e69eec + (var_5de21a10a873b53b * cos(0), var_5de21a10a873b53b * sin(0), 0);
  plane = function_245cd68471b30a68(spawn_origin, (0, 0, 0));
  plane.var_5de21a10a873b53b = var_5de21a10a873b53b;
  plane.var_920fd855d8e69eec = var_920fd855d8e69eec;
  plane function_46041bb0bf28df91();
}

function function_733a5fb72fe42b61() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(self.var_186e1a98e3f75769.script_noteworthy != "fixed_path") {
    function_b38782647b7eaddc();
  }

  var_e0ae6bd438beff3d = getdvarint(@ "hash_ebc816184b9b695a", 0);
  var_c90ab5351dd6ffe7 = getdvarint(@ "hash_fcdb122301842b74", 0);

  if(var_e0ae6bd438beff3d) {
    level.players[0] setOrigin(self.var_87ee818ee1ffc11e.origin);
    level.players[0] setplayerangles(self.var_87ee818ee1ffc11e.angles);
  }

  if(var_c90ab5351dd6ffe7) {
    return;
  }

  plane = function_245cd68471b30a68(self.var_87ee818ee1ffc11e.origin, self.var_87ee818ee1ffc11e.angles);
  distance = distance(self.var_87ee818ee1ffc11e.origin, self.var_636c6f3137e2110c.origin);
  duration = distance / 3000;
  plane moveTo(self.var_636c6f3137e2110c.origin, duration);
  plane rotateTo(self.var_636c6f3137e2110c.angles, duration * 0.2);
  thread function_6ec6ac8061dcdb07(duration);
  wait duration;
}

function function_def250a5ceb654c() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  thread function_7bc15dd9350dfc4f();

  if(self.var_2e469e2ca7ba40b9 == 1) {
    function_313c478a8827aa4();
    function_79aea9a0cbc826d0();
  } else {
    function_733a5fb72fe42b61();
    function_79aea9a0cbc826d0();
  }

  function_be4d3121add8c54a();
  function_5759e71418be3744();
  thread spawn_reinforcements();
  wait 2;
  function_b4ea7ee304cc917();
}

function function_4538a4146da19608(activity_succeeded) {}

function function_9e0e140aba771743() {
  if(isDefined(self.plane)) {
    self.plane delete();
  }

  if(isDefined(self.var_412186bac78091ce)) {
    namespace_b5d6686c7416637::function_3604220db3a0a0cf(self.var_412186bac78091ce);
    namespace_20068dc888f24d36::function_efed3b94b1f93a();
  }

  if(isDefined(self.black_box)) {
    self.black_box delete();
  }

  if(isDefined(self.trigger)) {
    self.trigger = undefined;
  }

  foreach(point in self.var_d49ec2b8b02cd81a) {
    point.activated = undefined;
  }

  if(isDefined(self.var_8fa5d7b8e1641aad)) {
    self.var_8fa5d7b8e1641aad delete();
  }

  if(isDefined(self.var_5aef5707d9872179)) {
    self.var_5aef5707d9872179 kill();
  }

  function_ba2dcb594e62fac1();
  namespace_d7fa4530141146a5::function_501e44ea1cb9219d(function_31b8fcb24e3c7369());
}

function function_ba2dcb594e62fac1() {
  if(isDefined(self.radio_data)) {
    if(isDefined(self.radio_data.volume)) {
      self.radio_data.volume notify(#"exit");
      self.radio_data.volume.radio_data = undefined;
      self.radio_data.volume = undefined;
    }

    foreach(player in level.players) {
      if(player.radio_signal.active_entity == self.radio_data.entitynum) {
        player signal_detected::function_3e1bbc677e7c0c3d();
      }
    }

    self.radio_data = undefined;
  }
}

function function_156b36e77af03dcf(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
  capturetime = self.var_c61a2284c5526ca0 ?? 120;
  var_29047ddb8e61612d = self.progress ?? 0;
  progress = var_29047ddb8e61612d / capturetime;
  namespace_4a69edc3725e741::function_f23bdcfc447427ae(player_list, int(round(progress * 100)), 100);
  var_386bb960de9c1578 = activity_instance_common::function_a45920af4495e9f(self);

  if(var_386bb960de9c1578.var_d9274cd4b9b9a361) {
    namespace_9085ae059032a84f::function_4978eb24baa84155(self);
  }
}

function function_a0dfbfb33c31b5a(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(!isDefined(self.progress)) {
    return;
  }

  if(activity_instance_common::getactivitystate(self) == "Ended") {
    return;
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5("wcacrashsitefail", player_list);
}

function function_51bd85635fe3e31c(relevantinfostruct) {
  player_list = relevantinfostruct.playerlist;
  thread function_3da9adadb5a4d418(player_list);
}

function function_79aea9a0cbc826d0() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_e0ae6bd438beff3d = getdvarint(@ "hash_ebc816184b9b695a", 0);
  plane = self.plane;

  if(self.var_b1b6dfe35fc16b0a == 1) {
    plane setscriptablepartstate(#"engine_blowout", #"on");
    plane setscriptablepartstate(#"body_damage_heavy", #"on");
    plane setscriptablepartstate(#"fake_flares_2", #"on");
    plane setscriptablepartstate(#"hash_996e576d3d446910", #"on", 0);
  } else {
    plane setscriptablepartstate(#"body_damage_heavy", #"on");
    plane setscriptablepartstate(#"explode", #"hash_e8582cbf1cdf952d");
  }

  plane.var_88409ad853fcb4b1 = 1;
  calloutmarkerping::function_6052d1ed5729bcfc(plane);
  var_e1a7544e4b843749 = undefined;

  if(function_4c8ba964fb4a12dd()) {
    var_e1a7544e4b843749 = self.playerparticipants;
  } else {
    var_e1a7544e4b843749 = spatial_zone_container::function_84f653d797112085(self, "Awareness_Zone");
  }

  thread function_3da9adadb5a4d418(var_e1a7544e4b843749, 0.5);

  if(self.var_2e469e2ca7ba40b9 == 1) {
    plane setscriptablepartstate(#"hash_c62470ae8c9fe1d0", #"hash_676c7ce9a62b4834");
    var_6307f3135fb43d7a = getplayersinradius(self.var_186e1a98e3f75769.origin, self.var_cdc0e4d6d9288be8 ?? 5000);

    foreach(player in var_6307f3135fb43d7a) {
      player earthquakeforplayer(0.25, 1, player.origin, 100);
    }

    plane function_c6c1cc860efc0dc4();
    var_21deb31b700c05c3 = getplayersinradius(self.var_186e1a98e3f75769.origin, 1500);

    foreach(player in var_21deb31b700c05c3) {
      if(utility::within_fov(player getEye(), player getplayerangles(), self.var_186e1a98e3f75769.origin, 0.34202)) {
        pbgpostfxbundlestart(player, %"sat_ob_activity_crash_site_blast_whiteout");
      }
    }

    if(function_4c8ba964fb4a12dd()) {
      thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcpveheistcrashsitelocation", undefined, undefined, 1);
    }
  } else {
    plane setscriptablepartstate(#"hash_c62470ae8c9fe1d0", #"hash_ee7f93ad45ca04b9");
    distance = distance(self.var_636c6f3137e2110c.origin, self.var_186e1a98e3f75769.origin);
    duration = min(distance / 6000, 4);
    thread function_b4bead755a593f4d(duration);
    plane moveTo(self.var_186e1a98e3f75769.origin, duration);
    plane rotateTo(self.var_186e1a98e3f75769.angles, duration * 0.2);
    plane thread function_aa974090546edf9f(duration * 0.2);
    plane waittill(#"movedone");
  }

  self notify(#"plane_crashed");
  radiusdamage(self.var_186e1a98e3f75769.origin, 1000, 150, 100, plane, "MOD_TRIGGER_HURT");
  plane setscriptablepartstate(#"explode", #"hash_801b0db391b4635e");
  plane setscriptablepartstate(#"hash_c62470ae8c9fe1d0", #"off");
  earthquake(0.7, 3, self.var_186e1a98e3f75769.origin, 20000);
  self.var_84f2e30d5ec9e9ce = plane.var_d26c6dba74c8a179;
  self.var_90f46749b6388acb = arrayremoveduplicates(arraycombine(self.var_90f46749b6388acb, self.var_84f2e30d5ec9e9ce));
  plane utility::delaycall(0.5, &delete);
  self.plane = undefined;

  if(var_e0ae6bd438beff3d) {
    wait 1;
    activity_instance_common::endactivity(self, 1);
  }
}

function function_46041bb0bf28df91() {
  plane = self;
  plane.pitch = 0;
  plane.yaw = 90;
  plane.roll = -30;
  plane.angles = (plane.pitch, plane.yaw, plane.roll);
  delta_time = level.framedurationseconds * 2;
  var_99a979d9340fd300 = 0;
  plane.var_7312079fd1262be9 = 10;
  plane.theta = 0;

  while(true) {
    var_99a979d9340fd300++;
    time_passed = delta_time * var_99a979d9340fd300;
    plane.theta = plane.var_7312079fd1262be9 * time_passed;
    x = plane.var_5de21a10a873b53b * cos(plane.theta);
    y = plane.var_5de21a10a873b53b * sin(plane.theta);
    new_pos = plane.var_920fd855d8e69eec + (x, y, 0);
    angle = vectortoangles(new_pos - plane.origin);
    plane moveTo(new_pos, delta_time);
    plane.pitch = angle[0];
    plane.yaw = angle[1];
    plane rotateTo((plane.pitch, plane.yaw, plane.roll), delta_time);
    end_time = gettime() + delta_time * 1000;
    wait delta_time;

    if(getdvarint(@ "hash_d254ff16db6eb758", 0)) {
      debugstar(plane.origin, (0, 1, 0), 1000, "<dev string:x5b>", 1);
    }

    if(plane utility::ent_flag("plane_begin_crash")) {
      if(distance(plane.origin, new_pos) > 100) {
        waitframe();
      }

      if(getdvarint(@ "hash_d254ff16db6eb758", 0)) {
        debugstar(plane.origin, (1, 0, 0), 1000, "<dev string:x5c>", 1);
        debugstar(new_pos, (0, 1, 0), 1000, "<dev string:x66>" + distance(new_pos, plane.origin), 1);
      }

      break;
    }
  }
}

function function_c6c1cc860efc0dc4() {
  plane = self;
  var_6742ddc637543391 = -150;
  gravity = getdvarfloat(@ "bg_gravity", 800) + var_6742ddc637543391;
  var_b6edcb4eab2f8687 = plane.var_920fd855d8e69eec[2] - utility::groundpos(plane.var_920fd855d8e69eec)[2];
  var_2eba1be0e1d69cf5 = sqrt(2 * var_b6edcb4eab2f8687 / gravity);
  var_1c7d502ae837b7dd = plane.var_5de21a10a873b53b / var_2eba1be0e1d69cf5;
  delta_time = 0.1;
  var_99a979d9340fd300 = 0;
  var_693c87cca85155ce = 3;
  var_65ac1bcce9f79189 = 0;
  var_1716966c7c41ed6c = 23;
  var_83429cdc956d809f = 0.5;

  while(true) {
    var_99a979d9340fd300++;
    time_passed = delta_time * var_99a979d9340fd300;

    if(time_passed > var_2eba1be0e1d69cf5) {
      break;
    }

    var_3808b5c9448edb78 = math::lerp(plane.var_7312079fd1262be9, var_1716966c7c41ed6c, min(1, time_passed / var_83429cdc956d809f));
    plane.theta += var_3808b5c9448edb78 * delta_time;
    var_65ac1bcce9f79189 += var_693c87cca85155ce;
    var_65ac1bcce9f79189 %= 360;
    r1 = plane.var_5de21a10a873b53b - var_1c7d502ae837b7dd * time_passed;
    x = r1 * cos(plane.theta);
    y = r1 * sin(plane.theta);
    h = -0.5 * gravity * squared(time_passed);
    new_pos = plane.var_920fd855d8e69eec + (x, y, h);
    angle = vectortoangles(new_pos - plane.origin);
    plane.pitch = angle[0];
    plane.yaw = angle[1];

    if(getdvarint(@ "hash_d254ff16db6eb758", 0)) {
      debugstar(new_pos, (1, 0, 0), 1000, r1 + "<dev string:x7e>" + h + "<dev string:x82>" + var_3808b5c9448edb78, 1);
    }

    plane rotateTo((plane.pitch, plane.yaw, plane.roll - var_65ac1bcce9f79189), delta_time);
    plane moveTo(new_pos, delta_time);
    wait delta_time;
  }
}

function function_b38782647b7eaddc() {
  anchor = spatial_zone_container::function_84f653d797112085(self, "Awareness_Zone")[0];

  if(!isDefined(anchor)) {
    anchor = spawnStruct();
    anchor.origin = self.var_186e1a98e3f75769.origin;
    anchor.angles = (0, 0, 0);
  }

  assert(-1);
  var_7419d2c182220bc1 = randomintrange(-30, 30);
  var_afcf7e88000dbeb9 = self.var_186e1a98e3f75769.origin + anglesToForward((0, anchor.angles[1] + var_7419d2c182220bc1, 0)) * 25000;
  start_origin = (var_afcf7e88000dbeb9[0], var_afcf7e88000dbeb9[1], 10000);
  start_angles = (0, vectortoangles(self.var_186e1a98e3f75769.origin - start_origin)[1], 0);
  var_89ffd627b0cd9dcc = distance2d(self.var_186e1a98e3f75769.origin, start_origin);
  var_5b2693de1d489ab = start_origin + anglesToForward(start_angles) * var_89ffd627b0cd9dcc * 0.4;
  var_94e91e62bb7d9007 = (var_5b2693de1d489ab[0], var_5b2693de1d489ab[1], 10000);
  var_b8be8c592178a5c9 = start_angles;

  if(getdvarint(@ "hash_b283d8c785bb02ba", 0) && getdvarint(@ "hash_ebc816184b9b695a", 0)) {
    var_a37967259ad12f3 = function_66a6fbfd1bd854c5(start_origin, var_94e91e62bb7d9007, start_angles, var_b8be8c592178a5c9, self.var_186e1a98e3f75769.origin);
  }

  var_7313b209b4e55a0a = trace::ray_trace(start_origin, var_94e91e62bb7d9007);
  var_7313b109b4e557d7 = trace::ray_trace(var_94e91e62bb7d9007, self.var_186e1a98e3f75769.origin);

  if(getdvarint(@ "hash_ebc816184b9b695a", 0)) {
    thread function_65f4880edbc34f57(start_origin, var_94e91e62bb7d9007, self.var_186e1a98e3f75769.origin, var_7313b209b4e55a0a, var_7313b109b4e557d7, anchor);
  }

  if(var_7313b209b4e55a0a["hittype"] != "hittype_none" || var_7313b109b4e557d7["hittype"] != "hittype_none") {
    iprintlnbold("Something is stucking on the path of crash site, fall back to default route! ");
    return;
  }

  self.var_87ee818ee1ffc11e = spawnStruct();
  self.var_87ee818ee1ffc11e.origin = start_origin;
  self.var_87ee818ee1ffc11e.angles = start_angles;
  self.var_636c6f3137e2110c = spawnStruct();
  self.var_636c6f3137e2110c.origin = var_94e91e62bb7d9007;
  self.var_636c6f3137e2110c.angles = var_b8be8c592178a5c9;
  self.var_186e1a98e3f75769.angles = vectortoangles(self.var_186e1a98e3f75769.origin - self.var_636c6f3137e2110c.origin);
}

function function_b4bead755a593f4d(duration) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_6307f3135fb43d7a = spatial_zone_container::function_84f653d797112085(self, "Awareness_Zone");

  foreach(player in var_6307f3135fb43d7a) {
    player earthquakeforplayer(0.25, 1, player.origin, 100);
  }

  if(duration > 0.3) {
    wait duration - 0.3;
  }

  var_21deb31b700c05c3 = getplayersinradius(self.var_186e1a98e3f75769.origin, 1500);

  foreach(player in var_21deb31b700c05c3) {
    if(utility::within_fov(player getEye(), player getplayerangles(), self.var_186e1a98e3f75769.origin, 0.34202)) {
      pbgpostfxbundlestart(player, %"sat_ob_activity_crash_site_blast_whiteout");
    }
  }

  thread namespace_20068dc888f24d36::function_894ac80e038636c5("wcacrashsitebriefcrash", var_6307f3135fb43d7a, undefined, 2);
}

function function_6ec6ac8061dcdb07(duration) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_f009247611af2ae3 = namespace_20068dc888f24d36::function_665586d27729aa6c("wcacrashsitebrief" + "_karma");
  var_1509ad545aacc7a9 = namespace_20068dc888f24d36::function_665586d27729aa6c("wcacrashsitebrief" + "_marshall");
  var_30f857742d7d5a97 = max(var_f009247611af2ae3, var_1509ad545aacc7a9);
  wait_time = duration - var_30f857742d7d5a97;

  if(wait_time > 0) {
    wait wait_time;
  }

  var_6307f3135fb43d7a = spatial_zone_container::function_84f653d797112085(self, "Awareness_Zone");
  namespace_20068dc888f24d36::function_894ac80e038636c5("wcacrashsitebrief", var_6307f3135fb43d7a);
}

function function_aa974090546edf9f(delay) {
  self endon(#"movedone");
  wait delay;

  while(true) {
    self rotateroll(360, 5);
    wait 5;
  }
}

function function_be4d3121add8c54a() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");

  if(!isDefined(self.var_412186bac78091ce)) {
    self.var_412186bac78091ce = [];
  }

  var_7d61048eb831bd93 = "cover_" + self.varianttag;

  if(activity_instance_common::getactivitytype(self) == "REV_OB_HEIST") {
    var_7d61048eb831bd93 = "cover_" + self.var_77dc5b8c6d44554d;
  }

  self.var_412186bac78091ce = namespace_b5d6686c7416637::function_a315cc5d1dee425a(var_7d61048eb831bd93);

  while(true) {
    var_da239ba8862f0d74 = 0;

    foreach(cover in self.var_412186bac78091ce) {
      if(!isDefined(cover.scriptables)) {
        continue;
      }

      var_da239ba8862f0d74++;
    }

    if(var_da239ba8862f0d74 == self.var_412186bac78091ce.size) {
      break;
    }

    waitframe();
  }

  foreach(cover in self.var_412186bac78091ce) {
    foreach(scriptable in cover.scriptables) {
      if(scriptable getscriptablehaspart(#"vfx")) {
        scriptable setscriptablepartstate(#"vfx", #"on");
      }
    }
  }
}

function function_5759e71418be3744() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(isDefined(self.var_412186bac78091ce)) {
    var_d1d1668ec4f5b4b5 = undefined;

    if(activity_instance_common::getactivitytype(self) == "REV_OB_HEIST") {
      var_d1d1668ec4f5b4b5 = "covernode_" + self.var_77dc5b8c6d44554d;
    }

    namespace_20068dc888f24d36::function_32cfd42b1e17145d(var_d1d1668ec4f5b4b5);
  }
}

function function_b4ea7ee304cc917() {
  self.black_box = namespace_10644456bd81b45c::function_3d53a3c4bd631ec3("script_model", self.var_592dc8a2007f64fd.origin);
  self.black_box setModel(%"sat_machinery_black_box_flight_recorder_hackable");
  self.black_box.angles = self.var_592dc8a2007f64fd.angles;
  var_caca6cfe74373433 = self.black_box getlinkedscriptableinstance();
  var_caca6cfe74373433 interaction::function_316e9b54139e4683(&function_9de9eface79d799e);
  self.black_box.activity_instance = self;
  self.black_box utility::callsharedfunc(#"gametype", #"hash_cbc683d4d23144e5", "ob_crash_site_black_box");

  if(!function_4c8ba964fb4a12dd()) {
    function_344620f30a10644d("ob_crash_site_marker", 0, 0);
    var_69d5f874185e2a53 = function_43b5ed5a14a56573(#"hash_44b3eaaef88d4051", %"hovercard:hovercard_sat_ob_crash_site_objective_marker");
    objidpoolmanager::function_1a27e9b999215f16(self.objidnum, var_69d5f874185e2a53);
    objidpoolmanager::update_objective_position(function_31b8fcb24e3c7369(), self.var_186e1a98e3f75769.origin);
    objidpoolmanager::update_objective_state(function_31b8fcb24e3c7369(), "active");
  }

  thread function_f9158ce149316d54();
  self.var_d49ec2b8b02cd81a = [];
  self.var_38a22c7b7739564b = [];
  var_9f14ca47182a244a = utility::getStructArray(self.var_592dc8a2007f64fd.target, "targetname");

  foreach(struct in var_9f14ca47182a244a) {
    if(struct.script_noteworthy == "agent_rally_point") {
      self.var_d49ec2b8b02cd81a[self.var_d49ec2b8b02cd81a.size] = struct;
      continue;
    }

    if(struct.script_noteworthy == "dawg_spawn") {
      self.var_38a22c7b7739564b[self.var_38a22c7b7739564b.size] = struct;
    }
  }

  if(self.var_38a22c7b7739564b.size == 0) {
    self.var_38a22c7b7739564b[self.var_38a22c7b7739564b.size] = self.var_d49ec2b8b02cd81a[0];
  }

  self.trigger = getnoentvolumearray(self.var_592dc8a2007f64fd.target, #targetname)[0];
  assert(isDefined(self.trigger), "<dev string:x86>" + "<dev string:xaf>");
  self.var_f740f38664dfa9fe = self.trigger.struct.radius ?? 250;
  thread function_8d5c99c522d880d2();
  var_286e7d6a5be684cd = undefined;

  if(function_4c8ba964fb4a12dd()) {
    var_286e7d6a5be684cd = self.playerparticipants;
  }

  self.radio_data = {
    #totaldistance: self.trigger.struct.radius ?? 0, #var_286e7d6a5be684cd: var_286e7d6a5be684cd, #paramname: "crash_site", #var_ad70c81d92acf52a: 1, #y_pos: 80, #x_pos: 0, #entitynum: self.black_box getentitynumber(), #registered_players: [], #volume: self.trigger
  };
  self.trigger.radio_data = self.radio_data;
  self.trigger thread signal_detected::function_8a1ab9c1bb59bbd3();
  waitframe();

  foreach(player in self.var_84f2e30d5ec9e9ce) {
    player calloutmarkerping::function_5d7b7302e94b97c2(function_31b8fcb24e3c7369(), self.var_186e1a98e3f75769.origin);
  }
}

function function_f9158ce149316d54() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_d7c3b5a96a7ecbe0 = [];
  var_e70fca0ab3f0d97 = [];

  while(true) {
    if(isDefined(self.progress)) {
      break;
    }

    if(function_4c8ba964fb4a12dd()) {
      var_6e07acb54f362252 = [];

      foreach(player in self.playerparticipants) {
        if(distancesquared(player.origin, self.var_186e1a98e3f75769.origin) <= squared(2000) && !arraycontains(var_d7c3b5a96a7ecbe0, player)) {
          var_6e07acb54f362252[var_6e07acb54f362252.size] = player;
        }
      }
    } else {
      var_6e07acb54f362252 = getplayersinradius(self.var_186e1a98e3f75769.origin, 2000, undefined, undefined, var_d7c3b5a96a7ecbe0);
    }

    if(var_6e07acb54f362252.size) {
      var_ed282d3fb64379d8 = (0, 0, 0);

      if(function_4c8ba964fb4a12dd()) {
        objidpoolmanager::function_b525bee82d7796da(function_31b8fcb24e3c7369(), &"sat_ob_activities/objective_black_box");
        var_ed282d3fb64379d8 = (0, 0, 35);
      }

      objidpoolmanager::update_objective_position(function_31b8fcb24e3c7369(), self.black_box.origin + var_ed282d3fb64379d8);
    }

    foreach(player in var_6e07acb54f362252) {
      var_d7c3b5a96a7ecbe0[var_d7c3b5a96a7ecbe0.size] = player;
    }

    foreach(player in var_d7c3b5a96a7ecbe0) {
      if(arraycontains(var_e70fca0ab3f0d97, player)) {
        continue;
      }

      if(distance2dsquared(player.origin, self.black_box.origin) <= 62500 && utility::within_fov(player.origin, player.angles, self.black_box.origin, 0.819152)) {
        namespace_20068dc888f24d36::function_894ac80e038636c5("wcacrashsitehack", [player]);
        var_e70fca0ab3f0d97[var_e70fca0ab3f0d97.size] = player;
      }
    }

    wait 0.2;
  }
}

function function_89c19f1f3ca5803c(var_e47a9edb8bd5d971, attacker) {
  function_4bdc2558b452a43c(attacker);
}

function function_c2e57268652c4dcc(instance, part, state, player, bautouse, usestring) {
  instance thread function_813f95ba9eadc03a(player);
}

function private function_813f95ba9eadc03a(player) {
  if(!is_valid_player(player)) {
    return;
  }

  if(self.var_1674515c4a4c0655.size) {
    return;
  }

  var_fab006cdb4f6e516 = ob_interactions_util::function_c7b5806740384a61("earpiece_press_sat_ob", player, 5, self, 1, 1, 1, -1, "ClinkInteractions");

  if(!player || !self) {
    return;
  }

  if(var_fab006cdb4f6e516) {
    self.entity function_4bdc2558b452a43c(player);
  }
}

function function_4bdc2558b452a43c(player) {
  utility::callsharedfunc(#"gametype", #"hash_6e7ad51030328c8e");
  self setscriptablepartstate(#"crash_sites_blackbox", #"hash_892c8fbb6e95d8aa");

  if(!function_4c8ba964fb4a12dd()) {
    activity_participation::function_bc67362dace4370c(self.activity_instance, player, "PlayerJoinedInteract");
  }

  foreach(cover in self.activity_instance.var_412186bac78091ce) {
    foreach(scriptable in cover.scriptables) {
      if(scriptable getscriptablehaspart(#"vfx")) {
        scriptable setscriptablepartstate(#"vfx", #"off");
      }
    }
  }

  self.activity_instance.trigger thread signal_detected::function_2a42495ec4a0ee34();
  self.activity_instance function_b6f424b8718a681a(player);
}

function function_9de9eface79d799e(usable, player) {
  if(!is_valid_player(player)) {
    return {
      #string: &"", #type: "HINT_NOBUTTON"};
  }

  if(usable.var_1674515c4a4c0655.size) {
    if(arraycontains(usable.var_1674515c4a4c0655, player)) {
      return {
        #string: &"", #type: "HINT_NOICON"};
    } else {
      return {
        #string: &"sat_ob_activities/interaction_hacking_in_progress", #type: "HINT_NOBUTTON"};
    }

    return;
  }

  return {
    #string: &"sat_ob_activities/activity_black_box_decrypt", #type: "HINT_NOICON"};
}

function spawn_reinforcements() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(getdvarint(@ "hash_ebc816184b9b695a", 0)) {
    return;
  }

  while(!isDefined(self.progress)) {
    wait 0.2;
  }

  for(i = 0; i < self.var_d49ec2b8b02cd81a.size; i++) {
    self.var_d49ec2b8b02cd81a[i].index = i;
    encounterid = function_6564b9cdaa4b3891(self.var_d49ec2b8b02cd81a[i], i);
    thread function_5e079998ffbff4c9(encounterid);
  }

  while(true) {
    wait 0.2;

    foreach(point in self.var_d49ec2b8b02cd81a) {
      if(!point.var_19e17d0d772faec9) {}
    }

    wait 1;
    break;
  }

  thread function_bb9fc1f2e59dc6a6();
}

function function_bb9fc1f2e59dc6a6() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_9bf264b4d485a79e = 0;

  while(true) {
    wait 0.2;

    if(self.var_806246e93a8ce20e == 1) {
      continue;
    }

    if(self.var_9bf264b4d485a79e == 0) {
      self.var_9bf264b4d485a79e = 1;
      function_45fd3640c03678ad(1);

      iprintlnbold("<dev string:xdc>");

      continue;
    }

    if(self.var_9bf264b4d485a79e == 1 && self.progress / self.var_c61a2284c5526ca0 >= 0.25) {
      self.var_9bf264b4d485a79e = 2;
      function_45fd3640c03678ad(2);

      iprintlnbold("<dev string:x112>");

      continue;
    }

    if(self.var_9bf264b4d485a79e == 2 && self.progress / self.var_c61a2284c5526ca0 >= 0.66) {
      self.var_9bf264b4d485a79e = 3;
      function_45fd3640c03678ad(3);

      iprintlnbold("<dev string:x149>");

      if(self.difficulty_region != "difficulty_easy") {
        thread spawn_dawg();
      }
    }
  }
}

function function_45fd3640c03678ad(var_5c59b6a58265a50b) {
  assert(var_5c59b6a58265a50b >= 0);
  var_31b51be5910b3b05 = undefined;
  pool = [];
  var_73e6d3794fb3d05c = [];

  foreach(point in self.var_d49ec2b8b02cd81a) {
    if(!point.activated) {
      pool[pool.size] = point;
      continue;
    }

    var_73e6d3794fb3d05c[var_73e6d3794fb3d05c.size] = point;
  }

  if(pool.size < var_5c59b6a58265a50b) {
    var_73e6d3794fb3d05c = utility::array_randomize(var_73e6d3794fb3d05c);

    foreach(point in var_73e6d3794fb3d05c) {
      if(pool.size >= var_5c59b6a58265a50b) {
        break;
      }

      pool[pool.size] = point;
    }
  } else if(pool.size > var_5c59b6a58265a50b) {
    pool = utility::array_slice_random(pool, pool.size - var_5c59b6a58265a50b);
  }

  var_1e82e623844ee048 = "wcacrashsiterein";
  var_fdfa1260c5621977 = 0;

  foreach(point in pool) {
    point.activated = 1;
    self notify("call_reinforcements_" + point.index);

    if(point.script_label == "parachute_reinforcement") {
      var_fdfa1260c5621977++;
    }
  }

  if(var_fdfa1260c5621977 == pool.size) {
    var_1e82e623844ee048 = "wcacrashsitereinparachute";
  }

  namespace_20068dc888f24d36::function_894ac80e038636c5(var_1e82e623844ee048);
}

function function_5e079998ffbff4c9(encounter) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    level waittill("ai_encounter_despawning_" + encounter);
    self.var_806246e93a8ce20e = 1;

    while(true) {
      self.trigger waittill(#"trigger", ent);

      if(!isPlayer(ent) && !ent vehicle::is_vehicle()) {
        continue;
      }

      if(ent vehicle::is_vehicle()) {
        var_86142be29007f4a7 = 0;
        occupants = vehicle_occupancy::function_b6077e40739ebc4b(ent);

        foreach(occupant in occupants) {
          if(isPlayer(occupant)) {
            var_86142be29007f4a7 = 1;
            break;
          }
        }

        if(!var_86142be29007f4a7) {
          continue;
        }
      }

      break;
    }

    if(self.progress / self.var_c61a2284c5526ca0 < 0.25) {
      self.var_9bf264b4d485a79e = 0;
    } else if(self.progress / self.var_c61a2284c5526ca0 < 0.66) {
      self.var_9bf264b4d485a79e = 1;
    } else {
      self.var_9bf264b4d485a79e = 2;
    }

    self.var_806246e93a8ce20e = undefined;
  }
}

function function_2354393a21d9c194(requestid, userdata, agent, data) {
  agent endon(#"death");
  activity = userdata[0];
  rally_point = userdata[1];

  if(isalive(agent)) {
    agent.activity_instance = activity;

    if(isDefined(activity.var_4553e8006c28759a)) {
      activity.var_4553e8006c28759a[activity.var_4553e8006c28759a.size] = agent;
    }

    var_62adcbf0ffb2736 = utility::getStructArray(rally_point.target, "targetname");

    if(isDefined(var_62adcbf0ffb2736) && var_62adcbf0ffb2736.size > 0) {
      foreach(node in var_62adcbf0ffb2736) {
        if(!isalive(node.agent)) {
          node.agent = agent;

          if(!isDefined(level.default_goalradius)) {
            level.default_goalradius = 600;
          }

          agent callback::add(#"on_ai_killed", &function_77d578397074be8b, node);
          agent thread namespace_56c17948148b183f::go_to_node(node);
          break;
        }
      }

      return;
    }

    agent namespace_20068dc888f24d36::function_311417deee5b4c1c();
    agent thread function_1eb9836e4ba6c634(activity);
  }
}

function function_77d578397074be8b(var_7a4a8e600a1534f6, node) {
  node.agent = undefined;
}

function function_5a090e45975338de(requestid, userdata, vehicle, data) {
  activity_instance = userdata[0];
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  point = userdata[1];
  point.var_96b4ccfe3c392e7c = vehicle;
  vehicle waittill(#"death");
  point.var_96b4ccfe3c392e7c = undefined;
}

function function_b6f424b8718a681a(player) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  thread function_b717c596186f1ab7();
}

function function_6564b9cdaa4b3891(point, id) {
  if(!isDefined(point.radius)) {
    point.radius = 500;
  }

  if(isDefined(point.target)) {
    encounterid = namespace_76de21d55cf80789::function_92b671064b0b1ce2(point.target, 1, 1, 1, 1);
  } else {
    encounter_name = "ai_encounter:enc_ob_crash_site_heli_guards";

    if(activity_instance_common::getactivitytype(self) == "REV_OB_HEIST") {
      encounter_name = "ai_encounter:enc_ob_heist_vtol_reinforcement";
    }

    encounterid = namespace_76de21d55cf80789::function_eb8506829193f5eb(encounter_name, point.origin, point.radius, 1, 1, 1, 2);
  }

  if(isDefined(encounterid)) {
    ai_spawn_director::function_b28d0dc6aeb87f0b(encounterid, &function_5a090e45975338de, [self, point]);
    ai_spawn_director::function_baa5d26d8804d5da(encounterid, &function_2354393a21d9c194, [self, point]);
    ai_spawn_director::function_ee0b7976619e1cb8(encounterid, &function_2354393a21d9c194, [self, point]);
    ai_spawn_director::function_c99d360d62c49a9c(encounterid, &function_de2179dfa5ddab4a, [self, point, id]);
    ai_spawn_director::function_53289c032f506bb1(encounterid, &function_21892c3b4d060b85, [self]);
  }

  return encounterid;
}

function function_de2179dfa5ddab4a(requestid, userdata, agent, data) {
  activity_instance = userdata[0];
  point = userdata[1];
  id = userdata[2];

  if(!point.var_19e17d0d772faec9) {
    point.var_19e17d0d772faec9 = 1;
  }

  activity_instance waittill("call_reinforcements_" + id);

  if(isDefined(point.var_96b4ccfe3c392e7c)) {
    point.var_96b4ccfe3c392e7c vehicle_ai::delete_riders();
    point.var_96b4ccfe3c392e7c delete();
    point.var_96b4ccfe3c392e7c = undefined;
  }

  return true;
}

function function_21892c3b4d060b85(requestid, userdata, agent, data) {
  return userdata[0].state != "Active";
}

function function_1eb9836e4ba6c634(activity) {
  self endon(#"death");
  activity endon(#"activity_ended");
  activity endon(#"instance_destroyed");
  self setstealthstate("combat");

  if(self.nearbyplayers.size > 0) {
    var_95b86e61b2c6a7 = utility::array_random(self.nearbyplayers);
    self getenemyinfo(var_95b86e61b2c6a7);
    self.favoriteenemy = var_95b86e61b2c6a7;
    self forcethreatupdate();
  }

  thread ai_behavior::function_ec43a817c7bf1915(self, activity.var_592dc8a2007f64fd.origin, 128, 512);
}

function private function_8d5c99c522d880d2() {
  level endon(#"game_ended");
  self endon(#"hash_4c4ba1370b04f55f");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.nearbyplayers = [];

  while(true) {
    self.trigger waittill(#"trigger", player);

    if(!isPlayer(player) || arraycontains(self.nearbyplayers, player) || !is_valid_player(player)) {
      continue;
    }

    self.nearbyplayers[self.nearbyplayers.size] = player;
    childthread function_e91f05f198e5294e(player);

    if(!function_4c8ba964fb4a12dd()) {
      activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedProximity");
    }
  }
}

function private function_e91f05f198e5294e(player) {
  while(isDefined(self.trigger) && isalive(player) && player istouching(self.trigger)) {
    wait 0.2;
  }

  self.nearbyplayers = arrayremove(self.nearbyplayers, player);
}

function private function_b717c596186f1ab7() {
  level endon(#"game_ended");
  self endon(#"hash_4c4ba1370b04f55f");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.progress = 0.01;
  capturetime = self.var_c61a2284c5526ca0;
  progress = 0.01;
  self.var_fddf0581889ae246 = 0;

  while(true) {
    if(isDefined(self.trigger) && !self.trigger.trigger_off) {
      if(self.nearbyplayers.size > 0 && !self.var_d9e76469f9f7e53e) {
        if(!self.var_fddf0581889ae246) {
          foreach(player in self.nearbyplayers) {
            player playlocalsound("sat_ob_activity_zone_captured");
          }

          self.black_box setscriptablepartstate(#"hash_9f161ab653037f19", #"hash_b04a67735b3cbb1f");
          self.var_fddf0581889ae246 = 1;
        }

        progressdelta = level.framedurationseconds;

        if(isDefined(self.var_423d0524173b49e)) {
          progressdelta *= self.var_423d0524173b49e;
        }

        self.progress = min(capturetime, self.progress + progressdelta);
      } else {
        self.progress = max(0, self.progress - level.framedurationseconds * 0.2);

        if(self.var_fddf0581889ae246) {
          players = getplayersinradius(self.black_box.origin, self.var_f740f38664dfa9fe * 2);

          foreach(player in players) {
            player playlocalsound("sat_ob_activity_zone_lost");
          }

          self.black_box setscriptablepartstate(#"hash_9f161ab653037f19", #"on");
          self.var_fddf0581889ae246 = 0;
        }
      }

      progress = self.progress / capturetime;

      if(function_4c8ba964fb4a12dd()) {
        namespace_b451b5202140ccde::setprogress(int(progress * 100), 100, self.playerparticipants);
      } else {
        namespace_9085ae059032a84f::updateprogress(int(round(progress * 100)), self);
      }

      if(self.progress >= capturetime) {
        thread function_28ba6c35ac9a7730();
      }

      self.var_dd3e0f2e7ece8073 = self.var_fddf0581889ae246;
    }

    waitframe();
  }
}

function private function_28ba6c35ac9a7730() {
  self.trigger = undefined;
  self notify(#"hash_4c4ba1370b04f55f");
  function_ba2dcb594e62fac1();
  self.black_box setscriptablepartstate(#"hash_9f161ab653037f19", #"off");

  if(self.var_41e1b59c986d6905) {
    namespace_20068dc888f24d36::function_894ac80e038636c5("wcacrashsitesuccess", undefined, undefined, undefined, undefined, &function_bafbf696e2949f1c);
    wait 1;
    activity_instance_common::endactivity(self, 1);
  }
}

function function_b231c81d76200f10() {
  var_ddea17f070d6c21d = self.var_d49ec2b8b02cd81a[0].origin;

  foreach(point in self.var_d49ec2b8b02cd81a) {
    if(point.activated) {
      var_ddea17f070d6c21d = point.origin;
      break;
    }
  }

  ground_drone_unit_mp::function_212cf2d1cbe3a717(var_ddea17f070d6c21d);
}

function spawn_dawg() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(isDefined(self.var_8fa5d7b8e1641aad)) {
    return;
  }

  wait 5;
  var_f23ad935ad2172 = utility::array_random(self.var_38a22c7b7739564b).origin;
  navmesh_pos = getclosestpointonnavmesh(var_f23ad935ad2172);
  var_8fa5d7b8e1641aad = namespace_20068dc888f24d36::function_8c530571ebdae35a(self.black_box.origin);
  self.var_8fa5d7b8e1641aad = var_8fa5d7b8e1641aad;
  namespace_20068dc888f24d36::function_ded5fcf7673a2ae6(var_8fa5d7b8e1641aad, navmesh_pos, vectortoangles(self.black_box.origin - navmesh_pos));

  while(!var_8fa5d7b8e1641aad.dawg) {
    waitframe();
  }

  self.var_5aef5707d9872179 = var_8fa5d7b8e1641aad.dawg;
}

function private function_fc006770ab13cbd5(player) {
  plane = self.plane;
  index = player calloutmarkerping::function_920a63c06abdefe8(plane getscriptableindex());
  plane.var_d26c6dba74c8a179[player getentitynumber()] = player;
  plane.var_58cc57d664322d1d[player getentitynumber()] = index;

  if(!isDefined(player.var_7c3b24113ae1820f)) {
    player.var_7c3b24113ae1820f = [];
  }

  player.var_7c3b24113ae1820f[index] = plane;
}

function private function_3da9adadb5a4d418(players, delay) {
  if(isDefined(delay)) {
    wait delay;
  }

  if(!isDefined(self.var_90f46749b6388acb)) {
    self.var_90f46749b6388acb = [];
  }

  if("Active" != activity_instance_common::getactivitystate(self)) {
    return;
  }

  if(!self.plane.var_88409ad853fcb4b1 && !function_31b8fcb24e3c7369() || self.playerparticipants.size && !function_4c8ba964fb4a12dd()) {
    return;
  }

  foreach(player in players) {
    if(arraycontains(self.var_90f46749b6388acb, player)) {
      continue;
    }

    if(self.plane) {
      function_fc006770ab13cbd5(player);
    } else {
      player calloutmarkerping::function_5d7b7302e94b97c2(function_31b8fcb24e3c7369());
    }

    self.var_90f46749b6388acb[self.var_90f46749b6388acb.size] = player;
  }
}

function function_7bc15dd9350dfc4f() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  var_9f14ca47182a244a = utility::getStructArray(self.var_592dc8a2007f64fd.target, "targetname");

  foreach(struct in var_9f14ca47182a244a) {
    if(struct.script_noteworthy == "preexisting_guard_point") {
      requestid = namespace_76de21d55cf80789::function_eb8506829193f5eb("ai_encounter:enc_ob_crash_site_preexisting_guards", struct.origin, struct.radius, 1, 1, 1, 1);
    }
  }
}

function function_bafbf696e2949f1c(var_73f4f05f29c6770a) {
  if(var_73f4f05f29c6770a == "wcacrashsitesuccess_kagan" || var_73f4f05f29c6770a == "wcacrashsitesuccess_razor") {
    return ["wcacrashsiteclapback", "wcacrashsitelastword"];
  }
}

function private function_4c8ba964fb4a12dd() {
  return self.category == "Contract";
}

function private is_valid_player(player) {
  if(!function_4c8ba964fb4a12dd()) {
    return 1;
  }

  return arraycontains(self.playerparticipants, player);
}

function function_4eddd6fc9f54a1cf() {
  return true;
}

function function_31b8fcb24e3c7369() {
  return self.objidnum;
}

function function_344620f30a10644d(bundlename, shouldpin, var_2cbc109c4db9ad8) {
  self.objidnum = namespace_d7fa4530141146a5::function_de87bf7072515cd3(bundlename, shouldpin, var_2cbc109c4db9ad8);
}

function function_34c82f7e8c5cd7e6() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  var_7143aade745b1d91 = spatial_zone_container::function_f7fc3e6c249a8256(self, "<dev string:x189>")[0];

  while(true) {
    utility::draw_circle(var_7143aade745b1d91.origin, var_7143aade745b1d91.radius, (1, 0, 0), 1, 0, level.frameduration);
    waitframe();
  }
}

function function_65f4880edbc34f57(start_origin, var_94e91e62bb7d9007, var_e20d44762428c094, var_5d833db940933159, var_3f340f8931b98936, anchor) {
  self notify("f71228840229e948");
  self endon("f71228840229e948");
  level endon(#"game_ended");

  while(true) {
    debug_color = (0, 1, 0);

    if(var_5d833db940933159["<dev string:x198>"] != "<dev string:x1a0>" && isDefined(var_5d833db940933159["<dev string:x1ad>"])) {
      debug_color = (1, 0, 0);
      sphere(var_5d833db940933159["<dev string:x1ad>"], 50, debug_color, 0, level.frameduration);
    }

    if(var_3f340f8931b98936["<dev string:x198>"] != "<dev string:x1a0>" && isDefined(var_3f340f8931b98936["<dev string:x1ad>"])) {
      debug_color = (1, 0, 0);
      sphere(var_3f340f8931b98936["<dev string:x1ad>"], 50, debug_color, 0, level.frameduration);
    }

    line(start_origin, var_94e91e62bb7d9007, debug_color, 1, 0, level.frameduration);
    line(var_94e91e62bb7d9007, var_e20d44762428c094, debug_color, 1, 0, level.frameduration);
    line(anchor.origin, anchor.origin + anglesToForward(anchor.angles) * 300, (0, 0, 1), 1, 0, level.frameduration);
    waitframe();
  }
}

function function_66a6fbfd1bd854c5(start_origin, var_94e91e62bb7d9007, start_angles, var_b8be8c592178a5c9, var_e20d44762428c094) {
  var_791449f236ad8667 = var_94e91e62bb7d9007;
  point_1 = utility::array_random([start_origin, var_e20d44762428c094]);
  var_c9faa9796cb120f2 = (var_791449f236ad8667 + point_1) / 2;
  obstacle = namespace_10644456bd81b45c::function_3d53a3c4bd631ec3("<dev string:x1b6>", var_c9faa9796cb120f2 + (0, 0, -50));
  return obstacle;
}

# /