/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\supers\smokeairdrop.gsc
**********************************************/

#using scripts\mp\supers\supers.gsc;
#using scripts\mp\superdeploy.gsc;
#using scripts\mp\equipment\haywire.gsc;
#using scripts\mp\scripted_weapons.gsc;
#using scripts\common\ae_utility;
#using scripts\common\ai;
#using scripts\common\anim;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\damage;
#using scripts\mp\emp_debuff;
#using scripts\mp\ent_manager;
#using scripts\mp\killstreaks\mapselect;
#using scripts\mp\supers;
#using scripts\mp\utility\debug;
#using scripts\mp\utility\player_utility;
#using scripts\mp\utility\points;

#namespace smokeairdrop;

function autoexec main() {
  level._effect["vfx_iw9_fieldupgrades_smokeairdrop_fieldup"] = loadfxasset("vfx_iw9_fieldupgrades_smokeairdrop_fieldup");
  smokeairdrop_init();
}

function smokeairdrop_init() {
  utility::flag_wait("supers_initialized");
  supers_mp::function_48aaa60b2ce7b8a1("super_smoke_airdrop", undefined, &smokeairdrop_unset, &function_dc6229d0be475a01, undefined, undefined, undefined, undefined, undefined, undefined);
  smokeairdrop_initanims();
  level.var_47db1c47e5f5c1e3 = [];
}

#using_animtree("script_model");

function smokeairdrop_initanims() {
  level.scr_animtree["super_smoke_airdrop"] = #animtree;
  level.scr_anim["super_smoke_airdrop"]["activate_drone_1"] = % wm_smoke_airdrop_drone_01;
  level.scr_anim["super_smoke_airdrop"]["activate_drone_2"] = % wm_smoke_airdrop_drone_02;
  level.scr_anim["super_smoke_airdrop"]["activate_drone_3"] = % wm_smoke_airdrop_drone_03;
  level.scr_anim["super_smoke_airdrop"]["activate_drone_4"] = % wm_smoke_airdrop_drone_04;
}

function function_dc6229d0be475a01() {
  result = function_7ee4a7d4d61b8377();
  return true;
}

function function_f685bde7ce9aa5d2(superinfo) {
  mapselect::function_74e31405d43e142(0, 1, "short_arrow", undefined, superinfo);
  return true;
}

