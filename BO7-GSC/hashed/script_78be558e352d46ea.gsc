/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_78be558e352d46ea.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_17ecb46df92fab1;
#using script_2fe74ee229c972c3;
#using script_7b1e082b2533e255;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_roads;
#using scripts\common\vehicle_tracking;
#using scripts\mp\damage;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\sentientpoolmanager;

#namespace skill_drone_companion;

function autoexec main() {
  namespace_8b05698ba9b8c9de::function_b667da63ece9b966(#"drone_companion", &init);
}

function init() {
  utility::registersharedfunc(#"drone_companion", #"hash_f89602d29c289ca4", &function_1321989bae991e4f);
  utility::registersharedfunc(#"drone_companion", #"hash_8b7b39470f2518c2", &function_9fa013dd9c4681cb);
  utility::registersharedfunc(#"drone_companion", #"hash_4aa03f4559ac50a5", &function_c51f1692ecb73bfe);
  utility::registersharedfunc(#"drone_companion", #"hash_8698c290a2e85469", &function_23a1359020b364ea);
  callback::add(#"on_ai_killed", &function_8c5e06ee1e60aeb7);
}

function private function_1321989bae991e4f(var_337abaf6a67108d0) {
  if(var_337abaf6a67108d0.var_9f2c1496d319bef7) {
    var_337abaf6a67108d0.var_e5fa38064edcaa07 = var_337abaf6a67108d0.var_9f2c1496d319bef7 * 1000;
  }

  if(var_337abaf6a67108d0.var_bfe893e5cbc72ceb) {
    var_337abaf6a67108d0.var_854e6a42d4364673 = var_337abaf6a67108d0.var_bfe893e5cbc72ceb * 1000;
  }
}

function private function_9fa013dd9c4681cb(var_337abaf6a67108d0) {
  assert(var_337abaf6a67108d0.var_e3a33a48e9428509, "<dev string:x24>");
  assert(var_337abaf6a67108d0.var_56b4fe85aff71e97, "<dev string:x58>");
  assert(var_337abaf6a67108d0.var_dd9e21cac2fe18d3, "<dev string:x8f>");
  assert(var_337abaf6a67108d0.var_2a9d98d1449ebe10, "<dev string:xc4>");
  assert(var_337abaf6a67108d0.var_bfaad1d177706108, "<dev string:xfa>");
  assert(var_337abaf6a67108d0.var_e5053155f53071f8, "<dev string:x12e>");
  assert(var_337abaf6a67108d0.var_dac9bca6f181ec91, "<dev string:x176>");
  assert(var_337abaf6a67108d0.var_c35cfcb60885743e, "<dev string:x1bc>");
  assert(var_337abaf6a67108d0.var_717add2864ffb021, "<dev string:x1f0>");
  assert(var_337abaf6a67108d0.var_6d23ca33df9082ac, "<dev string:x229>");
  assert(var_337abaf6a67108d0.var_7da5af163ee74928, "<dev string:x25a>");
  assert(var_337abaf6a67108d0.var_272a663c7a820a95, "<dev string:x28d>");
  assert(var_337abaf6a67108d0.var_affbf8d02162a105, "<dev string:x2c6>");
  assert(var_337abaf6a67108d0.var_a56db147d4a00501, "<dev string:x2ff>");
  assert(var_337abaf6a67108d0.var_9b46cad3b4e86bf0, "<dev string:x33b>");
  assert(var_337abaf6a67108d0.var_610fd1e6d75f95e0, "<dev string:x379>");
  assert(var_337abaf6a67108d0.var_35370ebf0aa354f9, "<dev string:x3ba>");
  assert(var_337abaf6a67108d0.var_a19009c12b6693f8, "<dev string:x3fb>");
  assert(var_337abaf6a67108d0.var_483879bbd76fcbcb, "<dev string:x431>");
  assert(var_337abaf6a67108d0.var_9b70776f091b2dd8, "<dev string:x467>");
  assert(var_337abaf6a67108d0.var_535d0f2cedae5095, "<dev string:x49a>");
  assert(var_337abaf6a67108d0.var_f4b9502716dc6cdb, "<dev string:x4d5>");
  assert(var_337abaf6a67108d0.var_f4eb1a6d4f54c45b, "<dev string:x513>");
  assert(var_337abaf6a67108d0.var_29e0d75cb1e81d03, "<dev string:x551>");
  assert(var_337abaf6a67108d0.var_1649c58c8ac04535, "<dev string:x58d>");
  assert(var_337abaf6a67108d0.var_9b414d1200306b42, "<dev string:x5c4>");
  assert(var_337abaf6a67108d0.var_e5fa38064edcaa07, "<dev string:x600>");
  assert(var_337abaf6a67108d0.var_854e6a42d4364673, "<dev string:x63e>");
  assert(var_337abaf6a67108d0.var_166ed755fce4a9e8, "<dev string:x674>");
  assert(var_337abaf6a67108d0.var_9cfa43646b6e25fb, "<dev string:x6af>");
  assert(var_337abaf6a67108d0.var_f419a85f98a488ed, "<dev string:x6ee>");
  assert(var_337abaf6a67108d0.var_c8a556a588250e45, "<dev string:x72a>");
  assert(var_337abaf6a67108d0.var_9ef0ba4b578d416b, "<dev string:x76e>");
  assert(var_337abaf6a67108d0.var_51524d6eb8c2f483, "<dev string:x7b0>");
  assert(var_337abaf6a67108d0.var_d53f8f48b1beb402, "<dev string:x7eb>");
  assert(var_337abaf6a67108d0.var_5f889be4e54da2cf, "<dev string:x82a>");
  assert(var_337abaf6a67108d0.var_89fe55f45a242f06, "<dev string:x869>");
  assert(var_337abaf6a67108d0.var_fbe614c0ffad5a64, "<dev string:x8ac>");
  assert(var_337abaf6a67108d0.var_ae6747c960b78a7f, "<dev string:x8ec>");
  assert(var_337abaf6a67108d0.var_f2a301fbb057f7e1, "<dev string:x930>");
  assert(var_337abaf6a67108d0.var_9e69f5ff04932bda, "<dev string:x96a>");
  assert(var_337abaf6a67108d0.var_9986e5c8ac206511, "<dev string:x9aa>");

  if(var_337abaf6a67108d0.var_be811cda862af307) {
    assert(var_337abaf6a67108d0.var_eb8ff29ee313f7a1, "<dev string:x9ee>");
    assert(var_337abaf6a67108d0.var_a355fc7afb8aa8da, "<dev string:xa25>");
  }

  self.var_589b85476f3adda3 = {
    #var_38ab74b0227b60d6: [], #var_fbde591a2641e256: 0, #var_ca65ce17ab13e012: undefined, #bundle: var_337abaf6a67108d0
  };

  if(!callback::exists(#"hash_2346898712859996", &function_613b69355f0a964)) {
    callback::add(#"hash_2346898712859996", &function_613b69355f0a964);
  }

  if(getdvarint(@ "hash_2ba111b51df809fc", 0)) {
    thread function_35dbec12ee857763(var_337abaf6a67108d0);
  }

  return true;
}

function private function_8c5e06ee1e60aeb7(params) {
  attacker = params.eattacker;
  var_da55798eb12048a0 = attacker.var_589b85476f3adda3;

  if(!var_da55798eb12048a0 || var_da55798eb12048a0.var_ca65ce17ab13e012) {
    return;
  }

  bundle = var_da55798eb12048a0.bundle;
  current_time = gettime();
  var_f24cb827ddded220 = current_time < var_da55798eb12048a0.var_fbde591a2641e256 + bundle.var_854e6a42d4364673;

  if(var_da55798eb12048a0.var_fbde591a2641e256 && var_f24cb827ddded220) {
    return;
  }

  if(bundle.var_4ce3646937d5ca43 && attacker function_b44b73fa6251ea51(params)) {
    return;
  }

  var_da55798eb12048a0.var_38ab74b0227b60d6[var_da55798eb12048a0.var_38ab74b0227b60d6.size] = current_time;

  if(bundle.var_e5fa38064edcaa07) {
    var_d30e5c3d1ae57c0d = current_time - bundle.var_e5fa38064edcaa07;
    var_d6c77036808a7aa = [];

    foreach(timestamp in var_da55798eb12048a0.var_38ab74b0227b60d6) {
      if(timestamp >= var_d30e5c3d1ae57c0d) {
        var_d6c77036808a7aa[var_d6c77036808a7aa.size] = timestamp;
      }
    }

    var_da55798eb12048a0.var_38ab74b0227b60d6 = var_d6c77036808a7aa;
  }

  if(var_da55798eb12048a0.var_38ab74b0227b60d6.size >= bundle.var_9b414d1200306b42) {
    attacker function_fde86d5fe729751d(var_da55798eb12048a0, bundle);
    var_da55798eb12048a0.var_38ab74b0227b60d6 = [];
  }
}

function private function_35dbec12ee857763(bundle) {
  self endon(#"death_or_disconnect", #"hash_9046e760d4df76a6");
  var_da55798eb12048a0 = self.var_589b85476f3adda3;

  while(true) {
    var_7a45497f61c23f35 = 0;

    if(var_da55798eb12048a0.var_fbde591a2641e256) {
      var_f3fc960cfe1a56c6 = gettime() - var_da55798eb12048a0.var_fbde591a2641e256;
      var_7a45497f61c23f35 = max(0, bundle.var_854e6a42d4364673 - var_f3fc960cfe1a56c6);
    }

    self iprintlnbold("<dev string:xa62>" + var_7a45497f61c23f35 * 0.001);
    wait 1;
  }
}

function private function_c51f1692ecb73bfe(var_337abaf6a67108d0) {
  self notify(#"hash_9046e760d4df76a6");
  drone = self.var_589b85476f3adda3.var_ca65ce17ab13e012;

  if(drone) {
    drone thread function_d69c10fcebdeedba();
  }

  if(callback::exists(#"hash_2346898712859996", &function_613b69355f0a964)) {
    callback::remove(#"hash_2346898712859996", &function_613b69355f0a964);
  }

  self.var_589b85476f3adda3 = undefined;
}

function private function_613b69355f0a964(params) {
  inflictor = params.einflictor;
  victim = params.victim;

  if(!inflictor || !isPlayer(victim) || !player_utility::isfriendly(inflictor.team, victim)) {
    return;
  }

  var_7840b365d4ae4bb9 = self.var_589b85476f3adda3.var_ca65ce17ab13e012;
  var_ce11626307b5908f = var_7840b365d4ae4bb9.turret;
  var_ad676164a532aab0 = inflictor.targetname == "skill_drone_companion" || inflictor == var_ce11626307b5908f;

  if(var_ad676164a532aab0) {
    params.idamage = 0;
  }
}

function private function_fde86d5fe729751d(var_da55798eb12048a0, bundle) {
  spawn_origin = function_7dcd5a9f676027b(bundle);

  if(!spawn_origin) {
    return;
  }

  spawn_data = {
    #modelname: bundle.var_dd9e21cac2fe18d3, #vehicletype: bundle.var_56b4fe85aff71e97, #targetname: "skill_drone_companion", #angles: (0, self getplayerangles()[1], 0), #origin: spawn_origin
  };
  var_b6b8af0e3de481af = {};
  var_72a2e6ecfd3c8b75 = vehicle_tracking::spawn_vehicle(spawn_data, var_b6b8af0e3de481af);

  if(!var_72a2e6ecfd3c8b75) {
    assert(var_72a2e6ecfd3c8b75, "<dev string:xa7f>");
    return;
  }

  function_2d46bf2b7730202b(var_72a2e6ecfd3c8b75, var_da55798eb12048a0, bundle);
  var_72a2e6ecfd3c8b75 setscriptablepartstate(bundle.var_51524d6eb8c2f483, bundle.var_d53f8f48b1beb402, 0);
  var_72a2e6ecfd3c8b75 setscriptablepartstate(bundle.var_166ed755fce4a9e8, bundle.var_9cfa43646b6e25fb, 0);
  var_da55798eb12048a0.var_ca65ce17ab13e012 = var_72a2e6ecfd3c8b75;
  thread function_c6e2f0303763f3f5(var_72a2e6ecfd3c8b75, bundle);
}

function private function_7dcd5a9f676027b(bundle) {
  player_pos = self.origin;
  forward_vector = anglesToForward(self getplayerangles());
  trace_start = self getEye();
  current_angle = bundle.var_6d23ca33df9082ac;
  var_46f55ab0c22fe66b = 20;
  var_4d020ff6a53caedb = 4;

  for(i = 0; i < var_4d020ff6a53caedb; i++) {
    spawn_angles = (0, current_angle, 0);
    var_b8a8aa974e628787 = rotatevector(forward_vector, spawn_angles * -1);
    var_41dc13623b70103a = player_pos + vectorNormalize(var_b8a8aa974e628787) * bundle.var_c35cfcb60885743e + (0, 0, bundle.var_717add2864ffb021);
    result = trace::ray_trace(trace_start, var_41dc13623b70103a, self, undefined, 0, 0, 0, undefined, self.team);

    if(result["fraction"] > 0.9) {
      return var_41dc13623b70103a;
    } else {
      debugstar(result["<dev string:xaa7>"], (1, 0, 0), 100, "<dev string:xab0>");
    }

    current_angle += var_46f55ab0c22fe66b;
  }
}

function private function_2d46bf2b7730202b(drone, var_da55798eb12048a0, bundle) {
  drone.targetname = "skill_drone_companion";
  drone.owner = self;
  drone.team = self.team;
  drone setotherent(self);
  drone setvehicleteam(self.team);
  vehicle_occupancy::register_instance(drone);
  drone vehicle_damage::set_can_damage(1);
  drone enableaimassist();
  drone enableplayermarks(#"air_killstreak");

  if(level.teambased) {
    drone filteroutplayermarks(self.team);
  } else {
    drone filteroutplayermarks(self);
  }

  drone sentientpoolmanager::registersentient("Drone", self);
  drone function_ebe1c45c9667070b(self);
  drone thread damage::monitordamage(drone.maxhealth, "hitequip", &function_631adee9b13ab24e, &function_55f7469d9cc19fbb, 0, undefined, undefined, 0);
  drone function_22ea2ea0c1da80f4(bundle);
  function_b5c9c37cd08d88a7(drone, bundle);
  function_a56384645868237a(drone, bundle);
  function_2b5ee02bcceec4cf(drone, bundle);
  drone thread function_e30921e70eefe6ac(self, bundle);
  drone thread function_438c02f614cccd19(self, bundle);
  drone thread function_b290501e20b2596b();
  drone thread vehicle_roads::watch_stuck();
  drone thread vehicle_roads::watch_interrupt();
  drone thread function_6830ce310fe742ff();
  drone thread function_e73353dea1a11e66(self, bundle);
  drone.var_7316d111af7090c5 = 1;
  vehicle_tracking::register_instance(drone);
}

function private function_22ea2ea0c1da80f4(bundle) {
  if(!self hascomponent("p2p")) {
    self addcomponent("p2p");
  }

  if(!self hascomponent("path")) {
    self addcomponent("path");
  }

  height_offset = bundle.var_9b70776f091b2dd8;
  speed_mph = self vehicle_gettopspeedforward(1);
  self vehicle_setspeed(speed_mph);
  self function_eb88c4e66edbc855("p2p", "manualSpeed", utility::mph_to_ips(speed_mph));
  self function_eb88c4e66edbc855("p2p", "checkStuck", 1);
  self function_eb88c4e66edbc855("p2p", "stuckDistanceThreshold", 5);
  self function_eb88c4e66edbc855("p2p", "automaticFast", 0);
  self function_eb88c4e66edbc855("p2p", "goalThreshold", 30);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedThreshold", 2);
  self function_eb88c4e66edbc855("p2p", "automaticFastTopspeedFraction", 1);
  self function_eb88c4e66edbc855("p2p", "steeringMultiplier", 1);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
  self function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 2);
  self function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentEnable", 1);
  self function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentInfluenceRange", 40);
  self function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputEnable", 1);
  self function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputSlowDownDistance", 2);
  self function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightEnable", 1);
  self function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightThreshold", 2);
  self function_eb88c4e66edbc855("path", "advanceOnStart", 1);
  self function_eb88c4e66edbc855("path", "navSplinePathHeightOffset", height_offset);
  self function_eb88c4e66edbc855("path", "radiusToStep", 125);
  self function_eb88c4e66edbc855("path", "warpOnStart", 1);
  self function_eb88c4e66edbc855("path", "useManualSpeed", 1);
  self function_eb88c4e66edbc855("path", "navSplineUseDroneStepMethod", 1);
  self function_eb88c4e66edbc855("path", "stepSpeedFactor", 0);
  self function_eb88c4e66edbc855("path", "stepProximityFactor", 0);
  forward_dir = anglesToForward(self.owner getplayerangles());
  var_f97304b5ae54d2ef = getclosestpointonnavmesh(self.owner.origin + forward_dir * bundle.var_535d0f2cedae5095);

  if(!isDefined(var_f97304b5ae54d2ef)) {
    var_f97304b5ae54d2ef = getclosestpointonnavmesh(self.owner.origin);
  }

  if(var_f97304b5ae54d2ef) {
    self.destination = var_f97304b5ae54d2ef;
    function_2a6572d7207259d5();
  }
}

function private function_b5c9c37cd08d88a7(drone, bundle) {
  turret = spawnturret("misc_turret", drone.origin, bundle.var_7da5af163ee74928);
  turret setModel(bundle.var_272a663c7a820a95);
  turret.angles = drone.angles;
  turret linkTo(drone);
  turret turretfireenable();
  turret setdefaultdroppitch(0);
  turret setmode("manual");
  turret setnodeploy(1);
  turret maketurretinoperable();
  turret setusableenabled(0);
  turret setturretteam(self.team);
  turret.team = self.team;
  turret setturretowner(self);
  turret setotherent(self);
  turret.owner = self;
  turret.var_7ee4a7c2b172b5a7 = 1;
  drone.turret = turret;
}

function private function_e30921e70eefe6ac(owner, bundle) {
  self endon(#"death");
  owner endon(#"death_or_disconnect");
  level endon(#"game_ended");
  waitframe();
  self.turret laseroff();

  while(true) {
    target = function_cd54e45808e43fd2(bundle.var_affbf8d02162a105);

    if(target) {
      turret_fire(target, bundle.var_9b46cad3b4e86bf0, bundle.var_610fd1e6d75f95e0, bundle);
      self setscriptablepartstate(bundle.var_f419a85f98a488ed, bundle.var_c8a556a588250e45, 0);
      wait bundle.var_a56db147d4a00501;
      continue;
    }

    self.turret cleartargetentity();
    self.turret laseroff();
    self setscriptablepartstate(bundle.var_f419a85f98a488ed, bundle.var_9ef0ba4b578d416b, 0);
    wait bundle.var_35370ebf0aa354f9;
  }
}

function private function_cd54e45808e43fd2(var_a7c29cfa649167e0) {
  var_fdc5e4472f1e2a76 = function_b9b04a8721b782fc(var_a7c29cfa649167e0);
  closest_target = undefined;
  closest_dist_sq = var_a7c29cfa649167e0 * var_a7c29cfa649167e0;

  foreach(ai in var_fdc5e4472f1e2a76) {
    dist_sq = distancesquared(self.origin, ai.origin);

    if(dist_sq >= closest_dist_sq) {
      continue;
    }

    target_pos = ai getEye() ?? ai.origin;
    var_690ede875f46312 = trace::ray_trace_passed(self.origin, target_pos, [self, self.turret, ai]);

    if(!var_690ede875f46312) {
      continue;
    }

    closest_target = ai;
    closest_dist_sq = dist_sq;
  }

  return closest_target;
}

function private function_b9b04a8721b782fc(radius) {
  var_fdc5e4472f1e2a76 = getaiarrayinradius(self.origin, radius);
  var_4181133b64550dd7 = [];

  foreach(ai in var_fdc5e4472f1e2a76) {
    if(ai.team == self.team) {
      continue;
    }

    if(ai ai::get_ignoreme()) {
      continue;
    }

    var_4181133b64550dd7[var_4181133b64550dd7.size] = ai;
  }

  return var_4181133b64550dd7;
}

function private turret_fire(target, rounds, var_d997b48e53abf122, bundle) {
  self endon(#"death");
  self.turret endon(#"death", #"entitydeleted");

  if(!self.turret) {
    return;
  }

  self.turret laseron();

  for(i = 0; i < rounds; i++) {
    if(!isalive(target)) {
      self.turret cleartargetentity();
      self.turret laseroff();
      break;
    }

    target_loc = target gettagorigin("j_spine4", 1) ?? target.origin;
    height_offset = target_loc - target.origin;
    self.turret snaptotargetentity(target, height_offset);
    function_2455aed2ef78af6d(target, bundle);
    self.turret shootturret();
    wait var_d997b48e53abf122;
  }
}

function private function_2455aed2ef78af6d(target, bundle) {
  if(!isalive(target)) {
    return;
  }

  if(!bundle.var_be811cda862af307) {
    return;
  }

  if(!utility::issharedfuncdefined(#"skills", #"hash_79530ea7319d30d6")) {
    return;
  }

  owner = self.owner;
  var_7bf66648a3f62aa9 = {
    #var_30d1e904fc7d78db: #"drone_companion", #cooldown: bundle.var_eb8ff29ee313f7a1, #var_3b55b60765b98d29: [], #var_37be93f6c213c614: bundle.var_cf30bdd7c98de8d3 ?? [], #objweapon: self.turret function_aa407dc4c571d4a4(), #partname: "", #modelindex: 0, #timeoffset: 0, #shitloc: "", #vdir: (0, 0, 0), #vpoint: target.origin, #idflags: 0, #idamage: 0, #inflictor: owner, #probability: bundle.var_be811cda862af307, #player: owner
  };
  var_c04e417f8531bdb5 = bundle.var_a355fc7afb8aa8da;

  if(var_c04e417f8531bdb5 >= 1) {
    var_7bf66648a3f62aa9.var_3b55b60765b98d29[var_7bf66648a3f62aa9.var_3b55b60765b98d29.size] = 1;
  }

  if(var_c04e417f8531bdb5 >= 2) {
    var_7bf66648a3f62aa9.var_3b55b60765b98d29[var_7bf66648a3f62aa9.var_3b55b60765b98d29.size] = 2;
  }

  if(var_c04e417f8531bdb5 >= 3) {
    var_7bf66648a3f62aa9.var_3b55b60765b98d29[var_7bf66648a3f62aa9.var_3b55b60765b98d29.size] = 3;
  }

  target utility::callsharedfunc(#"skills", #"hash_79530ea7319d30d6", var_7bf66648a3f62aa9);
}

function private function_e73353dea1a11e66(owner, bundle) {
  self endon(#"death");
  owner endon(#"death_or_disconnect");
  level endon(#"game_ended");
  self.var_b65c34a3a9fe452d = 0;

  while(true) {
    self.var_b65c34a3a9fe452d = owner function_7e9517507815b29e(bundle);
    wait 1;
  }
}

function private function_7e9517507815b29e(bundle) {
  if(vehicle::is_in_vehicle()) {
    return true;
  }

  if(!self isonground()) {
    ground_pos = getgroundposition(self.origin, 1);

    if(self.origin[2] - ground_pos[2] > bundle.var_2a9d98d1449ebe10) {
      return true;
    }
  }

  return false;
}

function private function_438c02f614cccd19(owner, bundle) {
  self endon(#"death");
  owner endon(#"death_or_disconnect");
  level endon(#"game_ended");
  var_b17eac42ad8757f8 = owner getplayerangles()[1];
  var_ca1b38cd212b2326 = 1;

  while(true) {
    target_yaw = owner getplayerangles()[1];
    yaw_diff = angleclamp180(target_yaw - var_b17eac42ad8757f8);
    var_b17eac42ad8757f8 = angleclamp180(var_b17eac42ad8757f8 + yaw_diff * 0.15);
    forward_dir = anglesToForward((0, var_b17eac42ad8757f8, 0));
    var_a1849fed5071da3b = owner function_5a47f0ed8782463e(forward_dir, bundle.var_535d0f2cedae5095, bundle.var_9b70776f091b2dd8);

    if(!var_a1849fed5071da3b) {
      wait bundle.var_29e0d75cb1e81d03;
      continue;
    }

    if(self.var_b65c34a3a9fe452d) {
      self vehicle_setspeed(0);
      wait bundle.var_29e0d75cb1e81d03;
      continue;
    }

    distance = distance2d(self.origin, var_a1849fed5071da3b);

    if(distance >= bundle.var_f4b9502716dc6cdb) {
      function_8b3525c0b2f790d6(owner, bundle, var_a1849fed5071da3b);
    }

    speed_mph = self vehicle_gettopspeedforward(1);
    self vehicle_setspeed(speed_mph);

    if(distance > bundle.var_f4eb1a6d4f54c45b) {
      self.destination = var_a1849fed5071da3b;
      function_2a6572d7207259d5();

      if(var_ca1b38cd212b2326) {
        self function_eb88c4e66edbc855("path", "warpOnStart", 0);
        var_ca1b38cd212b2326 = 0;
      }

      utility::waittill_any_timeout(5, "reached_end_node", "companion_repath");
    } else {
      wait 2;
      var_39c6652846080d05 = randomfloatrange(0, 360);
      var_36d381799ba5c415 = anglesToForward((0, var_39c6652846080d05, 0));
      var_7495c57179e604d6 = getclosestpointonnavmesh(var_a1849fed5071da3b + var_36d381799ba5c415 * bundle.var_1649c58c8ac04535);

      if(var_7495c57179e604d6) {
        self.destination = var_7495c57179e604d6;
        function_2a6572d7207259d5();
        utility::waittill_any_timeout(5, "reached_end_node", "companion_repath");
      }
    }

    wait bundle.var_29e0d75cb1e81d03;
  }
}

function private function_8b3525c0b2f790d6(owner, bundle, var_a1849fed5071da3b) {
  function_340c128be0178820(bundle);
  self vehicle_setspeed(0);
  self.origin = var_a1849fed5071da3b + (0, 0, bundle.var_9b70776f091b2dd8);
  self.angles = (0, vectortoyaw(owner.origin - self.origin), 0);
  speed_mph = self vehicle_gettopspeedforward(1);
  self vehicle_setspeed(speed_mph);
  wait 1;
  function_f317472afdb56793(bundle);
}

function private function_5a47f0ed8782463e(forward_dir, var_40134e4180855a35, height) {
  right_dir = (forward_dir[1] * -1, forward_dir[0], 0);
  var_f5b80e3943f71889 = (forward_dir[0] * -1, forward_dir[1] * -1, 0);
  left_dir = (forward_dir[1], forward_dir[0] * -1, 0);
  eye_pos = self getEye();
  offsets = [];
  offsets[0] = forward_dir * var_40134e4180855a35 + right_dir * var_40134e4180855a35 * 0.2;
  offsets[1] = forward_dir * var_40134e4180855a35;
  offsets[2] = right_dir * var_40134e4180855a35;
  offsets[3] = left_dir * var_40134e4180855a35;
  offsets[4] = var_f5b80e3943f71889 * var_40134e4180855a35;

  for(i = 0; i < offsets.size; i++) {
    var_4d7d4fdebb3384d2 = getclosestpointonnavmesh(self.origin + offsets[i]);

    if(!var_4d7d4fdebb3384d2) {
      continue;
    }

    if(trace::ray_trace_passed(eye_pos, var_4d7d4fdebb3384d2 + (0, 0, height), self)) {
      return var_4d7d4fdebb3384d2;
    }
  }

  return getclosestpointonnavmesh(self.origin);
}

function private function_2a6572d7207259d5() {
  forward_vector = anglesToForward(self.angles);
  start_position = getclosestpointonnavmesh(self.origin);

  if(!start_position) {
    return;
  }

  goal_position = self.destination;
  var_b0afbe385bf12ec3 = distance(start_position, goal_position);
  var_acd1d0de24cfedd6 = 50;

  if(var_b0afbe385bf12ec3 < 500) {
    var_acd1d0de24cfedd6 = var_b0afbe385bf12ec3 / 10;
  }

  var_9efaf4c442dd3967 = self findsplinepath(start_position, goal_position, 200, 500, var_acd1d0de24cfedd6, forward_vector, (0, 0, 0), 50, 0.25, 0, "drone", "human", 1, 1);

  if(!var_9efaf4c442dd3967) {
    var_9efaf4c442dd3967 = self findsplinepath(start_position, goal_position, 200, 500, var_acd1d0de24cfedd6, forward_vector, (0, 0, 0), 50, 0.25, 1, "drone", "human", 1, 1);
  }

  if(!var_9efaf4c442dd3967) {
    wait 0.5;
    self notify(#"companion_repath");
    return;
  }
}

function private function_b290501e20b2596b() {
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");

  while(true) {
    ground_pos = getclosestpointonnavmesh(self.owner.origin) ?? self.owner.origin;
    function_32c6b72c11005722(ground_pos, 150);

    if(self.destination) {
      var_dd2a2d1f98740710 = vectorNormalize(self.destination - ground_pos);
      var_cf549e4ea2922063 = getclosestpointonnavmesh(ground_pos + var_dd2a2d1f98740710 * 200);

      if(var_cf549e4ea2922063) {
        function_32c6b72c11005722(var_cf549e4ea2922063, 150);
      }
    }

    waitframe();
  }
}

function private function_32c6b72c11005722(position, radius) {
  var_c7bc9bb8da149f4a = getentitylessscriptablearray(undefined, undefined, position, radius, "door");

  foreach(door in var_c7bc9bb8da149f4a) {
    if(door.origin && abs(door.origin[2] - position[2]) > 72) {
      continue;
    }

    if(door.var_395c22e69066741d) {
      door.var_395c22e69066741d notify(#"trigger", self);
      continue;
    }

    if(door.var_e958f5af05f687d1) {
      door.var_e958f5af05f687d1 notify(#"trigger", self);
    }
  }

  var_6e39d2e37964ad1d = function_6cf720856f2ecd74(position, radius);

  if(isDefined(var_6e39d2e37964ad1d) && var_6e39d2e37964ad1d isscriptableinstance() && var_6e39d2e37964ad1d scriptabledoorisclosed() && !var_6e39d2e37964ad1d function_4f79c45e0fd47b7f()) {
    if(abs(var_6e39d2e37964ad1d.origin[2] - position[2]) <= 72) {
      var_6e39d2e37964ad1d scriptabledooropen("away", position);
    }
  }
}

function private function_6830ce310fe742ff() {
  self endon(#"death");
  self.owner endon(#"death_or_disconnect");

  while(true) {
    utility::waittill_any("vehicleNavSplineInterrupted", "vehicleStuckNavSpline");
    self notify(#"companion_repath");
    waitframe();
  }
}

function private function_d69c10fcebdeedba() {
  level endon(#"game_ended");

  if(self.var_f5f1b20ac38e79fa) {
    return;
  }

  self.var_f5f1b20ac38e79fa = 1;
  var_da55798eb12048a0 = self.owner.var_589b85476f3adda3;
  bundle = var_da55798eb12048a0.bundle;
  var_da55798eb12048a0.var_ca65ce17ab13e012 = undefined;
  var_da55798eb12048a0.var_fbde591a2641e256 = gettime();
  self setCanDamage(0);
  self notify(#"death");
  enemy_ai = function_b9b04a8721b782fc(bundle.var_483879bbd76fcbcb);

  foreach(enemy in enemy_ai) {
    attacker = isalive(self.owner) ? self.owner : self;
    enemy dodamage(bundle.var_a19009c12b6693f8, self.origin, attacker, self, "MOD_EXPLOSIVE", bundle.var_7da5af163ee74928, "torso_upper");
  }

  self.var_c0b2e8ebae7fced0 = &function_d49326ad58d3e5d;
  self radiusdamage(self.origin, bundle.var_483879bbd76fcbcb, bundle.var_a19009c12b6693f8, 1, attacker, "MOD_MELEE", "<explicitweaponnone>", 1);
  self.var_c0b2e8ebae7fced0 = undefined;
  self.var_7316d111af7090c5 = undefined;
  self notify(#"death");
  self setscriptablepartstate(bundle.var_5f889be4e54da2cf, bundle.var_89fe55f45a242f06, 0);
  wait 0.5;
  function_b77e97961aa4eabf();
}

function private function_d49326ad58d3e5d(vehicle) {
  if(!isalive(self.owner)) {
    return false;
  }

  if(self.owner player_utility::function_cb195d25060312a(vehicle)) {
    return true;
  }

  if(self.owner player_utility::function_36e9830807a5007(vehicle)) {
    return true;
  }

  if(self.owner player_utility::function_452d7021e128ff08(vehicle)) {
    return true;
  }

  return false;
}

function private function_340c128be0178820(bundle) {
  self setscriptablepartstate(bundle.var_166ed755fce4a9e8, #"off", 0);
  self setscriptablepartstate(bundle.var_f419a85f98a488ed, #"off", 0);
  self setscriptablepartstate(bundle.var_fbe614c0ffad5a64, #"off", 0);
  self setscriptablepartstate(bundle.var_9e69f5ff04932bda, #"off", 0);
  namespace_afd630c962d60666::function_9b4053e9dd5084eb(self);
}

function private function_f317472afdb56793(bundle) {
  self setscriptablepartstate(bundle.var_166ed755fce4a9e8, bundle.var_9cfa43646b6e25fb, 0);
  self setscriptablepartstate(bundle.var_f419a85f98a488ed, bundle.var_9ef0ba4b578d416b, 0);
  namespace_afd630c962d60666::function_9022369d3fc8a419(self);
}

function private function_a56384645868237a(drone, bundle) {
  drone.var_e862e750bff7c7bd = function_6ae004ca2f6fdaca(drone, 255, 255, 0, 1, bundle);
  objidpoolmanager::objective_playermask_addshowplayer(drone.var_e862e750bff7c7bd, self);
}

function private function_23a1359020b364ea(var_337abaf6a67108d0) {
  return [var_337abaf6a67108d0.var_7da5af163ee74928];
}

function private function_2b5ee02bcceec4cf(drone, bundle) {
  drone.var_90d7a1100df2c968 = function_6ae004ca2f6fdaca(drone, 0, 128, 255, 0, bundle);
  var_538c0694c880e740 = squad_utility::getsquadmembers();

  foreach(member in var_538c0694c880e740) {
    if(member != self) {
      objidpoolmanager::objective_playermask_addshowplayer(drone.var_90d7a1100df2c968, member);
    }
  }
}

function private function_6ae004ca2f6fdaca(drone, var_2d76031cce57d636, var_2d75f81cce57be05, var_2d75f31cce57b306, var_cec2ae9c5f79aaa6, bundle) {
  objective_id = objidpoolmanager::requestobjectiveid(0);
  var_b862b7ade8aec0ec = var_cec2ae9c5f79aaa6 ? "current" : "invisible";
  objidpoolmanager::objective_add_objective(objective_id, var_b862b7ade8aec0ec, drone.origin, bundle.var_bfaad1d177706108, "icon_regular");
  objidpoolmanager::update_objective_setzoffset(objective_id, 20);
  objidpoolmanager::update_objective_setbackground(objective_id, 1);
  function_e79ad5f5fb225e7c(objective_id, var_cec2ae9c5f79aaa6);
  objidpoolmanager::objective_playermask_hidefromall(objective_id);
  objidpoolmanager::function_373aaf492aabde6f(objective_id, var_2d76031cce57d636, var_2d75f81cce57be05, var_2d75f31cce57b306, 1);
  objidpoolmanager::objective_showdistance(objective_id, 0);
  objidpoolmanager::update_objective_onentity(objective_id, drone);
  objidpoolmanager::objective_set_play_intro(objective_id, var_cec2ae9c5f79aaa6);
  objidpoolmanager::function_79ca076cf9eccbd9(objective_id, !var_cec2ae9c5f79aaa6);

  if(!var_cec2ae9c5f79aaa6) {
    objidpoolmanager::function_de3fb937d4f45f38(objective_id, bundle.var_e5053155f53071f8, bundle.var_dac9bca6f181ec91);
  }

  return objective_id;
}

function private function_436e5f75846c3813() {
  if(self.var_e862e750bff7c7bd) {
    objidpoolmanager::returnobjectiveid(self.var_e862e750bff7c7bd);
    self.var_e862e750bff7c7bd = undefined;
  }

  if(self.var_90d7a1100df2c968) {
    objidpoolmanager::returnobjectiveid(self.var_90d7a1100df2c968);
    self.var_90d7a1100df2c968 = undefined;
  }
}

function private function_689affbb7559663e() {
  if(self.turret) {
    self.turret laseroff();
    self.turret delete();
    self.turret = undefined;
  }
}

function private function_c6e2f0303763f3f5(drone, bundle) {
  self endon(#"hash_9046e760d4df76a6");
  drone endon(#"death");
  utility::waittill_any_timeout(bundle.var_e3a33a48e9428509, "death_or_disconnect");
  drone thread function_d69c10fcebdeedba();
}

function private function_55f7469d9cc19fbb(params) {
  if(!params.attacker) {
    return params.damage;
  }

  bundle = self.owner.var_589b85476f3adda3.bundle;
  self setscriptablepartstate(bundle.var_9e69f5ff04932bda, bundle.var_9986e5c8ac206511, 0);
  var_ede25c242323d9c = self.damagetaken + params.damage;
  var_c909fbebaabdb857 = 1 - var_ede25c242323d9c / self.maxhealth;

  if(!self.var_61b0305108acb8a2 && var_c909fbebaabdb857 <= bundle.var_f2a301fbb057f7e1) {
    self.var_61b0305108acb8a2 = 1;
    self setscriptablepartstate(bundle.var_fbe614c0ffad5a64, bundle.var_ae6747c960b78a7f, 0);
  }

  return params.damage;
}

function private function_631adee9b13ab24e(damage_data) {
  thread function_d69c10fcebdeedba();
}

function private function_ebe1c45c9667070b(owner) {
  if(owner.var_f6ce3f6c3c2ead86.bundle.var_1127434ea7296f8) {
    self.health = owner.var_f6ce3f6c3c2ead86.bundle.var_1127434ea7296f8;
  }

  self.maxhealth = self.health;
}

function private function_b77e97961aa4eabf() {
  function_436e5f75846c3813();
  function_689affbb7559663e();
  sentientpoolmanager::unregistersentient();
  vehicle_occupancy::deregister_instance(self);
  vehicle_tracking::deregister_instance(self);
  vehicle_tracking::delete_vehicle(self);
}

function private function_b44b73fa6251ea51(dmg_struct) {
  if(dmg_struct.smeansofdeath != "MOD_CRUSH") {
    return false;
  }

  inflictor = dmg_struct.einflictor;

  if(!inflictor || !inflictor vehicle::is_vehicle() && inflictor.classname != "script_vehicle") {
    return false;
  }

  driver = vehicle_occupancy::get_driver(inflictor);

  if(driver != self) {
    return false;
  }

  return true;
}