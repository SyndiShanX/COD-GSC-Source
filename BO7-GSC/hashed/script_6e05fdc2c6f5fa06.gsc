/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e05fdc2c6f5fa06.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2b51dca51198db31;
#using scripts\mp\agents\agent_utils.gsc;
#using script_3ec57c71b0b61f00;
#using script_5560f3066718e34c;
#using script_60cd1c57e94be8d7;
#using script_78c71390bb3043df;
#using script_e9bca00ec07d3c6;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_aianim;
#using scripts\common\vehicle_code;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_paths;
#using scripts\common\vehicle_tracking;
#using scripts\common\visibility_mode;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damage;
#using scripts\mp\mp_agent_damage;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\vehicles\damage;
#using scripts\mp\weapons;
#using scripts\vehicle\vehicle_common;

#namespace namespace_cf9a4f547edbca10;

function autoexec main() {
  utility::registersharedfunc(#"veh_sat_mil_vtol_ob_infil", #"spawn", &function_1e30b76863f9a15d);
  utility::registersharedfunc(#"veh_sat_mil_vtol_ob_infil", #"movetoposition", &function_37a0dbe2bdc3e74d);
  utility::registersharedfunc(#"veh_sat_mil_vtol_ob_infil", #"infil", &function_3ea4c4be56083262);
  utility::registersharedfunc(#"veh_sat_mil_vtol_ob_infil", #"loadai", &load_ai);
  utility::registersharedfunc(#"veh_sat_mil_vtol_ob_infil", #"setuprope", &function_2b4985a697ae48e8);
  utility::registersharedfunc(#"veh_sat_mil_vtol_ob_infil", #"movetounload", &function_f4fb1090a77230c8);
  utility::registersharedfunc(%"hash_1fd2d0a3dbca690", #"spawn", &function_56dfd4f5e5eb7938);
  utility::registersharedfunc(%"vehiclebundle:veh_sat_mil_vtol_ob_gunship", #"spawn", &function_56dfd4f5e5eb7938);
  utility::registersharedfunc(%"hash_3de08ee4ce53144f", #"spawn", &function_56dfd4f5e5eb7938);
  utility::registersharedfunc(%"hash_7b283a59c4bf1a92", #"spawn", &function_56dfd4f5e5eb7938);
  level.var_1a57c2b15c71dc8e = {};
  level.var_1a57c2b15c71dc8e.var_2c075fa23c46910f = [];
  function_e8d02650e81ea5b8("vtol", 750);
  function_e8d02650e81ea5b8("vtol_default_spawn", (0, 0, 3000)[2]);

  function_e6b1b8630b567f84();

  level thread post_init();
}

function private post_init() {
  wait 1;
  level.vehicle.aianimthread["unload"] = &function_f60eb16ed8f7924b;
}

function function_f60eb16ed8f7924b(guy, pos) {
  if(vehicle::ishelicopter()) {
    guy thread function_b9592a3ecabfa233(self);
  }

  vehicle_aianim::guy_unload(guy, pos);
}

function function_56dfd4f5e5eb7938(spawndata, faildata) {
  vehiclebundle = spawndata.script_vehiclebundle ?? % "hash_1fd2d0a3dbca690";
  vehicle = vehicle::default_spawn(vehiclebundle, spawndata, faildata);

  if(!vehicle) {
    return;
  }

  var_ae6be251b85688c8 = vehicle_damage::function_29894e0fa6bf739(vehicle, 1);
  var_ae6be251b85688c8.destroyscoreevent = #"hash_7cf4e3a31288a5eb";
  vehicle.var_e038900b11ddf286 = undefined;
  return vehicle;
}

function private function_e6b1b8630b567f84() {
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x36>", "<dev string:x4f>", &function_d0d26991821693ec);
  devgui::function_cd4e263c1f3018ae("<dev string:x64>", "<dev string:x83>", &function_abc2dbbca0b0d93e);
  devgui::function_cd4e263c1f3018ae("<dev string:x9e>", "<dev string:xbe>", &function_abc2dbbca0b0d93e);
  devgui::function_77df7fe7dd273e10();
}

function private function_d0d26991821693ec() {
  objweapon = undefined;

  foreach(player in level.players) {
    objweapon = player getcurrentprimaryweapon();

    if(objweapon) {
      break;
    }
  }

  data = {
    #objweapon: objweapon
  };
  var_29976675096eb238 = level.vehicle.instances[%"hash_1fd2d0a3dbca690"];

  foreach(vtol in var_29976675096eb238) {
    vtol function_e9bf374dd83f91e3(data);
  }
}

function private function_abc2dbbca0b0d93e(params) {
  var_7cf370a3bc7f66fa = int(params[0]);
  var_29976675096eb238 = level.vehicle.instances[%"hash_1fd2d0a3dbca690"];

  foreach(vtol in var_29976675096eb238) {
    if(var_7cf370a3bc7f66fa) {
      vtol function_8c2a315d8034a283();
      continue;
    }

    vtol function_af01aa35fba1173f();
  }
}

function function_879241d6eca278b() {
  data = spawnStruct();
  data.spawn = &function_fea60f3b1ce187df;
  data.flyaway = &function_19ef720d545886c3;
  data.var_e0abc6b3154a4c46 = &function_38a00877ae1045ad;
  data.var_b0afd95ffc15aaee = &function_d91dbb22ff641e55;
  data.var_2f436ee6869ef2b2 = &function_3009c6f107f44801;
  data.var_6fc2f4f8c208d047 = &function_81dbecd8213ec38e;
  return data;
}

function private function_fea60f3b1ce187df(spawnoptions) {
  vtol = function_1e30b76863f9a15d(spawnoptions);
  vtol.activityinstance = self;
  vtol function_81dbecd8213ec38e(spawnoptions.target);
  vtol thread function_a25c39c6bcbf71a3();

  if(vtol.isattacking) {
    vtol function_38a00877ae1045ad();
  }

  self.flaresreservecount = 1;
  self.flareslive = [];

  if(utility::issharedfuncdefined(#"flares", #"hash_c8c23ade5da7f4bb")) {
    self thread[[utility::getsharedfunc(#"flares", #"hash_c8c23ade5da7f4bb")]](&function_c0285cde66c160af);
  }

  return vtol;
}

function private function_38a00877ae1045ad() {
  self.isattacking = 1;
  thread function_e01f518754e7716b();
  thread function_6476ef0efa9565c0();
  weapons::function_ef0cb557b1a93af9(self);
}

function private function_d91dbb22ff641e55() {
  self.isattacking = 0;
  self notify(#"hash_74c2d6508f987896");
  weapons::function_d5eafafe8f6a97bf(self);
}

function private function_1e30b76863f9a15d(spawnoptions) {
  if(!level.var_209035fc1e63a988) {
    level.var_209035fc1e63a988 = utility::getStructArray("heli_reinforceNode", "script_noteworthy");
  }

  spawnnode = spawnoptions.spawnnode;

  if(!spawnnode) {
    spawnpoint = spawnoptions.spawnpoint ?? (0, 0, 3000);
    node = function_47c86977a18df38b(level.var_209035fc1e63a988, spawnpoint);
    spawnnode = {};
    spawnnode.origin = node.origin;
    spawnnode.angles = node.angles;
    spawnnode.targetname = "boatdrive_apache";
  }

  var_6434572d2f2dc708 = spawnoptions.var_6434572d2f2dc708 ?? % "vehiclebundle:veh_sat_mil_vtol_ob_gunship";
  spawnnode.vehicletype = var_6434572d2f2dc708;
  faildata = {};

  if(activity_instance_common::isactivityinstance(self)) {
    vtol = namespace_10644456bd81b45c::function_5ff6eedd0b208f48(var_6434572d2f2dc708, spawnnode, faildata);
  } else {
    vtol = namespace_37f5741ccbccb7a::function_a174c5b055dd5e62(spawnnode, spawnoptions.is_landed, spawnoptions.vehicle_ref, spawnoptions.var_b3d18d4778197ab5, spawnoptions.heli_team, spawnoptions.model_name, spawnoptions.skinoverride, spawnoptions.requestid);
  }

  vehicleref = spawnoptions.vehicle_ref;
  vtol.vehiclename = var_6434572d2f2dc708;
  var_a3284cac5767137e = level.var_a7bf93687486b5ba[vehicleref];
  var_65a3ced0d39ea0bd = spawnoptions.maxhealth ?? var_a3284cac5767137e.damage.health ?? 7500;

  var_65a3ced0d39ea0bd = getdvarint(@ "hash_f74db18ed5e33e45", var_65a3ced0d39ea0bd);

  vtol.maxhealth = var_65a3ced0d39ea0bd;
  vtol.health = var_65a3ced0d39ea0bd;
  vtol.currenthealth = var_65a3ced0d39ea0bd;
  vtol.var_24954f14e27b448d = spawnoptions.var_24954f14e27b448d;
  healthbarsettingsid = function_43b5ed5a14a56573(#"scriptbundle_healthbarsettings", %"hash_6ed4fde0ed0bcf9b");
  vtol.healthbarsettingsid = healthbarsettingsid;
  vtol.isattacking = spawnoptions.isattacking;
  vtol.var_76d248a3f9ee1e4f = spawnoptions.var_76d248a3f9ee1e4f ?? 0;
  vtol.var_cec48ccf7bfb7369 = spawnoptions.var_cec48ccf7bfb7369;
  vtol.var_606f01dce2492f65 = spawnoptions.var_606f01dce2492f65;
  vtol.team = "team_hundred_ninety";
  vtol setvehicleteam("team_hundred_ninety");
  vehicle_tracking::register_instance(vtol, undefined, vtol.team);
  vtol vehicle_damage::set_can_damage(1);
  vtol.var_300686ebe3a78e39 = 1;
  vtol damage::set_pre_mod_damage_callback(var_6434572d2f2dc708, &function_f71676731e45c6a6);
  vtol damage::set_post_mod_damage_callback(var_6434572d2f2dc708, &function_49f3b0d251ebaeef);
  vtol damage::set_death_callback(var_6434572d2f2dc708, &function_b68424a3a74c409d);
  vtol function_d2b8ee2e1275daaf(1);

  if(node) {
    vtol.exitnode = node;
  }

  vtol.missileweapon = makeweapon("sat_vtol_warship_proj_ob");
  vtol.damagestate = 0;
  vtol forcenetfieldhighlod(1);

  if(spawnoptions.var_7b27ef0169596da0) {
    vtol function_8c2a315d8034a283();
  } else {
    vtol thread function_a071100741971776(1);
  }

  if(!spawnoptions.var_d4114f8808b68804) {
    vtol.var_9e078a775ab2e8f6 = spawnoptions.var_9e078a775ab2e8f6 ?? 1000;
    vtol.var_4a4d2097381a687e = spawnoptions.var_4a4d2097381a687e ?? 100;
    vtol.var_4a7112973842c46c = spawnoptions.var_4a7112973842c46c ?? 10;
    vtol.var_448a00c5d2e5ba91 = spawnoptions.var_448a00c5d2e5ba91 ?? 0.4;
    vtol.var_d64e578d70d2ecd0 = spawnoptions.var_d64e578d70d2ecd0 ?? 2.5;
  }

  vehicleref = vtol vehicle::get_ref();
  vtol thread function_d041234dab436269();

  if(spawnoptions.var_41a7be88cbd991f0) {
    vtol.var_521099eccef67894 = 1;
    visibility_mode::function_3afc3bc470c80e61(vtol, vtol.team);
    level notify(#"hash_323ddea58a826636", vtol.team, [vtol]);
  }

  vtol.var_8839162ef17bfbc1 = 1;
  return vtol;
}

function private function_d041234dab436269() {
  level endon(#"game_ended");
  self endon(#"vehicle_deleted");
  self waittill(#"death");
  function_4b939ee7049a6c6b();
}

function private function_e70db9994ed1a9b6(vehicleref, stateref) {
  leveldatafordamagestate = vehicle_damage::function_9a9c7f377e631a4d(vehicleref, stateref, 1);
  leveldatafordamagestate.onentercallback = &function_ee5b785cbdc4da5e;
  leveldatafordamagestate.onexitcallback = &function_ee5b785cbdc4da5e;
}

function private function_81dbecd8213ec38e(newtarget) {
  if(!newtarget || !newtarget.origin || self.health <= 0) {
    return;
  }

  self.var_77bf23ec3854025d = newtarget;
  self setlookatent(newtarget);
}

function private function_ee5b785cbdc4da5e(oldstateref, data) {}

function function_495220db898177a0(value) {
  namespace_7161222aac9ca916::function_bfaacd2d206fbda3(value);
  self.var_c3c4d711e69d5ab9 = value;
  function_d1d702405f01f1f0(value);
}

function private function_d1d702405f01f1f0(value) {
  if(self.var_9c8010483d4433fa == value) {
    return;
  }

  self.var_9c8010483d4433fa = value;
  scriptable_state = self.var_9c8010483d4433fa ? "shield_fx_activate" : "shield_fx_deactivate";
  self setscriptablepartstate("shield", scriptable_state, 1);
}

function function_43ac45f2bf4fe748(origin) {
  forwarddot = vectordot(vectorNormalize(origin - self.origin), anglesToForward(self.angles));
  downdot = vectordot(vectorNormalize(origin - self.origin), -1 * anglestoup(self.angles));
  return forwarddot > 0.258819 && downdot > 0 || downdot > 0.95;
}

function private function_ae5efa8add232784(origin) {
  forwarddot = vectordot(vectorNormalize(origin - self.origin), anglesToForward(self.angles));
  downdot = vectordot(vectorNormalize(origin - self.origin), -1 * anglestoup(self.angles));
  return forwarddot > 0.4;
}

function private function_94355b822ef94542(origin, range) {
  dist = distance2d(self.origin, origin);
  return dist < range;
}

function private function_e01f518754e7716b() {
  self endon(#"death");
  self endon(#"flyaway");
  self endon(#"crashing");
  self endon(#"hash_74c2d6508f987896");
  self endon(#"explode");

  while(true) {
    target = self.var_77bf23ec3854025d;

    if(target) {
      self setturrettargetvec(target.origin);
      self setturretscriptcontrolled(1, 0);
      self setturretaispread(2.5);

      if(function_94355b822ef94542(target.origin, 3000) && function_43ac45f2bf4fe748(target.origin)) {
        function_12afeddc73d1dda4(target, randomfloatrange(6, 7));
      }
    }

    wait 3;
  }
}

function private function_6476ef0efa9565c0() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  self endon(#"hash_74c2d6508f987896");

  while(true) {
    target = self.var_77bf23ec3854025d;

    if(target) {
      if(function_94355b822ef94542(target.origin, 5000) && function_ae5efa8add232784(target.origin)) {
        function_e6a8b588772b6c63(target, 4);
      }
    }

    wait 6;
  }
}

function function_12afeddc73d1dda4(target, time) {
  self endon(#"death");
  self endon(#"crashing");

  if(!target) {
    return;
  }

  thread function_73bffaaee7bf31e0(target);
  wait time;
  self notify(#"stop_shooting");
}

function function_73bffaaee7bf31e0(target) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  self endon(#"stop_shooting");
  self endon(#"hash_74c2d6508f987896");
  attackradius = 50;
  var_2c5451aab99e9240 = 0;
  shotcount = 0;

  if(self.var_b3dff6739efc2294) {
    attackradius = self.var_b3dff6739efc2294;
  }

  while(true) {
    if(!target || target.health <= 0) {
      return;
    }

    if(isDefined(self.var_a648afea39238b85)) {
      centerpoint = target.origin;
    } else {
      centerpoint = target.origin + (0, 0, 50);
    }

    randdist = randomint(attackradius) + var_2c5451aab99e9240;
    randangle = randomint(360);
    x = centerpoint[0] + randdist * cos(randangle);
    y = centerpoint[1] + randdist * sin(randangle);
    z = centerpoint[2];
    point = (x, y, z);
    offset = point - target.origin;
    self setturrettargetEnt(target, offset);

    while(self function_7cc4e445cca9566f(0) != 1) {
      waitframe();
    }

    self requestfireweapon(0);
    shotcount++;
    waitframe();
  }
}

function function_e6a8b588772b6c63(target, missilecount) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  missiletags = ["tag_fx_missiles_right", "tag_fx_rockets_right", "tag_fx_missiles_left", "tag_fx_rockets_left"];
  var_71ffb3b5903d6ac0 = ["fire_missile_4", "fire_missile_4", "fire_missile_1", "fire_missile_1"];
  wait 1;
  shots = 0;

  while(shots < missilecount) {
    if(!target) {
      break;
    }

    var_ad9e617e3c1fb0aa = self gettagorigin(missiletags[1]);
    targetpos = target.origin;
    var_606d7606836b794 = vectorNormalize(var_ad9e617e3c1fb0aa - targetpos);
    targetpitch = vectortopitch(var_606d7606836b794 * -1);
    var_f0bdade03f04e976 = (targetpitch + 5, self.angles[1], self.angles[2]);
    var_fb87996113bb6bd9 = anglesToForward(var_f0bdade03f04e976);
    var_614260aaf8f69a08 = var_ad9e617e3c1fb0aa + var_fb87996113bb6bd9 * 50;
    var_5d88509d1ece9b99 = var_ad9e617e3c1fb0aa + var_fb87996113bb6bd9 * 500;
    missileright = weapon_utility::_magicbullet(self.missileweapon, var_614260aaf8f69a08, var_5d88509d1ece9b99, self);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[1], "on", 0);
    wait 0.5;
    var_e102635e44e9e649 = self gettagorigin(missiletags[3]);
    targetpos = target.origin;
    var_5bab3eff246dd10b = vectorNormalize(var_e102635e44e9e649 - targetpos);
    targetpitch = vectortopitch(var_5bab3eff246dd10b * -1);
    var_f0bdade03f04e976 = (targetpitch + 5, self.angles[1], self.angles[2]);
    var_fb87996113bb6bd9 = anglesToForward(var_f0bdade03f04e976);
    var_baece2beb8c3f959 = var_e102635e44e9e649 + var_fb87996113bb6bd9 * 50;
    var_8cac471c45ae8448 = var_e102635e44e9e649 + var_fb87996113bb6bd9 * 500;
    var_9fda9c8a137c36fb = weapon_utility::_magicbullet(self.missileweapon, var_baece2beb8c3f959, var_8cac471c45ae8448, self);
    self setscriptablepartstate(var_71ffb3b5903d6ac0[3], "on", 0);
    wait 0.5;
    shots += 2;
  }
}

function private function_a25c39c6bcbf71a3(updaterate, followdistance, neardistance, fardistance, var_30f8e2c396c318a, var_b7036da3c3429cf1, var_a023a88504df091c) {
  self endon(#"death", #"crashing", #"flyaway", #"entitydeleted");

  if(!isDefined(updaterate)) {
    updaterate = 0.5;
  }

  if(!isDefined(followdistance)) {
    followdistance = 1500;
  }

  if(!isDefined(neardistance)) {
    neardistance = 2500;
  }

  if(!isDefined(fardistance)) {
    fardistance = 5000;
  }

  if(!isDefined(var_30f8e2c396c318a)) {
    var_30f8e2c396c318a = 100;
  }

  if(!isDefined(var_b7036da3c3429cf1)) {
    var_b7036da3c3429cf1 = 50;
  }

  if(!isDefined(var_a023a88504df091c)) {
    var_a023a88504df091c = 50;
  }

  self setmaxpitchroll(10, 10);
  self setneargoalnotifydist(150);
  self sethoverparams(50, 50, 50);
  set_speed(var_30f8e2c396c318a, var_b7036da3c3429cf1, var_a023a88504df091c);

  while(true) {
    wait updaterate;
    target = self.var_77bf23ec3854025d;

    if(!target) {
      thread function_19ef720d545886c3();
      return;
    }

    utility::function_7c10ea82c1e305b8(#"thrusters", #"dynamic");
    distance = distance2d(target.origin, self.origin);
    var_1b7fa4c908a6e55 = distance > fardistance;
    self.var_e10299c8e99eca51 = distance <= neardistance && self.origin[2] > target.origin[2];

    if(!self.var_e10299c8e99eca51 || self.var_5b86416d469f0dc4) {
      var_373df05fb4e5e96f = target.origin - anglesToForward((0, target.angles[1], 0)) * followdistance;

      if(var_1b7fa4c908a6e55) {
        forwardvector = vectornormalize2(target.origin - self.origin);
        var_373df05fb4e5e96f = self.origin + forwardvector * followdistance;
      }

      var_ef5cd1cc12144e26 = clamp(var_373df05fb4e5e96f[2] + 750, 750, 5000);
      var_373df05fb4e5e96f = (var_373df05fb4e5e96f[0], var_373df05fb4e5e96f[1], var_ef5cd1cc12144e26);

      if(self.var_cec48ccf7bfb7369) {
        var_373df05fb4e5e96f = function_fdbdb59ab54e8448(var_373df05fb4e5e96f);
      }

      thread function_37a0dbe2bdc3e74d(var_373df05fb4e5e96f, !var_1b7fa4c908a6e55, 50, 1);
    }
  }
}

function private function_fdbdb59ab54e8448(goalpos) {
  var_6baa30c654bd4a0d = 0;
  var_665aa95e1bd2b61a = goalpos;
  self.var_5b86416d469f0dc4 = 0;

  while(true) {
    obstructiontrace = trace::sphere_trace(self.origin, var_665aa95e1bd2b61a, 300, [self], undefined, 1);
    tracepassed = obstructiontrace["hittype"] == "hittype_none";

    if(getdvarint(@ "hash_3c165272d6d3919", 0)) {
      debugcolor = tracepassed ? (0, 1, 0) : (1, 0, 0);
      var_ad499299bfcf0216 = 100;
      sphere(self.origin, 300, debugcolor, undefined, var_ad499299bfcf0216);
      line(self.origin, var_665aa95e1bd2b61a, debugcolor, 1, undefined, var_ad499299bfcf0216);
      sphere(var_665aa95e1bd2b61a, 300, debugcolor, undefined, var_ad499299bfcf0216);
    }

    if(tracepassed) {
      return var_665aa95e1bd2b61a;
    }

    wait 0.5;

    if(var_6baa30c654bd4a0d >= 10) {
      goalpos = function_edc90ef27700de12();
      var_6baa30c654bd4a0d = 0;
    }

    var_665aa95e1bd2b61a = function_f5303f6299f7898c(goalpos, 300, var_6baa30c654bd4a0d);
    var_6baa30c654bd4a0d++;
    self.var_5b86416d469f0dc4 = 1;
  }
}

function private function_edc90ef27700de12() {
  randomangle = randomfloat(6.28318);
  randomradius = sqrt(randomfloatrange(squared(400), squared(1000)));
  return self.origin + (cos(randomangle) * randomradius, sin(randomangle) * randomradius, 0);
}

function private function_f5303f6299f7898c(goalpos, circleradius, var_b7cd0144657f7fdc) {
  forwardvector = vectornormalize2(anglesToForward(self.angles));
  leftvector = vectornormalize2(anglestoleft(self.angles));
  var_85d036d648f971ca = vectornormalize2(goalpos - self.origin);
  var_92da6c5040d38ae0 = vectordot(leftvector, var_85d036d648f971ca);
  var_d99e801c2a05d859 = var_92da6c5040d38ae0 > 0 ? -1 : 1;
  rotationangle = 15 * var_b7cd0144657f7fdc + 180 * var_d99e801c2a05d859;
  var_b4ed5972537be028 = vectortoangles(self.origin) + (0, rotationangle, 0);
  var_807b4078fba6fa20 = rotatevector(forwardvector, var_b4ed5972537be028);
  var_aa39f9e050db9a37 = vectortoangles(var_807b4078fba6fa20);
  newgoalpos = self.origin + anglesToForward(var_aa39f9e050db9a37) * 1500;
  return newgoalpos;
}

function private function_f71676731e45c6a6(data) {
  attacker = data.attacker;

  if(isDefined(attacker) && isDefined(self.turret)) {
    if(isDefined(attacker.owner)) {
      if(attacker.owner == self) {
        return false;
      }
    }

    return (attacker != self.turret);
  }

  return true;
}

function private function_49f3b0d251ebaeef(data) {
  if(namespace_7161222aac9ca916::function_bcc82514dd1dd6ff()) {
    data.damage = 0;

    if(data.attacker && isPlayer(data.attacker)) {
      mp_agent_damage::function_eb8ba16055d6da7c(data.attacker, self, "tag_origin", undefined, undefined, 0, data.point, 1, undefined, undefined, undefined, undefined);
    }
  } else {
    if(self.var_76d248a3f9ee1e4f && data.attacker && isPlayer(data.attacker)) {
      mp_agent_damage::function_eb8ba16055d6da7c(data.attacker, self, data.hitloc, data.meansofdeath, data.objweapon, int(data.damage), data.point, 0, undefined, 0, 0);
    }

    function_923fcd3a277b1e00(data);
    damage_utility::function_723dcec170ec23be(data.attacker);
  }

  return true;
}

function private function_923fcd3a277b1e00(data) {
  var_5888bde8eef47085 = 125;
  var_33b5b37d59099f58 = var_5888bde8eef47085 * 0.5;
  var_c7beb966f4f78b7f = var_5888bde8eef47085 * var_5888bde8eef47085;
  tagoffset = anglestoright(self.angles) * var_33b5b37d59099f58;
  var_f7620ec70e55c31e = self gettagorigin("tag_engine_ri_rotate_animate") + tagoffset;
  var_f76218c70e55d91c = self gettagorigin("tag_engine_le_rotate_animate") - tagoffset;

  var_4a177ab31c96cdef = getdvarint(@ "hash_c9c5ab8ba6684356", 0) == 1;

  var_9a7859ec3774529a = getdvarfloat(@ "hash_249bdfb019027017", 2);

  if(distancesquared(data.point, var_f7620ec70e55c31e) < var_c7beb966f4f78b7f) {
    if(var_4a177ab31c96cdef) {
      sphere(var_f7620ec70e55c31e, var_5888bde8eef47085, (1, 1, 1), 1, 300);
      iprintlnbold("<dev string:xd9>");
    }

    data.damage *= var_9a7859ec3774529a;
    return;
  }

  if(distancesquared(data.point, var_f76218c70e55d91c) < var_c7beb966f4f78b7f) {
    if(var_4a177ab31c96cdef) {
      sphere(var_f76218c70e55d91c, var_5888bde8eef47085, (1, 1, 1), 1, 300);
      iprintlnbold("<dev string:xe0>");
    }

    data.damage *= var_9a7859ec3774529a;
  }
}

function private function_b68424a3a74c409d(data) {
  if(isDefined(self.var_3a79afe576bae9)) {
    [[self.var_3a79afe576bae9]](data);
  }

  thread function_e9bf374dd83f91e3(data);
  return true;
}

function private function_e9bf374dd83f91e3(data) {
  if(!isDefined(self) || self.var_13a0597ddc1a09b2) {
    return;
  }

  self endon(#"death", #"entitydeleted");
  self notify(#"crashing");
  self.var_13a0597ddc1a09b2 = 1;
  thread function_af01aa35fba1173f();

  if(vtol_crash(150, data.objweapon)) {
    utility::waittill_any_timeout(2, "ready_to_explode", "collision");
  }

  thread function_157766a53eeb2321(data);
}

function private function_66dcfcc8f21a8603(crashstart, crashdist, jetforward, jetright) {
  var_20ab34c906cea752 = [crashstart + jetforward * crashdist, crashstart - jetforward * crashdist, crashstart + jetright * crashdist, crashstart - jetright * crashdist, crashstart + 0.707 * crashdist * (jetforward + jetright), crashstart + 0.707 * crashdist * (jetforward - jetright), crashstart + 0.707 * crashdist * (jetright - jetforward), crashstart + 0.707 * crashdist * (-1 * jetforward - jetright)];
  var_92fac1512f91a7c3 = arrayrandomize(var_20ab34c906cea752);
  return var_92fac1512f91a7c3;
}

function private function_fd0d698b5bed3d27(var_28bb32c02dd73cad, var_e37664792fc10e9f) {
  crashstart = self.origin;
  jetforward = anglesToForward(self.angles);
  jetright = anglestoright(self.angles);
  crashdist = var_28bb32c02dd73cad;

  while(crashdist <= var_e37664792fc10e9f) {
    if(self.var_c93e8f2f2f75907f.angle) {
      var_92fac1512f91a7c3 = [crashstart + crashdist * self.var_c93e8f2f2f75907f.angle];
    } else {
      var_92fac1512f91a7c3 = function_66dcfcc8f21a8603(crashstart, crashdist, jetforward, jetright);
    }

    foreach(crashend in var_92fac1512f91a7c3) {
      var_dad77806dcda6f40 = utility::drop_to_ground(crashend);
      watercontents = trace::function_bbd81e56529ef225();
      var_e01e00c507ce2b2e = trace::ray_trace(crashstart, var_dad77806dcda6f40, self, watercontents);
      var_9448f97caa72f79f = trace::ray_trace_passed(crashstart, var_dad77806dcda6f40, self);

      if(var_e01e00c507ce2b2e && var_e01e00c507ce2b2e["hittype"] != "hittype_none" || !var_9448f97caa72f79f) {
        if(getdvarint(@ "hash_c6e35db49c19e2de", 0) == 1) {
          line(crashstart, var_dad77806dcda6f40, (1, 0, 0), 1, 1, 400);
        }

        continue;
      }

      if(getdvarint(@ "hash_c6e35db49c19e2de", 0) == 1) {
        line(crashstart, var_dad77806dcda6f40, (0, 1, 0), 1, 1, 400);
      }

      return var_dad77806dcda6f40;
    }

    crashdist += 100;
  }
}

function private vtol_crash(speed, weaponkilledby) {
  self clearlookatent();
  utility::function_7c10ea82c1e305b8(#"engine", #"off");
  utility::function_7c10ea82c1e305b8(#"blinking_lights", #"on");
  utility::function_7c10ea82c1e305b8(#"engine_explosion", #"on");

  if(self.var_c93e8f2f2f75907f) {
    set_speed(self.var_c93e8f2f2f75907f.speed, self.var_c93e8f2f2f75907f.acceleration, self.var_c93e8f2f2f75907f.deceleration);
  } else {
    set_speed(speed, 30, 60);
    self setmaxpitchroll(10, 25);
  }

  glassdamagestate = #"missile_damage";

  if(weaponkilledby && weapon_utility::isbulletweapon(weaponkilledby)) {
    glassdamagestate = #"bullet_damage";
  }

  self setscriptablepartstate(#"glass", glassdamagestate, 0);
  var_61f902b2dd6fc262 = function_fd0d698b5bed3d27(1280, 4000);

  if(!var_61f902b2dd6fc262) {
    return false;
  }

  self function_d2b8ee2e1275daaf(0);
  thread function_37a0dbe2bdc3e74d(var_61f902b2dd6fc262, 0, 5, 0);
  thread function_cccd4d46d31f96aa(var_61f902b2dd6fc262);
  thread function_13a7b7feae537550(speed);
  return true;
}

function private function_13a7b7feae537550(speed) {
  self endon(#"death");
  self setyawspeed(speed, 50, 50, 0.5);

  while(isDefined(self)) {
    self settargetyaw(self.angles[1] + speed * 0.4);
    wait 0.5;
  }
}

function private function_cccd4d46d31f96aa(var_61f902b2dd6fc262) {
  self endon(#"death");
  activityinstance = self.activityinstance;

  if(activityinstance) {
    activityinstance endon(#"activity_ended");
    activityinstance endon(#"instance_destroyed");
  }

  waitframe();

  for(var_6100f7d0b1061bbd = distance(self.origin, var_61f902b2dd6fc262); true; var_6100f7d0b1061bbd = var_b4b6a32e269bef7e) {
    waitframe();
    var_b4b6a32e269bef7e = distance(self.origin, var_61f902b2dd6fc262);

    if(var_6100f7d0b1061bbd - var_b4b6a32e269bef7e <= 0) {
      self notify(#"ready_to_explode");
      break;
    }
  }
}

function private function_157766a53eeb2321(data) {
  self endon(#"death", #"entitydeleted");
  self notify(#"explode");

  if(self.var_9e078a775ab2e8f6) {
    self radiusdamage(self.origin, self.var_9e078a775ab2e8f6, self.var_4a4d2097381a687e, self.var_4a7112973842c46c, self, "MOD_EXPLOSIVE");
    earthquake(self.var_448a00c5d2e5ba91, self.var_d64e578d70d2ecd0, self.origin, self.var_9e078a775ab2e8f6);
  }

  self setscriptablepartstate(#"explode", #"on", 0);
  self setscriptablepartstate(#"explode_smoke", #"on", 0);
  wait 0.35;
  callback::callback(#"hash_5f04bed91965f0ec", data);
  function_4b939ee7049a6c6b();
}

function private function_c0285cde66c160af(player, missileteam, missiletarget, fxtagoverride) {
  self endon(#"death");

  while(true) {
    if(!isDefined(missiletarget)) {
      break;
    }

    center = missiletarget getpointinbounds(0, 0, 0);
    curdist = distance(self.origin, center);

    if(curdist < 4000 && missiletarget.flaresreservecount > 0) {
      missiletarget.flaresreservecount--;
      missiletarget thread function_497b8e3a540cbade(fxtagoverride);
      newtarget = undefined;

      if(utility::issharedfuncdefined(#"flares", #"deploy")) {
        newtarget = missiletarget[[utility::getsharedfunc(#"flares", #"deploy")]]();
      }

      self.var_458d8d6ca334fa52 = 1;
      self missile_settargetEnt(newtarget);
      self notify(#"missile_pairedwithflare");
      level notify(#"flares", player);
      return;
    }

    waitframe();
  }
}

function private function_497b8e3a540cbade(fxtagoverride) {
  flarestag = "tag_origin";

  if(isDefined(fxtagoverride)) {
    flarestag = fxtagoverride;
  }

  playsoundatpos(self gettagorigin(flarestag), "ks_ac130_flares");
  playFXOnTag(utility::getfx("gunship_flares"), self, flarestag);
}

function private function_19ef720d545886c3() {
  if(!isent(self)) {
    return;
  }

  self endon(#"death", #"crashing", #"entitydeleted");

  if(self.flyingaway) {
    return;
  }

  self notify(#"flyaway");
  self clearlookatent();
  self.flyingaway = 1;
  set_speed(80, 25, 25);
  function_37a0dbe2bdc3e74d(self.exitnode.origin, 1, 50, 1);
  self waittill(#"near_goal");
  function_4b939ee7049a6c6b();
}

function private function_b2b43817a8b0212b() {
  if(self.turret) {
    self.turret setentityowner(undefined);

    if(self.turret.firetarget) {
      self.turret.firetarget delete();
    }
  }

  if(self.var_795c9a23417e649c) {
    self.var_795c9a23417e649c setentityowner(undefined);
    self.var_795c9a23417e649c delete();
  }

  if(self.var_bf973a4d1cadadc9) {
    self.var_bf973a4d1cadadc9 setentityowner(undefined);
    self.var_bf973a4d1cadadc9 delete();
  }

  if(self.Ramp) {
    self.Ramp delete();
  }
}

function private function_4b939ee7049a6c6b() {
  if(!isDefined(self) || self.var_570c58acb568686b) {
    return;
  }

  self.var_570c58acb568686b = 1;
  function_b2b43817a8b0212b();
  namespace_37f5741ccbccb7a::function_f04f59d2046db4a1();
}

function private function_f4fb1090a77230c8(goalpos, goalyaw, speed = undefined, accel = undefined, decel = undefined, airresistance = undefined) {
  self endon(#"death");
  self endon(#"crashing");
  speed = speed ?? 100;
  speed = max(speed, 100);
  accel = accel ?? 50;
  decel = decel ?? 50;
  set_speed(speed, accel, decel);

  if(isDefined(airresistance)) {
    self setairresistance(airresistance);
  }

  self setgoalyaw(goalyaw);
  self setvehgoalpos(goalpos, 1);
  self sethoverparams(0, 0, 0);
  self setneargoalnotifydist(50);
  utility::waittill_any("goal", "near_goal", "begin_evasive_maneuvers");
  self sethoverparams(50, 5, 2.5);
  self cleargoalyaw();
  self cleartargetyaw();
}

function private function_37a0dbe2bdc3e74d(goalpos = self.origin, stopatgoal = 1, var_5197ba25f206c925 = 50, var_8c4b378b85ff60f6 = 1, goalyaw = undefined) {
  self endon(#"death");
  self endon(#"crashing");
  self setneargoalnotifydist(var_5197ba25f206c925);
  var_95e620bd6ca41487 = goalpos[2];

  if(var_8c4b378b85ff60f6) {
    var_95e620bd6ca41487 = function_972db7ef467877ef(goalpos[0], goalpos[1], 50);

    if(self.var_606f01dce2492f65) {
      var_95e620bd6ca41487 = max(var_95e620bd6ca41487, goalpos[2]);
    }
  }

  var_27ac9934915b21a5 = (goalpos[0], goalpos[1], var_95e620bd6ca41487);

  if(!goalyaw) {
    goalyaw = vectortoyaw(var_27ac9934915b21a5 - self.origin);
  }

  if(getdvarint(@ "hash_3c165272d6d3919", 0)) {
    start_pos = self.var_224f0414877d70f6 ?? self.origin;
    end_pos = var_27ac9934915b21a5;
    debug::line(start_pos, end_pos, undefined, 20, "<dev string:xe6>");
    last_radius = 10;
    debug::sphere(start_pos, last_radius, (0, 1, 0), 20, "<dev string:xe6>");
    goal_color = stopatgoal ? (1, 0, 0) : (0, 1, 0);
    debug::sphere(start_pos, 10, goal_color, 20, "<dev string:xe6>");
    self.var_224f0414877d70f6 = var_27ac9934915b21a5;
  }

  self vehicle_helisetai(var_27ac9934915b21a5, undefined, undefined, undefined, 1, 1, goalyaw, 0, 0, stopatgoal, 0, 0, stopatgoal);
}

function private set_speed(speed, acceleration, deceleration) {
  self vehicle_setspeed(speed, acceleration, deceleration);
}

function private function_a266b209b93f56ce(x, y) {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"flyaway");
  z = -99999;
  currz = self.origin[2] + 2000;
  minz = 0;
  ignorelist = [self];
  trc = trace::sphere_trace((x, y, currz), (x, y, z), 800, ignorelist, undefined, 1);

  if(trc["position"][2] < minz) {
    hightrace = minz;
  } else {
    hightrace = trc["position"][2];
  }

  return hightrace;
}

function function_972db7ef467877ef(x, y, rand) {
  offgroundheight = 750;
  groundheight = function_a266b209b93f56ce(x, y);
  trueheight = groundheight + offgroundheight;
  trueheight += randomint(rand);
  return trueheight;
}

function private function_a071100741971776(delay) {
  self endon(#"death");
  self endon(#"crashing");
  wait delay;
  utility::function_7c10ea82c1e305b8(#"engine", #"on_all");
  utility::function_7c10ea82c1e305b8(#"blinking_lights", #"on");
  utility::function_7c10ea82c1e305b8(#"thrusters", #"Horizontal");
  wait 1;
  utility::function_7c10ea82c1e305b8(#"thrusters", #"dynamic");
}

function private function_3009c6f107f44801(var_8c953eb201608663, shouldping, bundle, var_a6ba4bf0f70eab6a = 1) {
  activityinstance = self.activityinstance;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  thread function_ccdcd977aeba4c08(bundle, var_a6ba4bf0f70eab6a);

  if(var_8c953eb201608663 && shouldping) {
    wait 5;
    var_624f6f859b8f2906 = self.origin + (0, 0, 60);
    var_8c953eb201608663 calloutmarkerping::function_5d7b7302e94b97c2(self.var_e6d4a363bea28c56, var_624f6f859b8f2906);
  }
}

function private function_ccdcd977aeba4c08(bundle, var_a6ba4bf0f70eab6a) {
  activityinstance = self.activityinstance;
  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");
  var_e6d4a363bea28c56 = activityinstance namespace_d7fa4530141146a5::function_de87bf7072515cd3(bundle ?? "sat_ob_vtol_marker", 0, var_a6ba4bf0f70eab6a);
  self.var_e6d4a363bea28c56 = var_e6d4a363bea28c56;
  objidpoolmanager::update_objective_onentity(var_e6d4a363bea28c56, self);
  utility::waittill_any("death", "crashing", "entitydeleted", "flyaway");
  activityinstance namespace_d7fa4530141146a5::function_501e44ea1cb9219d(var_e6d4a363bea28c56);
}

function private function_e32739e04248b755() {
  vehicleref = vehicle::get_ref();
  vehiclebundle = level.var_a7bf93687486b5ba[vehicleref];
  self.unload_hover_offset = vehiclebundle.ai.unload_hover_offset ?? 650;
  self.speed = 65;
  self.usedpositions = [];
  self.originalspeed = self.speed;
  self.accel = 20;
  self.decel = 20;
  self.heightoffset = (0, 0, 1280);
  self setmaxpitchroll(15, 25);
  self vehicle_setspeed(self.speed, self.accel, self.decel);

  if(self.is_landed) {
    self sethoverparams(0, 0, 0);
  } else {
    self sethoverparams(50, 5, 2.5);
  }

  self setturningability(0.5);
  self setyawspeed(90, 45, 45);
  self setCanDamage(1);
  self setneargoalnotifydist(512);
  self vehicle_allowplayerstandon(0);
  self.ignorelist = [self];
  self.crashoffset = 1030;
  self.damagestate = 0;
  self.attackers = [];
  self.Ramp = function_809b5ea6d595f54c();
  thread function_110475e5cf545351();
}

function private function_110475e5cf545351() {
  self endon(#"death");
  self endon(#"crashing");
  self endon(#"hash_c73c1a9d01bbd76b");
  utility::ent_flag_wait("loaded");

  if(self.var_b69574d70876a99) {
    foreach(rider in self.riders) {
      rider hide();
    }
  }
}

function private function_2ce95df53937a04f(start_node) {
  self endon(#"death");
  self endon(#"crashing");

  for(unloadnode = start_node; isDefined(unloadnode.target); unloadnode = getvehiclenode(unloadnode.target, #targetname)) {}

  self.currentnode = unloadnode;
  ground_pos = utility::drop_to_ground(unloadnode.origin, 100, -1000);
  scenenode = {};
  scenenode.origin = ground_pos;
  scenenode.angles = unloadnode.angles;
  self.scenenode = scenenode;
  currentnode = start_node;
  animation = vehicle_ai::function_1f72bceb8e93b361();
  neworg = getstartorigin(scenenode.origin, scenenode.angles, animation);
  newangles = getstartangles(scenenode.origin, scenenode.angles, animation);
  utility::function_7c10ea82c1e305b8(#"thrusters", #"dynamic");

  while(isDefined(currentnode.target)) {
    nextnode = getvehiclenode(currentnode.target, #targetname);

    if(!isDefined(nextnode)) {
      break;
    }

    unloadorg = (neworg[0], neworg[1], 0);
    currentnodeorg = (currentnode.origin[0], currentnode.origin[1], 0);
    nextnodeorg = (nextnode.origin[0], nextnode.origin[1], 0);
    var_77b2e25bf873456d = unloadorg - currentnodeorg;
    var_b2dbfd09c0c8c8a5 = unloadorg - nextnodeorg;

    if(vectordot(var_77b2e25bf873456d, var_b2dbfd09c0c8c8a5) < 0) {
      break;
    }

    function_37a0dbe2bdc3e74d(nextnode.origin, 0, 300);
    utility::waittill_any("goal", "near_goal", "begin_evasive_maneuvers");
    currentnode = nextnode;
  }

  thread function_f4fb1090a77230c8(neworg, newangles[1], 20, 5, 5);
  utility::waittill_any("goal", "near_goal", "begin_evasive_maneuvers");
  return unloadnode;
}

function private function_25f789c66904122a(requestid, unload_node) {
  self endon(#"death");
  self endon(#"crashing");
  self waittill(#"unloading");
  self vehicle_allowplayerstandon(1);
  utility::function_7c10ea82c1e305b8(#"doors", #"open");
  thread namespace_37f5741ccbccb7a::function_7ac76e1b9d949c1e(unload_node.ground_pos, requestid);
}

function private function_e5254d8d4f8a5a67(requestid) {
  self endon(#"death");
  self endon(#"crashing");
  self waittill(#"unloaded");
  self.var_e038900b11ddf286 = 1;
  utility::function_7c10ea82c1e305b8(#"doors", #"closed");
  self vehicle_allowplayerstandon(0);
  self function_dc61b81ec6b63cc4(1);
}

function private function_36cbe4d2e7f91b9a(vtol) {
  vtol thread function_dee37bc8e7361ce3();
}

function private function_6e0c34426364e77a() {
  self endon(#"death");
  self endon(#"crashing");
  wait 4;
  function_af01aa35fba1173f();
}

function private function_3ea4c4be56083262(requestid, start_node, unload_node = undefined, riders) {
  self notify(#"hash_86ee8e43d2d01263");
  self endon(#"death");
  self endon(#"crashing");
  function_e32739e04248b755();
  thread function_6e0c34426364e77a();

  if(unload_node) {
    thread namespace_37f5741ccbccb7a::function_2ca63bc8e2eee252(requestid);
    thread function_25f789c66904122a(requestid, unload_node);
    thread function_e5254d8d4f8a5a67(requestid);
    self.deathfunc = &function_36cbe4d2e7f91b9a;

    if(!isDefined(unload_node.var_19ef9c5f3c3fe4aa)) {
      self vehphys_setdefaultmotion();
      self.choices = unload_node.choices;
      vehicle_paths::vehicle_paths_helicopter(start_node);
    }

    return;
  }

  unloadnode = function_2ce95df53937a04f(start_node);
  function_36bf1fcba47db8b4(requestid, unloadnode);
  set_speed(65, 20, 20);
  var_e6f5daf00befee81 = start_node.origin;
  childthread namespace_37f5741ccbccb7a::ai_spawn_director_heli_land(var_e6f5daf00befee81);
  utility::function_7c10ea82c1e305b8(#"thrusters", #"Horizontal");
  self vehicle_allowplayerstandon(0);
  self function_dc61b81ec6b63cc4(1);
  self waittill(#"hash_64f2d42c669910ce");
  thread function_dee37bc8e7361ce3();
}

function private function_4046a2bf961ccc3d(var_13e7c8706ce9f065, var_f0be8b8afbb209bb) {
  forward = anglesToForward(var_f0be8b8afbb209bb);
  var_87206c2adee9ca78 = 5000 * forward;
  var_87206c2adee9ca78 = (var_87206c2adee9ca78[0], var_87206c2adee9ca78[1], 0);
  var_c5476e910e375cc8 = var_13e7c8706ce9f065 + var_87206c2adee9ca78;
  return var_c5476e910e375cc8;
}

function private function_dee37bc8e7361ce3() {
  self endon(#"death", #"crashing", #"entitydeleted");
  function_8c2a315d8034a283();
  endpoint = function_4046a2bf961ccc3d(self.origin, self.angles);
  function_37a0dbe2bdc3e74d(endpoint, 1, 50, 0);
  utility::waittill_any("goal", "near_goal", "begin_evasive_maneuvers");
  function_4b939ee7049a6c6b();
}

function private function_2b4985a697ae48e8(rider) {
  animpos = vehicle_aianim::anim_pos(self, rider.vehicle_position);

  if(isDefined(animpos.fastroperig) && !isDefined(self.fastroperig[animpos.fastroperig])) {
    animatemodel = vehicle_aianim::getanimatemodel();
    getoutrig_model = vehicle_aianim::getout_rigspawn(animatemodel, animpos, 1);
  }

  rider vehicle_common::setuprope();
}

function private function_36bf1fcba47db8b4(requestid, unloadnode) {
  self endon(#"death");
  self endon(#"crashing");
  self sethoverparams(0, 0, 0);
  vehicle_code::waittill_stable(unloadnode);
  self vehicle_cleardrivingstate();
  self function_d2b8ee2e1275daaf(1);
  self vehphys_forcekeyframedmotion();
  thread namespace_37f5741ccbccb7a::function_7ac76e1b9d949c1e(unloadnode, requestid);
  utility::function_7c10ea82c1e305b8(#"doors", #"open");
  var_9a90df07a9fe1a03 = vehicle_code::_vehicle_unload();

  foreach(rider in var_9a90df07a9fe1a03) {
    rider thread function_b9592a3ecabfa233(self);
  }

  self waittill(#"unloaded");
  self.var_e038900b11ddf286 = 1;
  self function_d2b8ee2e1275daaf(0);
  self vehphys_setdefaultmotion();
  self cleargoalyaw();
  function_2479114e5ee014dc(requestid);
  utility::function_7c10ea82c1e305b8(#"doors", #"closed");
}

function private function_b9592a3ecabfa233(vehicle) {
  self notify(#"hash_2e5a6ff5641ae840");
  self endon(#"hash_2e5a6ff5641ae840");

  if(!isalive(self)) {
    return;
  }

  self.lastvehicle = vehicle;
  self.var_1416dd8624fff097 = 1;
  self endon(#"death");
  self waittill(#"jumpedout");
  self.var_1416dd8624fff097 = undefined;

  if(self.lastvehicle == vehicle) {
    self.lastvehicle = undefined;
  }
}

function private load_ai(ai_group) {
  var_85774b515656d1da = 0;
  var_c3c4488040c18f01 = 0;
  usedpositions = [];
  var_11e06795610dcf30 = [];
  var_79d6377c328112e9 = [];

  foreach(rider in ai_group) {
    if(issubstr(rider.agent_type, "guild_bot")) {
      if(var_85774b515656d1da >= 2) {
        rider agent_utils::despawnagent();
        assertmsg("<dev string:x103>");
        continue;
      }

      usedpositions[var_85774b515656d1da] = 1;
      var_85774b515656d1da = function_2e588bc0f2cea05f(rider, var_85774b515656d1da);
      var_79d6377c328112e9[var_79d6377c328112e9.size] = rider;
      continue;
    }

    if(rider.var_e7dd375985ff5ff2 && rider.var_e7dd375985ff5ff2 >= 2) {
      usedpositions[rider.var_e7dd375985ff5ff2] = 1;
      var_79d6377c328112e9[var_79d6377c328112e9.size] = rider;
      function_2e588bc0f2cea05f(rider, rider.var_e7dd375985ff5ff2);

      if(rider.var_e7dd375985ff5ff2 == 5 || rider.var_e7dd375985ff5ff2 == 6) {
        var_c3c4488040c18f01++;
      }

      continue;
    }

    var_11e06795610dcf30[var_11e06795610dcf30.size] = rider;
  }

  currentseat = 2;
  vehicleclassname = vehicle_code::get_vehicle_classname();
  var_f688d258b516e02b = level.vehicle.templates.aianims[vehicleclassname].size;

  foreach(rider in var_11e06795610dcf30) {
    while(usedpositions[currentseat]) {
      currentseat++;
    }

    if(currentseat >= var_f688d258b516e02b) {
      break;
    }

    if(var_c3c4488040c18f01 < 2) {
      if(!usedpositions[5]) {
        doorindex = 5;
      } else if(!usedpositions[6]) {
        doorindex = 6;
      }

      usedpositions[doorindex] = 1;
      var_79d6377c328112e9[var_79d6377c328112e9.size] = rider;
      function_2e588bc0f2cea05f(rider, doorindex);
      var_c3c4488040c18f01++;
      continue;
    }

    usedpositions[currentseat] = 1;
    var_79d6377c328112e9[var_79d6377c328112e9.size] = rider;
    currentseat = function_2e588bc0f2cea05f(rider, currentseat);
  }

  vehicle_ai::load(var_79d6377c328112e9, 1, 1);
}

function private function_2e588bc0f2cea05f(rider, seatindex) {
  rider.script_startingposition = seatindex;
  rider.vehicle_position = rider.script_startingposition;
  rider thread namespace_37f5741ccbccb7a::function_aca6e5ab85c2cffa(int(seatindex));
  seatindex++;
  return seatindex;
}

function private function_809b5ea6d595f54c() {
  var_c2e1e07fa4abfd = self gettagorigin("tag_ramp_lower_animate");
  var_188150528118979a = self gettagangles("tag_ramp_lower_animate");
  Ramp = spawn("script_model", var_c2e1e07fa4abfd);
  Ramp.angles = var_188150528118979a;
  Ramp setModel(%"veh_sat_mil_air_vtol_buzzard_ramp_lower");
  Ramp linkTo(self, "tag_ramp_lower_animate");
  Ramp.parent = self;

  if(self.var_b69574d70876a99) {
    Ramp hide();
  }

  Ramp thread damage::monitordamage(self.maxhealth, "none", &function_16e6097399a5dc2c, &function_16e6097399a5dc2c, 1);
  return Ramp;
}

function function_16e6097399a5dc2c(damagedata) {
  vtol = self.parent;

  if(!vtol) {
    return 0;
  }

  damage = damagedata.damage;

  if(damage <= 0) {
    return damage;
  }

  hitloc = damagedata.hitloc ?? "none";
  vtol[[level.vehicles.damagecallback]](damagedata.inflictor, damagedata.attacker, damage, damagedata.idflags, damagedata.meansofdeath, damagedata.objweapon, damagedata.point, damagedata.direction_vec, hitloc, 0, 0, damagedata.tagname, damagedata.partname, damagedata.eventid);
  return damage;
}

function private function_8c2a315d8034a283() {
  if(self.var_b69574d70876a99) {
    return;
  }

  self.var_b69574d70876a99 = 1;

  if(!self getscriptablehaspart(#"vehicle_active_camo_fx")) {
    assertmsg("<dev string:x159>");
    return;
  }

  utility::function_7c10ea82c1e305b8(#"vehicle_active_camo_fx", #"camo_fx_activate");
  utility::function_7c10ea82c1e305b8(#"engine", #"off");
  utility::function_7c10ea82c1e305b8(#"blinking_lights", #"off");

  if(getdvarint(@ "hash_a21672b493458708", 0)) {
    utility::function_7c10ea82c1e305b8(#"body_damage_light", #"off");
    utility::function_7c10ea82c1e305b8(#"body_damage_medium", #"off");
    utility::function_7c10ea82c1e305b8(#"body_damage_heavy", #"off");
  }

  foreach(rider in self.riders) {
    rider hide();
  }

  if(self.Ramp) {
    self.Ramp hide();
  }

  self.var_24954f14e27b448d = 0;
  self notify(#"hash_c73c1a9d01bbd76b");
}

function private function_af01aa35fba1173f() {
  if(!self.var_b69574d70876a99) {
    return;
  }

  self.var_b69574d70876a99 = 0;

  if(!self getscriptablehaspart(#"vehicle_active_camo_fx")) {
    assertmsg("<dev string:x159>");
    return;
  }

  utility::function_7c10ea82c1e305b8(#"vehicle_active_camo_fx", #"camo_fx_deactivate");
  utility::function_7c10ea82c1e305b8(#"engine", #"on_all");
  utility::function_7c10ea82c1e305b8(#"blinking_lights", #"on");
  utility::function_7c10ea82c1e305b8(#"thrusters", #"dynamic");

  if(getdvarint(@ "hash_a21672b493458708", 0)) {
    currentdamagestate = vehicle_damage::get_state();

    switch (currentdamagestate) {
      case #"hash_d582c3286e5c390f":
        utility::function_7c10ea82c1e305b8(#"body_damage_light", #"on");
        break;
      case #"hash_c71b112fe04823d6":
        utility::function_7c10ea82c1e305b8(#"body_damage_medium", #"on");
        break;
      case #"hash_2453c9ffec9f5c20":
        utility::function_7c10ea82c1e305b8(#"body_damage_heavy", #"on");
        break;
      case #"hash_36b632947e7a6609":
      default:
        utility::function_7c10ea82c1e305b8(#"body_damage_light", #"off");
        utility::function_7c10ea82c1e305b8(#"body_damage_medium", #"off");
        utility::function_7c10ea82c1e305b8(#"body_damage_heavy", #"off");
        break;
    }
  }

  foreach(rider in self.riders) {
    rider show();
  }

  if(self.Ramp) {
    self.Ramp show();
  }

  if(!level.var_ac384fdf4664f6cc) {
    self.var_24954f14e27b448d = 1;
  }
}

function function_e8d02650e81ea5b8(key, value) {
  assert(!level.var_1a57c2b15c71dc8e.var_2c075fa23c46910f[key], "<dev string:x19b>" + key);

  foreach(var_2c075fa23c46910f in level.var_1a57c2b15c71dc8e.var_2c075fa23c46910f) {
    assert(abs(var_2c075fa23c46910f - value) > 500, "<dev string:x1e1>" + key);
  }

  level.var_1a57c2b15c71dc8e.var_2c075fa23c46910f[key] = value;
}

function function_8412c1d7c8896af1(key) {
  return level.var_1a57c2b15c71dc8e.var_2c075fa23c46910f[key] + randomintrange(int(-250), int(250));
}