function smokeairdrop_unset() {
  self notify(#"cancel_all_super_deployments");
}

function function_cfe5a43dd92612d7() {
  while(!supers_mp::getcurrentsuper().isinuse) {
    waitframe();
  }

  supers_mp::refundsuper();
}

function function_82445673ee32c79a() {
  if(!self isonground() && !self isswimming()) {
    return false;
  }

  if(self isonladder()) {
    return false;
  }

  if(self.super.isdeploying) {
    return false;
  }

  return true;
}

function function_7ee4a7d4d61b8377() {
  level endon(#"game_ended");
  self endon(#"disconnect");
  self endon(#"remove_super");

  if(!function_82445673ee32c79a()) {
    function_cfe5a43dd92612d7();
    return;
  }

  superinfo = supers_mp::getcurrentsuper();
  var_73ab59fcfe5e0266 = scripted_weapons::function_caecacdee1ff27f4(#"super_remote_map");
  deployresult = superdeploy::superdeploy_doweaponswitchdeploy(superinfo, var_73ab59fcfe5e0266, 1, &function_f685bde7ce9aa5d2);

  if(!deployresult) {
    function_cfe5a43dd92612d7();
    return;
  }

  mappointinfo = mapselect::function_ec95e9f1b6d329fb(superinfo, 1, 1);

  if(!isDefined(mappointinfo)) {
    function_cfe5a43dd92612d7();
    return;
  }

  self notify(#"super_finished_with_deploy_weapon");
  thread function_4ec873712c0cb6d1(superinfo, mappointinfo);

  if(utility::issharedfuncdefined(#"supers", #"superusefinished")) {
    self[[utility::getsharedfunc(#"supers", #"superusefinished")]]();
  }
}

function function_4ec873712c0cb6d1(streakinfo, mappointinfo) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  waittime = getdvarfloat(@ "hash_9c4a873bf6fcab41", 1.5);
  wait waittime;

  foreach(pointinfo in mappointinfo) {
    mappt = pointinfo.location;
    directionyaw = pointinfo.angles;
    function_5d5b6ca753fea143(mappt, directionyaw, streakinfo);
    wait 1;
  }
}

function function_5d5b6ca753fea143(droplocation, directionyaw, streakinfo) {
  level endon(#"game_ended");
  bundle = supers::function_5ffd3dfa9cc1e8de("super_smoke_airdrop");
  midpoint = droplocation;
  halfdistance = 1000;
  missileorientation = (0, directionyaw, 0);
  missileforward = anglesToForward(missileorientation);
  smokeforward = anglestoright(missileorientation);
  startpoint = midpoint + missileforward * -1 * halfdistance;
  endpoint = midpoint + missileforward * halfdistance;
  currentpoint = startpoint;
  totaldistance = halfdistance * 2;
  var_857c780d0be7d990 = getdvarint(@ "hash_d6117e0006347933", bundle.var_857c780d0be7d990);
  var_52d87c59723afeca = getdvarint(@ "hash_80d60fd8731d5fbf", 2000);
  contents = trace::create_contents(0, 1, 1, 0, 0, 0, 0, 0, 0);
  smokepoints = [];
  var_3225bf6214191378 = [];

  for(i = 0; i < var_857c780d0be7d990; i++) {
    level thread debug::drawsphere(currentpoint, 10, 100, (1, 0, 0));

    smokefail = 0;
    surfaceup = anglestoup(missileorientation);
    smokepoint = currentpoint;
    starttracedown = currentpoint + anglestoup(missileorientation) * var_52d87c59723afeca;
    endtracedown = currentpoint + anglestoup(missileorientation) * var_52d87c59723afeca * -1;
    tracedown = trace::ray_trace(starttracedown, endtracedown, undefined, contents);

    if(tracedown["hittype"] != "hittype_none") {
      smokepoint = tracedown["position"];

      level thread debug::drawsphere(smokepoint, 10, 100, (0, 1, 0));
    }

    var_9a4364ddfc8bf344 = getdvarfloat(@ "hash_fae98b333c47d007", 2000);
    var_9a4364ddfc8bf344 *= var_9a4364ddfc8bf344;

    if(distancesquared(smokepoint, currentpoint) > var_9a4364ddfc8bf344) {
      smokefail = 1;
    }

    if(!smokefail) {
      index = var_3225bf6214191378.size;
      var_3225bf6214191378[index] = function_4fb2efe9f4a9a4c0(smokepoint, missileorientation, var_52d87c59723afeca, index);
      smokepoints[index] = smokepoint;
    }

    currentpoint += totaldistance / var_857c780d0be7d990 * missileforward;
  }

  var_bc73bcf49c44e35f = 0;
  var_8684836c1d50a00d = 100;
  var_c25b1c7a283316ca = 300;

  for(j = 0; j < var_3225bf6214191378.size; j++) {
    var_3225bf6214191378[j].var_8a3c987868cf868f = 0;

    if(!var_bc73bcf49c44e35f && distancesquared(smokepoints[j], droplocation) < squared(var_8684836c1d50a00d)) {
      var_3225bf6214191378[j].var_8a3c987868cf868f = 1;
      var_bc73bcf49c44e35f = 1;
    }

    for(p = 0; p < smokepoints.size; p++) {
      if(distancesquared(smokepoints[p], smokepoints[j]) < squared(var_c25b1c7a283316ca) && smokepoints[j] != smokepoints[p] && var_3225bf6214191378[p].playsmokesound == 1) {
        var_3225bf6214191378[j].playsmokesound = 0;
        break;
      }
    }

    var_3225bf6214191378[j] childthread function_8bfa6fdf23e578a9(smokepoints[j], smokeforward);
  }

  challenges::function_a0936b0e5b4550f3("super_smoke_airdrop", ae_utility::function_2d1565a236387b2(#"loadout_item_method", #"use"));
}

function function_4fb2efe9f4a9a4c0(smokepoint, missileorientation, var_52d87c59723afeca, index) {
  bundle = supers::function_5ffd3dfa9cc1e8de("super_smoke_airdrop");
  smokedrone = spawn("script_model", smokepoint + anglestoup(missileorientation) * var_52d87c59723afeca);
  smokedrone setModel(bundle.var_aaffeeaa205c1478);
  smokedrone.owner = self;
  smokedrone.angles = missileorientation;
  smokedrone.playsmokesound = 1;
  smokedrone.index = index + 1;
  smokedrone.animname = "super_smoke_airdrop";
  smokedrone animation::setanimtree();
  smokedrone setscriptablepartstate("smokeDeploy", "deployStart", 0);
  smokedrone haywire::function_7f69a1eb3d590f76(&function_b64b8f21ad072595);
  smokedrone emp_debuff::set_start_emp_callback(&function_89632975862ec8f2);
  smokedrone setentityhudoutlinedata(3, smokedrone.owner.team);
  function_8d2befbc131859da(smokedrone);

  if(getdvarint(@ "hash_819d904fd33aad", bundle.var_c63d08936511f9e8)) {
    smokedrone thread damage::monitordamage(bundle.var_bf78cbd1bc77a6fd, "hitequip", &function_4570667c9acb5f7a);
  }

  return smokedrone;
}

function function_b64b8f21ad072595(data) {
  attacker = data.attacker;

  if(!isDefined(attacker)) {
    return;
  }

  self dodamage(self.maxhealth / 10, self.origin, attacker, data.inflictor);

  if(self.damagetaken >= 100) {
    if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker)) {
      attacker thread points::doscoreevent(#"destroyed_equipment");
    }

    function_4570667c9acb5f7a(data);
  }
}

function function_89632975862ec8f2(data) {
  attacker = data.attacker;

  if(!isDefined(attacker)) {
    return;
  }

  if(!isDefined(self.owner) || player_utility::playersareenemies(self.owner, attacker) || getdvarint(@ "hash_58254c61de76bffe", 0)) {
    attacker thread points::doscoreevent(#"disabled_smoke_airdrop");
  }

  function_4570667c9acb5f7a(data);
}

function function_a8cad0179fc15a65() {
  if(self.index == 1) {
    return 4.3;
  } else if(self.index == 2) {
    return 5.5;
  } else if(self.index == 3) {
    return 5.5;
  } else if(self.index == 4) {
    return 4.8;
  }

  return 0;
}

function function_6f0bb36543c93f4a(drone) {
  level endon(#"game_ended");
  drone endon(#"death");
  animstring = "activate_drone_" + drone.index;
  animation::anim_single_solo(drone, animstring);
  drone thread function_86628df649c71239();
}

function function_8bfa6fdf23e578a9(point, smokeforward) {
  self endon(#"death");
  returnpoint = self.origin;
  mindeploytime = getdvarfloat(@ "hash_96d7e827843e457", 3);
  offset = getdvarfloat(@ "hash_320be90fa91ee74b", 1.5);
  deploytime = function_a8cad0179fc15a65();
  dronepoint = point + anglestoup(self.angles) * 350;
  droneangles = vectortoangles(smokeforward);
  scriptnode = spawnStruct();
  scriptnode.origin = dronepoint;
  scriptnode.angles = droneangles;
  scriptnode thread function_6f0bb36543c93f4a(self);

  if(self.var_8a3c987868cf868f) {
    self playSound("iw9_smoke_airdrop_center_incoming");
  } else {
    self playSound("iw9_smoke_airdrop_travel_incoming");
  }

  wait deploytime;
  self setscriptablepartstate("smokeDeploy", "settle", 0);
  ai::function_5b4f66c4d86eea91(point, 18, 300, 250);

  if(self.index == 1) {
    self.owner thread points::doscoreevent(#"super_smoke_airdrop");
  }

  self playSound("iw9_smoke_airdrop_release");

  if(self.playsmokesound) {
    thread smokeAirDrop_handleSmokeSounds(23, self.origin - (0, 0, 100));
  }

  if(self.var_8a3c987868cf868f) {
    self playSound("iw9_smoke_airdrop_center_outgoing");
    return;
  }

  self playSound("iw9_smoke_airdrop_travel_outgoing");
}

function smokeAirDrop_handleSmokeSounds(smoketime, position) {
  soundorg = spawn("script_origin", position);
  soundorg.targetname = "smokeAirDrop_handleSmokeSounds";
  soundorg playSound("iw9_smoke_airdrop_smoke_start");
  soundorg playLoopSound("iw9_smoke_airdrop_smoke_lp");
  soundorg ent_manager::registerspawncount(1);
  wait smoketime - 3;
  thread utility::play_sound_in_space("iw9_smoke_airdrop_smoke_tail", position);
  wait 0.3;
  soundorg ent_manager::deregisterspawn();
  soundorg stoploopsound();
  soundorg delete();
}

function function_86628df649c71239(data) {
  level endon(#"game_ended");

  if(self.isdestroyed) {
    return;
  }

  self.isdestroyed = 1;
  self notify(#"death");
  self setscriptablepartstate("smokeDeploy", "deployEnd", 0);
  wait 0.35;
  function_21079f4698118f0a(self);
  self delete();
}

function function_4570667c9acb5f7a(data) {
  self setscriptablepartstate("destroy", "on", 0);
  function_86628df649c71239(data);
}

function function_8d2befbc131859da(drone) {
  level.var_47db1c47e5f5c1e3[drone getentitynumber()] = drone;
}

function function_21079f4698118f0a(drone) {
  level.var_47db1c47e5f5c1e3[drone getentitynumber()] = undefined;
}