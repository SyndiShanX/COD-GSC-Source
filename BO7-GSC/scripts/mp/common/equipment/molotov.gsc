/***************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\molotov.gsc
***************************************************/

#using script_30a611dc97bb45c;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_6276e85e5a96fa38;
#using script_7b1e082b2533e255;
#using scripts\common\ai;
#using scripts\common\callbacks;
#using scripts\common\damage_effects;
#using scripts\common\elevators;
#using scripts\common\throttle;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\mp\equipment;
#using scripts\mp\flags;
#using scripts\mp\gamelogic;
#using scripts\mp\weapons;

#namespace molotov;

function private autoexec molotov_init() {
  utility::flag_wait("equipment_initialized");
  assert(!isDefined(level.molotov), "<dev string:x24>");
  leveldata = {};
  level.molotov = leveldata;
  bundle = function_3e9310b1a77da960();

  if(!isDefined(bundle)) {
    return;
  }

  level.molotovdamagethrottle = throttle::throttle_initialize("molotovDamageThrottle", 2, 0.05);
  leveldata.maxpools = getdvarint(@ "hash_541e147e1379b35e", 100);
  leveldata.maxcastsperframe = getdvarint(@ "hash_3b54ad814e59b401", 8);
  leveldata.immediatecleanup = getdvarint(@ "hash_ec13dc5b3ae7d79c", 1) > 0;
  leveldata.uniquepoolid = 0;
  leveldata.scriptables = [];
  leveldata.triggers = [];
  leveldata.frametimestamp = 0;
  leveldata.caststhisframe = 0;
  level.g_effect["vfx_burn_med_low"] = loadfxasset(bundle.var_56e92faf4f5d5861 ?? "vfx_iw8_weap_fire_molotov_mtov_ontag_med_low");
  level.g_effect["vfx_burn_sml_low"] = loadfxasset(bundle.var_51b7d213adadfeb3 ?? "vfx_iw8_weap_fire_molotov_mtov_ontag_sml_low");
  level.g_effect["vfx_burn_sml_head_low"] = loadfxasset(bundle.var_92a6b3fc6c5b0d08 ?? "vfx_iw8_weap_fire_molotov_mtov_ontag_head_low");

  if(!isDefined(level.var_5026f1e2b78e3e22)) {
    level.var_5026f1e2b78e3e22 = getdvarint(@ "hash_b989c0df1f8105ff", 0) > 0;
  }

  function_2bf65de4c6c31289(bundle);
  utility::registersharedfunc(#"molotov", #"molotov_simulate_impact", &molotov_simulate_impact);
  utility::registersharedfunc(#"molotov", #"molotov_burn_for_time", &molotov_burn_for_time);
  weapons::registerusedcallback("molotov", &molotov_used);
  callback::add(#"player_death", &function_d2f760d9ab0e9a9d);

  if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe")) {
    callback::add(#"hash_ae95ad2412685b5f", &function_48a9cd9f27dcf8b6);
  }

  equipment_mp::registercallback("equip_molotov", "onGive", &molotov_on_give);
  equipment_mp::registercallback("equip_molotov", "onTake", &molotov_on_take);
  equipment_mp::registercallback("equip_molotov", "onPlayerDamaged", &molotov_on_player_damaged);
  utility::registersharedfunc(#"molotov", #"onplayerkilled", &molotov_clear_fx);
  utility::registersharedfunc(#"molotov", #"hash_4083464def81198e", &molotov_clear_burning);
  thread utility::callsharedfunc(#"analytics", #"hash_eb9d0dae8f38111f", {
    #var_b130132e5ed6d96a: 1, #equipref: "equip_molotov"});
}

function private function_2bf65de4c6c31289(bundle) {
  if(!isDefined(bundle.var_f6f5ac8ff65f04a8)) {
    bundle.var_f6f5ac8ff65f04a8 = {};
  }

  if(!isDefined(bundle.var_f6f5ac8ff65f04a8.maxents)) {
    bundle.var_f6f5ac8ff65f04a8.maxents = 1;
  }

  if(!isDefined(bundle.var_f6f5ac8ff65f04a8.triggerradius)) {
    bundle.var_f6f5ac8ff65f04a8.triggerradius = 30;
  }

  if(!isDefined(bundle.var_f6f5ac8ff65f04a8.triggerheight)) {
    bundle.var_f6f5ac8ff65f04a8.triggerheight = 55;
  }

  if(!isDefined(bundle.var_f6f5ac8ff65f04a8.triggeroffset)) {
    bundle.var_f6f5ac8ff65f04a8.triggeroffset = 15;
  }

  if(!isDefined(bundle.var_f6f5ac8ff65f04a8.startdelayms)) {
    bundle.var_f6f5ac8ff65f04a8.startdelayms = 0;
  }

  if(!isDefined(bundle.var_f6f5ac8ff65f04a8.var_3493a072c1acd244)) {
    bundle.var_f6f5ac8ff65f04a8.var_3493a072c1acd244 = 0;
  }

  if(!isDefined(bundle.var_f6f5ac8ff65f04a8.typeid)) {
    bundle.var_f6f5ac8ff65f04a8.typeid = "coreCenter";
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1)) {
    bundle.var_e49e62c5ddf71be1 = {};
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.distforward)) {
    bundle.var_e49e62c5ddf71be1.distforward = 50;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.distdown)) {
    bundle.var_e49e62c5ddf71be1.distdown = 50;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.distup)) {
    bundle.var_e49e62c5ddf71be1.distup = 25;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.maxcasts)) {
    bundle.var_e49e62c5ddf71be1.maxcasts = 4;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.maxfails)) {
    bundle.var_e49e62c5ddf71be1.maxfails = 3;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.maxents)) {
    bundle.var_e49e62c5ddf71be1.maxents = 1;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.distforwardwall)) {
    bundle.var_e49e62c5ddf71be1.distforwardwall = 25;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.triggerradius)) {
    bundle.var_e49e62c5ddf71be1.triggerradius = 30;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.triggerheight)) {
    bundle.var_e49e62c5ddf71be1.triggerheight = 55;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.triggeroffset)) {
    bundle.var_e49e62c5ddf71be1.triggeroffset = 15;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.startdelayms)) {
    bundle.var_e49e62c5ddf71be1.startdelayms = 100;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.var_3493a072c1acd244)) {
    bundle.var_e49e62c5ddf71be1.var_3493a072c1acd244 = 50;
  }

  if(!isDefined(bundle.var_e49e62c5ddf71be1.typeid)) {
    bundle.var_e49e62c5ddf71be1.typeid = "core";
  }

  if(!isDefined(bundle.var_394db5a246de59ce)) {
    bundle.var_394db5a246de59ce = {};
  }

  if(!isDefined(bundle.var_394db5a246de59ce.distforward)) {
    bundle.var_394db5a246de59ce.distforward = 15;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.distdown)) {
    bundle.var_394db5a246de59ce.distdown = 50;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.distup)) {
    bundle.var_394db5a246de59ce.distup = 25;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.maxcasts)) {
    bundle.var_394db5a246de59ce.maxcasts = 17;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.maxfails)) {
    bundle.var_394db5a246de59ce.maxfails = 3;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.maxents)) {
    bundle.var_394db5a246de59ce.maxents = 3;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.firstforwarddist)) {
    bundle.var_394db5a246de59ce.firstforwarddist = 85;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.firstforwardmindist)) {
    bundle.var_394db5a246de59ce.firstforwardmindist = 8;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.distforwardwall)) {
    bundle.var_394db5a246de59ce.distforwardwall = 8;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.firstforwarddistwall)) {
    bundle.var_394db5a246de59ce.firstforwarddistwall = 44;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.triggerradius)) {
    bundle.var_394db5a246de59ce.triggerradius = 10;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.triggerheight)) {
    bundle.var_394db5a246de59ce.triggerheight = 55;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.triggeroffset)) {
    bundle.var_394db5a246de59ce.triggeroffset = 15;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.startdelayms)) {
    bundle.var_394db5a246de59ce.startdelayms = 100;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.var_3493a072c1acd244)) {
    bundle.var_394db5a246de59ce.var_3493a072c1acd244 = 50;
  }

  if(!isDefined(bundle.var_394db5a246de59ce.typeid)) {
    bundle.var_394db5a246de59ce.typeid = "tendril";
  }
}

function private molotov_on_give(equipmentref, slot, variantid, attachments) {
  thread molotov_watch_fx();
}

function private molotov_on_take(equipmentref, slot) {
  self notify(#"molotov_taken");
}

function molotov_used(grenade, launchangles) {
  grenade endon(#"death");
  grenade endon(#"hash_9aec26f40c0530ec");

  if(!isDefined(launchangles)) {
    launchangles = self getgunangles();
  }

  launchtimems = gettime();
  launchvelocity = anglesToForward(launchangles) * 940 + anglestoup(launchangles) * 120;
  grenade thread delayshow(0.03);
  thread molotov_cleanup_grenade(grenade);
  thread function_a37d84a174765cbb(grenade);
  grenade waittill(#"missile_stuck", stuckto, hitpart, var_61c69ee04fb623e, hitvelocity, position, normal, var_4ca36b89aa230d40);

  if(isDefined(level.gamemodemolotovfunc)) {
    [[level.gamemodemolotovfunc]](grenade, self);
  }

  traveltime = (gettime() - launchtimems) / 1000;
  impactvelocity = launchvelocity + (0, 0, -800 * traveltime);
  waitframe();

  foreach(player in level.players) {
    player notify(#"molotov_used", grenade);
  }

  bundle = function_3e9310b1a77da960(grenade);
  grenade playSound(bundle.var_deb1caa099758ce4 ?? #"eqp_molotov_bottle");

  if(isDefined(stuckto) && (isPlayer(stuckto) || isagent(stuckto))) {
    thread molotov_stuck_player(grenade, stuckto, launchangles, impactvelocity);
    return;
  }

  if(!isDefined(stuckto)) {
    stuckto = var_4ca36b89aa230d40.linkedparent;
  }

  thread molotov_stuck(grenade, stuckto, launchangles, impactvelocity);
}

function private delayshow(delaytime) {
  self endon(#"death");
  wait delaytime;

  if(isDefined(self) && !self.exploding) {
    self setscriptablepartstate("visibility", "show", 0);
  }
}

function private function_a37d84a174765cbb(grenade) {
  grenade endon(#"death");
  grenade waittill(#"hash_c167e145cfc24a47", var_83ee444d12f0b999);
  grenade.var_c4aa8bf8393e8d4d = var_83ee444d12f0b999;
}

function private function_d32b5815c40c931d(grenade) {
  grenade endon(#"explode");
  self endon(#"death");
  grenade waittill(#"missile_water_impact");
  grenade delete();
}

function molotov_stuck(grenade, stuckto, launchangles, impactvelocity) {
  angles = undefined;
  forward = vectorNormalize(impactvelocity);
  up = anglestoup(grenade.angles);
  right = anglestoright(launchangles);

  if(abs(vectordot(forward, up)) >= 0.9848) {
    angles = molotov_rebuild_angles_up_right(up, right);
  } else {
    angles = molotov_rebuild_angles_up_forward(up, forward);
  }

  grenade.angles = angles;
  grenade.exploding = 1;
  grenade setscriptablepartstate("effects", "explode", 0);
  grenade missilehidetrail();
  grenade.prevent_knockdown = 1;
  grenade notify(#"death");
  var_45ab019a47105f0 = undefined;
  bundle = function_3e9310b1a77da960(grenade);

  if(isDefined(bundle)) {
    var_45ab019a47105f0 = bundle.var_cf8ce83ba0793f46;
  }

  if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_93bde91ae637affe")) {
    if(utility::callsharedfunc(#"hash_d17d31abbd59d905", #"hash_eee3d7a747ac525b", grenade.origin)) {
      grenade thread function_a6500f32739907f();
    }
  } else {
    level callback::callback(#"hash_851f50ff5797e453", {
      #grenade: grenade
    });
  }

  callback::callback(#"hash_1cdd3a0e6dfd9860", {
    #grenade: grenade, #bundle: bundle
  });
  molotov_simulate_impact(grenade, grenade.origin, angles, stuckto, impactvelocity, gettime(), var_45ab019a47105f0);
}

function private molotov_stuck_player(grenade, stuckto, launchangles, impactvelocity) {
  weapons::grenadestuckto(grenade, stuckto, 1, undefined, 0);
  bundle = function_3e9310b1a77da960(grenade);
  stuckto thread molotov_burn_for_time(bundle.var_f81d0343e92b24c6 ?? 6, self, grenade, grenade);

  if(isPlayer(grenade.owner)) {
    if(bundle.var_1f4bee5755e890bd) {
      grenade.owner thread points::doscoreevent(#"hash_b976fce59c8b3279");
    }

    grenade.owner thread gamelogic_mp::threadedsetweaponstatbyname(grenade.weapon_object, 1, "special_hits");
  }

  if(isPlayer(stuckto) && soundexists("eqp_molotov_bottle_break")) {
    stuckto playlocalsound("eqp_molotov_bottle_break");
  }

  grenade.exploding = 1;
  grenade setscriptablepartstate("effects", "explode", 0);
  grenade missilehidetrail();
  impactvelocity *= (0, 0, 1);
  caststart = grenade.origin;
  castdir = (0, 0, -1);
  castend = caststart + castdir * 128;
  contents = molotov_get_cast_contents();
  castresults = physics_raycast(caststart, castend, contents, grenade, 0, "physicsquery_closest", 1);
  callback::callback(#"hash_1cdd3a0e6dfd9860", {
    #grenade: grenade, #bundle: bundle
  });

  if(castresults.size > 0) {
    castend = castresults[0]["position"];
    casthitnorm = castresults[0]["normal"];
    casthitent = castresults[0]["entity"];
    castend -= casthitnorm * 1;
    d = vectordot(castend - caststart, castdir);
    t = sqrt(2 * d / 800);
    up = casthitnorm;
    right = anglestoright(launchangles);
    impactangles = molotov_rebuild_angles_up_right(up, right);
    grenade.prevent_knockdown = 1;
    var_45ab019a47105f0 = undefined;
    bundle = function_3e9310b1a77da960(grenade);

    if(isDefined(bundle)) {
      var_45ab019a47105f0 = bundle.var_cf8ce83ba0793f46;
    }

    thread molotov_simulate_impact(grenade, castend, impactangles, casthitent, impactvelocity, gettime() + t * 1000, var_45ab019a47105f0);
    return;
  }

  grenade notify(#"death");
  level callback::callback(#"hash_851f50ff5797e453", {
    #grenade: grenade
  });
  waitframe();

  if(isDefined(grenade)) {
    grenade delete();
  }
}

function private molotovbadplace(impactorigin) {
  if(!bots_util::bot_bots_enabled_or_added() && !utility::level_supports_ai()) {
    return;
  }

  badplace = function_72d497037a6d71fb(impactorigin, (150, 150, 100), (0, 0, 0));
  return badplace;
}

function molotov_simulate_impact(grenade, impactorigin, impactangles, impactent, impactvelocity, impacttime, var_9f96afbf0099a58e) {
  owner = grenade.owner;
  impactnormal = anglestoup(impactangles);
  caststart = impactorigin + impactnormal * 1;
  castend = caststart + impactnormal * 25;
  contents = molotov_get_cast_contents();
  castresults = physics_raycast(caststart, castend, contents, grenade, 0, "physicsquery_closest", 1);

  if(castresults.size > 0) {
    castend = castresults[0]["position"] - impactnormal * 1;
  }

  if(level.dbgmolodrawhits) {
    line(caststart, castend, castresults.size > 0 ? (1, 0, 0) : (0, 0, 1), 1, 0, 10000);
  }

  borigin = castend;
  burnsource = grenade;
  burnsource thread molotov_cleanup_burn_source();
  burnid = molotov_get_next_burning_id();
  coneimpact = 0;
  impactdot = vectordot(vectorNormalize(impactvelocity), -1 * impactnormal);

  if(impactdot < 0.96593) {
    coneimpact = 1;
  }

  shareddata = molotov_create_shared_data(owner, impacttime, burnsource, burnid);

  if(!burnsource.var_97012a1fe11397) {
    shareddata.badplace = molotovbadplace(impactorigin);
  }

  shareddata thread molotov_cleanup();
  grenade function_a4ebfb83ec0621b9(&function_884f345c3db7df55);

  if(isDefined(level.elevators)) {
    foreach(elevators in level.elevators) {
      if(isarray(elevators)) {
        foreach(arrelevator in elevators) {
          arrelevator thread elevators::isentitytouchingdoortrigger(grenade);
        }

        continue;
      }

      elevators thread elevators::isentitytouchingdoortrigger(grenade);
    }
  }

  utility::function_969f9f5596dba07a(grenade, &function_884f345c3db7df55);
  id = "coreCenter";
  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, impactorigin, impactangles, impactent);
  branch.var_c4aa8bf8393e8d4d = grenade.var_c4aa8bf8393e8d4d;
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:x4e>";

  var_c88cfb86ecd5d10c = 65;
  var_a5e62bf1bdbc8d5e = 115;
  bundle = function_3e9310b1a77da960();

  if(bundle.var_e36b84555e7df1d3 && grenade.weapon_object && grenade.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3)) {
    sidepreventstarttime = gettime() + var_8cc216147cfdbdd2.var_3493a072c1acd244;
  } else {
    sidepreventstarttime = gettime() + var_8cc216147cfdbdd2.startdelayms;
  }

  id = "core";
  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  oncompletedfunc = &molotov_branch_create_tendril_radial;

  if(coneimpact) {
    oncompletedfunc = &molotov_branch_create_forward_tendril_cone;
  }

  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, impactangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:x55>";

  forward = anglesToForward(impactangles);
  right = anglestoright(impactangles);
  up = anglestoup(impactangles);
  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = forward * -1;
  bright = right * -1;
  bup = up;
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = &molotov_branch_create_tendril_radial;

  if(coneimpact) {
    oncompletedfunc = undefined;
  }

  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:x5b>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, var_c88cfb86ecd5d10c);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = &molotov_branch_create_tendril_radial;

  if(coneimpact) {
    oncompletedfunc = &molotov_branch_create_right_tendril_cone;
  }

  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:x60>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, -1 * var_c88cfb86ecd5d10c);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = &molotov_branch_create_tendril_radial;

  if(coneimpact) {
    oncompletedfunc = &molotov_branch_create_left_tendril_cone;
  }

  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:x71>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, var_a5e62bf1bdbc8d5e);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = &molotov_branch_create_tendril_radial;

  if(coneimpact) {
    oncompletedfunc = undefined;
  }

  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:x81>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, -1 * var_a5e62bf1bdbc8d5e);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = &molotov_branch_create_tendril_radial;

  if(coneimpact) {
    oncompletedfunc = undefined;
  }

  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:x91>";

  if(bundle.var_e36b84555e7df1d3 && grenade.weapon_object && grenade.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3)) {
    function_4aef1d33801e87b8(id, coneimpact, shareddata, borigin, impactangles, impactent, sidepreventstarttime, forward, right, up, var_c88cfb86ecd5d10c, var_a5e62bf1bdbc8d5e);
  }

  molotov_register_cast(shareddata);
  var_411769c9c589263d = level.molotov.bundledata.var_b32a97501465a765;

  foreach(branch in shareddata.branches) {
    branch thread molotov_start_branch(var_9f96afbf0099a58e, var_411769c9c589263d, grenade);
    utility::delaythread(10, &molotov_cleanup_branch, branch, 1);
  }
}

function private function_4aef1d33801e87b8(id, coneimpact, shareddata, borigin, impactangles, impactent, sidepreventstarttime, forward, right, up, var_c88cfb86ecd5d10c, var_a5e62bf1bdbc8d5e) {
  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  oncompletedfunc = coneimpact ? &molotov_branch_create_forward_tendril_cone : &molotov_branch_create_tendril_radial;
  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, impactangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  branch.var_8cc216147cfdbdd2.distforward *= 2;
  branch.var_8cc216147cfdbdd2.distforwardwall *= 2;
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:xa0>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = forward * -1;
  bright = right * -1;
  bup = up;
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = coneimpact ? undefined : &molotov_branch_create_tendril_radial;
  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  branch.var_8cc216147cfdbdd2.distforward *= 2;
  branch.var_8cc216147cfdbdd2.distforwardwall *= 2;
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:xac>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, var_c88cfb86ecd5d10c);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = coneimpact ? &molotov_branch_create_right_tendril_cone : &molotov_branch_create_tendril_radial;
  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  branch.var_8cc216147cfdbdd2.distforward *= 2;
  branch.var_8cc216147cfdbdd2.distforwardwall *= 2;
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:xb7>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, -1 * var_c88cfb86ecd5d10c);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = coneimpact ? &molotov_branch_create_left_tendril_cone : &molotov_branch_create_tendril_radial;
  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  branch.var_8cc216147cfdbdd2.distforward *= 2;
  branch.var_8cc216147cfdbdd2.distforwardwall *= 2;
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:xce>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, var_a5e62bf1bdbc8d5e);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = coneimpact ? undefined : &molotov_branch_create_tendril_radial;
  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  branch.var_8cc216147cfdbdd2.distforward *= 2;
  branch.var_8cc216147cfdbdd2.distforwardwall *= 2;
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:xe4>";

  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);
  bforward = rotatepointaroundvector(up, forward, -1 * var_a5e62bf1bdbc8d5e);
  bright = vectorNormalize(vectorcross(bforward, up));
  bup = vectorcross(bright, forward);
  bangles = axistoangles(bforward, bright, bup);
  oncompletedfunc = coneimpact ? undefined : &molotov_branch_create_tendril_radial;
  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, undefined, borigin, bangles, impactent, 0, sidepreventstarttime, oncompletedfunc);
  branch.var_8cc216147cfdbdd2.distforward *= 2;
  branch.var_8cc216147cfdbdd2.distforwardwall *= 2;
  shareddata.branches[shareddata.branches.size] = branch;

  branch.id = "<dev string:xfa>";
}

function private function_33057acf01c07b64() {
  self endon(#"entitydeleted");
  flags::gameflagwait("prematch_done");

  if(isDefined(self.shareddata.burnsource)) {
    self.shareddata.burnsource delete();
  }

  molotov_cleanup_pool(self, 1);
}

function molotov_cleanup() {
  self.burnsource utility::waittill_notify_or_timeout("entitydeleted", 6.75);
  endtime = gettime() + utility::function_4b74c15943231980(10);

  while(gettime() < endtime) {
    branchesterminated = 1;

    foreach(branch in self.branches) {
      if(!branch.iscomplete) {
        branchesterminated = 0;
        break;
      }

      if(!branchesterminated) {
        break;
      }
    }

    if(branchesterminated) {
      break;
    }

    waitframe();
  }

  if(self.burnsource && !self.burnsource.var_aa9f5a40a2f4cec1) {
    self.burnsource.var_aa9f5a40a2f4cec1 = 1;
    thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
      #position: self.burnsource.origin, #attacker: self.owner, #ent: self.burnsource
    });
  }

  if(isDefined(self.badplace)) {
    destroynavobstacle(self.badplace);
  }
}

function molotov_create_shared_data(owner, impacttime, burnsource, burnid) {
  shareddata = spawnStruct();
  shareddata.owner = owner;
  shareddata.team = owner.team;
  shareddata.impacttime = impacttime;
  shareddata.burnsource = burnsource;
  shareddata.burnid = burnid;
  shareddata.branches = [];
  shareddata.scriptablecount = 0;
  shareddata.caststotal = 0;
  shareddata.caststhisframe = 0;
  shareddata.frametimestamp = gettime();
  shareddata.castcontents = physics_createcontents(["physicscontents_missileclip", "physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_vehicle"]);
  burnsource.shareddata = shareddata;
  return shareddata;
}

function private molotov_register_cast(shareddata) {
  shareddata.caststotal++;
  shareddata.caststhisframe++;
  shareddata.frametimestamp = gettime();
  leveldata = molotov_get_level_data();
  leveldata.caststhisframe++;
}

function private molotov_register_scriptable(shareddata) {
  shareddata.scriptablecount++;
  leveldata = molotov_get_level_data();
  leveldata.scriptables[leveldata.scriptables.size] = self;
  println("<dev string:x10f>" + leveldata.scriptables.size);

  if(leveldata.scriptables.size > leveldata.maxpools) {
    molotov_delete_oldest_scriptable();
  }
}

function private molotov_register_trigger(trigger) {
  leveldata = molotov_get_level_data();
  leveldata.triggers[leveldata.triggers.size] = self;

  if(isent(self)) {
    println("<dev string:x147>" + self getentitynumber() + "<dev string:x16f>" + leveldata.triggers.size);
  } else {
    println("<dev string:x17d>" + leveldata.triggers.size);
  }

  if(leveldata.triggers.size > leveldata.maxpools) {
    molotov_delete_oldest_trigger();
  }
}

function private molotov_delete_scriptable() {
  leveldata = molotov_get_level_data();
  leveldata.scriptables = arrayremove(leveldata.scriptables, self);
  self notify(#"death");
  self freescriptable();
}

function private molotov_delete_trigger() {
  leveldata = molotov_get_level_data();
  leveldata.triggers = arrayremove(leveldata.triggers, self);

  if(isent(self)) {
    println("<dev string:x1a6>" + self getentitynumber() + "<dev string:x16f>" + leveldata.triggers.size);
  } else {
    println("<dev string:x1cc>" + leveldata.triggers.size);
  }

  self delete();
}

function private molotov_delete_oldest_scriptable(immediate) {
  leveldata = molotov_get_level_data();
  scriptable = leveldata.scriptables[0];
  function_b0a61a125aa9480d(immediate, scriptable, scriptable.trigger);
}

function private molotov_delete_oldest_trigger(immediate) {
  leveldata = molotov_get_level_data();
  trigger = leveldata.triggers[0];
  function_b0a61a125aa9480d(immediate, trigger.scriptable, trigger);
}

function private function_b0a61a125aa9480d(immediate, scriptable, trigger) {
  leveldata = molotov_get_level_data();
  immediate = immediate || leveldata.immediatecleanup;

  if(scriptable) {
    if(!immediate) {
      leveldata.scriptables = arrayremove(leveldata.scriptables, scriptable);
      leveldata.triggers = arrayremove(leveldata.triggers, trigger);
      trigger.scriptable thread molotov_pool_end();
      println("<dev string:x1f3>" + leveldata.scriptables.size);
      return;
    }

    scriptable thread molotov_delete_scriptable();
    println("<dev string:x242>" + leveldata.scriptables.size);
  }

  if(trigger) {
    trigger thread molotov_delete_trigger();
  }
}

function private molotov_can_cast_this_frame(shareddata) {
  if(shareddata.frametimestamp < gettime()) {
    shareddata.frametimestamp = gettime();
    shareddata.caststhisframe = 0;
  }

  if(shareddata.caststhisframe >= 3) {
    return false;
  }

  leveldata = molotov_get_level_data();

  if(leveldata.frametimestamp < gettime()) {
    leveldata.frametimestamp = gettime();
    leveldata.caststhisframe = 0;
  }

  if(leveldata.caststhisframe >= leveldata.maxcastsperframe) {
    return false;
  }

  return true;
}

function private molotov_shared_data_is_complete(var_4a9d8dc725fefd, var_9f96afbf0099a58e) {
  iscomplete = 0;
  maxcasts = 60;
  maxents = 30;

  if(self.caststotal >= maxcasts) {
    iscomplete = 1;
  } else if(self.scriptablecount >= maxents) {
    iscomplete = 1;
  } else if(var_4a9d8dc725fefd) {
    var_fda75b85789eb4d3 = 1;

    foreach(branch in self.branches) {
      if(!branch molotov_branch_is_complete(1, 1, var_9f96afbf0099a58e)) {
        var_fda75b85789eb4d3 = 0;
        break;
      }
    }

    if(var_fda75b85789eb4d3) {
      iscomplete = 1;
    }
  }

  if(iscomplete) {
    self.iscomplete = 1;
    molotov_store_branch_ents();
    self.branches = [];
  }

  return iscomplete;
}

function private molotov_store_branch_ents() {
  shareddata = self;

  if(isDefined(self.shareddata)) {
    shareddata = self.shareddata;
  }

  if(!isDefined(shareddata.oldbranchents)) {
    shareddata.oldbranchents = [];
  }

  foreach(branch in self.branches) {
    foreach(ent in branch.ents) {
      if(isDefined(ent)) {
        shareddata.oldbranchents[shareddata.oldbranchents.size] = ent;
      }
    }
  }
}

function molotov_create_branch(shareddata, var_8cc216147cfdbdd2, parent, startingorigin, startingangles, startingstuckto, startingcasttype, preventstarttime, oncompletedfunc) {
  branch = spawnStruct();
  branch.shareddata = shareddata;
  branch.var_8cc216147cfdbdd2 = structcopy(var_8cc216147cfdbdd2);
  branch.startingorigin = startingorigin;
  branch.startingangles = startingangles;
  branch.startingstuckto = startingstuckto;
  branch.startingcasttype = startingcasttype;
  branch.oncompletedfunc = oncompletedfunc;
  branch.ents = [];
  branch.branches = [];
  branch.hitpositions = [];
  branch.hittypes = [];
  branch.casts = 0;
  branch.castfails = 0;
  branch.preventstarttime = preventstarttime;
  return branch;
}

function molotov_start_branch(var_9f96afbf0099a58e, var_411769c9c589263d, grenade) {
  self endon(#"hash_c6d3f4c379c80dcc");
  self endon(#"death");

  childthread molotov_branch_draw_hits();

  if(!isDefined(self.preventstarttime)) {
    self.preventstarttime = gettime();
  }

  if(!isDefined(self.startingcasttype)) {
    if(!self.shareddata molotov_shared_data_is_complete(undefined, var_9f96afbf0099a58e)) {
      pool = molotov_branch_create_pool(self.startingorigin, self.startingangles, self.startingstuckto, var_9f96afbf0099a58e, grenade);

      if(pool) {
        pool childthread molotov_pool_start();
      }

      self.iscomplete = 1;
      self.shareddata molotov_shared_data_is_complete(1, var_9f96afbf0099a58e);

      self.hitpositions[self.hitpositions.size] = self.startingorigin;
      self.hittypes[self.hittypes.size] = 1;
    }

    return;
  }

  self.caststart = self.startingorigin;
  self.castend = undefined;
  self.castangles = self.startingangles;
  self.castdir = undefined;
  self.casttype = self.startingcasttype;
  self.startingorigin = undefined;
  self.startingangles = undefined;
  self.startingcasttype = undefined;
  endtime = gettime() + utility::function_4b74c15943231980(10);

  while(gettime() < endtime) {
    if(self.shareddata molotov_shared_data_is_complete(undefined, var_9f96afbf0099a58e)) {
      break;
    }

    if(molotov_branch_is_complete(undefined, 1, var_9f96afbf0099a58e)) {
      break;
    }

    if(!molotov_can_cast_this_frame(self.shareddata)) {
      waitframe();
      continue;
    }

    if(self.casttype == 0) {
      firstforwardmodanglesfunc = self.var_8cc216147cfdbdd2.firstforwardmodanglesfunc;

      if(isDefined(firstforwardmodanglesfunc)) {
        self.castangles = [[firstforwardmodanglesfunc]](self.castangles);
        self.var_8cc216147cfdbdd2.firstforwardmodanglesfunc = undefined;
        self.var_8cc216147cfdbdd2.iswallcast = undefined;
      }
    }

    if(!isDefined(self.iswallcast)) {
      updot = vectordot(anglestoup(self.castangles), (0, 0, 1));
      self.iswallcast = updot > -0.81915 && updot <= 0.5;

      if(isDefined(self.var_8cc216147cfdbdd2.firstforwarddist)) {
        if(self.iswallcast && isDefined(self.var_8cc216147cfdbdd2.firstforwarddistwall)) {
          self.var_8cc216147cfdbdd2.firstforwarddist = self.var_8cc216147cfdbdd2.firstforwarddistwall;
          self.var_8cc216147cfdbdd2.firstforwarddistwall = undefined;
        } else {
          self.var_8cc216147cfdbdd2.firstforwarddistwall = undefined;
        }
      }
    }

    self.castdir = molotov_get_cast_dir(self.castangles, self.casttype);
    self.castend = self.caststart + self.castdir * molotov_get_cast_dist(self.casttype, self.var_8cc216147cfdbdd2, self.iswallcast);
    casthitpos = undefined;
    casthitnorm = undefined;
    casthitent = undefined;
    casthitangles = undefined;
    var_99b6ebae3e03efff = physics_raycast(self.caststart, self.castend, self.shareddata.castcontents, undefined, 1, "physicsquery_closest", 1, 1);
    castresult = var_99b6ebae3e03efff[0];
    var_99b6ebae3e03efff = [];
    casthit = isDefined(castresult);

    if(casthit) {
      casthitpos = castresult["position"];
      casthitnorm = castresult["normal"];
      casthitent = castresult["entity"];
      var_14924c3ff7660950 = castresult["surfaceflags"];
      casthittype = castresult["hittype"];
      var_cf2dd5cc0612b411 = castresult["scriptable"];

      if(var_411769c9c589263d) {
        if(physics_getsurfacetypefromflags(var_14924c3ff7660950)["name"] == "surftype_water") {
          return;
        }
      }

      if(casthittype == "hittype_scriptable" && var_cf2dd5cc0612b411 && var_cf2dd5cc0612b411 scriptableisdoor()) {
        self.var_c4aa8bf8393e8d4d = var_cf2dd5cc0612b411;
      }
    }

    castresult = undefined;

    if(level.dbgmolodrawhits) {
      end = casthitpos ?? self.castend;
      color = casthit ? (1, 0, 0) : (0, 0, 1);
      line(self.caststart, end, color, 1, 0, 10000);
      sphere(end, 2, color, 0, 10000);
      print3d((self.caststart + end) / 2, self.id + "<dev string:x290>" + self.casts, color, 1, 0.15, 10000, 1);
    }

    switch (self.casttype) {
      case 3:
        if(casthit && !isDefined(self.shareddata.badplace)) {
          self.shareddata.badplace = molotovbadplace(casthitpos);
        }
      case 0:
        if(casthit) {
          molotov_branch_register_cast(self.casttype, 0, casthitpos);
          shouldcreatepool = 1;

          if(isDefined(self.var_8cc216147cfdbdd2.firstforwarddist)) {
            castvec = casthitpos - self.caststart;
            castdist = vectordot(castvec, self.castdir);
            self.var_8cc216147cfdbdd2.firstforwarddist -= castdist;

            if(self.var_8cc216147cfdbdd2.firstforwarddist > self.var_8cc216147cfdbdd2.firstforwardmindist) {
              shouldcreatepool = 0;
            } else {
              self.var_8cc216147cfdbdd2.firstforwarddist = undefined;
            }
          }

          casthitangles = molotov_rebuild_angles_up_right(casthitnorm, anglestoright(self.castangles));

          if(shouldcreatepool) {
            stuckto = casthitent ?? var_cf2dd5cc0612b411.linkedparent;
            ent = molotov_branch_create_pool(casthitpos, casthitangles, stuckto, var_9f96afbf0099a58e, grenade);

            if(ent) {
              ent childthread molotov_pool_start();
            }
          }

          self.casttype = 2;
          self.caststart = casthitpos + casthitnorm * 1;
          self.castangles = casthitangles;
          self.iswallcast = undefined;
        } else {
          molotov_branch_register_cast(self.casttype, undefined, undefined);

          if(isDefined(self.var_8cc216147cfdbdd2.firstforwarddist)) {
            castvec = self.castend - self.caststart;
            castdist = vectordot(castvec, self.castdir);
            self.var_8cc216147cfdbdd2.firstforwarddist -= castdist;

            if(self.var_8cc216147cfdbdd2.firstforwarddist <= self.var_8cc216147cfdbdd2.firstforwardmindist) {
              self.var_8cc216147cfdbdd2.firstforwarddist = undefined;
            }
          }

          self.casttype = 1;
          self.caststart = self.castend;
        }

        break;
      case 1:
        if(casthit) {
          casthitangles = molotov_rebuild_angles_up_right(casthitnorm, anglestoright(self.castangles));
          stuckto = casthitent ?? var_cf2dd5cc0612b411.linkedparent;
          ent = molotov_branch_create_pool(casthitpos, casthitangles, stuckto, var_9f96afbf0099a58e, grenade);

          if(ent) {
            ent childthread molotov_pool_start();
          }

          normdot = vectordot(anglestoup(self.castangles), casthitnorm);

          if(normdot < 0.9848) {
            molotov_branch_register_cast(self.casttype, 2, casthitpos);
            self.casttype = 2;
            self.caststart = casthitpos + casthitnorm * 1;
            self.castangles = casthitangles;
          } else {
            molotov_branch_register_cast(self.casttype, 1, casthitpos);
            self.casttype = 0;
          }
        } else {
          molotov_branch_register_cast(self.casttype, undefined, undefined);
          self.caststart = self.castend;
        }

        break;
      case 2:
        if(casthit) {
          molotov_branch_register_cast(self.casttype, 3, casthitpos);
          self.casttype = 0;
          self.caststart = casthitpos + casthitnorm * 1;
        } else {
          molotov_branch_register_cast(self.casttype, undefined, undefined);
          self.casttype = 0;
        }

        break;
    }

    waittillframeend();
  }

  self.iscomplete = 1;
  self.shareddata molotov_shared_data_is_complete(1, var_9f96afbf0099a58e);
}

function private molotov_branch_is_complete(var_4a9d8dc725fefd, var_c29347975be16889, var_9f96afbf0099a58e) {
  iscomplete = 0;
  var_fda75b85789eb4d3 = undefined;

  if(!var_c29347975be16889) {
    iscomplete = self.shareddata molotov_shared_data_is_complete(undefined, var_9f96afbf0099a58e);
  }

  if(!iscomplete) {
    if(self.var_cbb55a54b632ec96) {
      iscomplete = 1;
    } else if(self.castfails >= self.var_8cc216147cfdbdd2.maxfails) {
      iscomplete = 1;
    } else if(self.casts >= self.var_8cc216147cfdbdd2.maxcasts) {
      iscomplete = 1;
    } else if(self.ents.size >= self.var_8cc216147cfdbdd2.maxents) {
      iscomplete = 1;
    } else if(var_4a9d8dc725fefd && self.branches.size > 0) {
      var_fda75b85789eb4d3 = 1;

      foreach(branch in self.branches) {
        if(!branch molotov_branch_is_complete(var_4a9d8dc725fefd, var_c29347975be16889, var_9f96afbf0099a58e)) {
          var_fda75b85789eb4d3 = 0;
          break;
        }
      }

      if(var_fda75b85789eb4d3) {
        iscomplete = 1;
      }
    }
  }

  if(iscomplete && !self.iscomplete) {
    oncompletedfunc = self.oncompletedfunc;
    self.oncompletedfunc = undefined;

    if(isDefined(oncompletedfunc)) {
      self[[oncompletedfunc]](var_9f96afbf0099a58e);
    }

    if(var_fda75b85789eb4d3) {
      iscomplete = 0;

      foreach(branch in self.branches) {
        if(!branch molotov_branch_is_complete(1, var_c29347975be16889, var_9f96afbf0099a58e)) {
          var_fda75b85789eb4d3 = 0;
          break;
        }
      }

      if(var_fda75b85789eb4d3) {
        iscomplete = 1;
      }
    }
  }

  if(iscomplete) {
    self.iscomplete = 1;
    molotov_store_branch_ents();
    self.branches = [];
  }

  return iscomplete;
}

function private molotov_branch_register_cast(casttype, casthittype, hitposition) {
  molotov_register_cast(self.shareddata);
  self.casts++;

  if(isDefined(casthittype)) {
    if(casthittype == 0 || casthittype == 1 || casthittype == 2) {
      self.castfails = 0;
    }
  } else if(casttype == 1) {
    self.castfails++;
  }

  debugmsg = undefined;

  if(isDefined(casthittype)) {
    debugmsg = undefined;

    switch (casthittype) {
      case 0:
        debugmsg = "<dev string:x29b>";
        break;
      case 1:
        debugmsg = "<dev string:x2a7>";
        break;
      case 2:
        debugmsg = "<dev string:x2b0>";
        break;
      case 3:
        debugmsg = "<dev string:x2c0>";
        break;
    }

    self.hitpositions[self.hitpositions.size] = hitposition;
    self.hittypes[self.hittypes.size] = casthittype;
  } else {
    switch (casttype) {
      case 0:
        debugmsg = "<dev string:x2c7>";
        break;
      case 1:
        debugmsg = "<dev string:x2cf>";
        break;
      case 2:
        debugmsg = "<dev string:x2d9>";
        break;
      case 3:
        debugmsg = "<dev string:x2dc>";
        break;
    }
  }

  if(level.var_569988d90e2df561) {
    if(isDefined(debugmsg)) {
      println(debugmsg);
    }
  }

}

function private molotov_create_pool(origin, angles, stuckto, owner, burnsource, burnid, starttime, var_8cc216147cfdbdd2, orientation, var_9f96afbf0099a58e) {
  scriptablename = var_9f96afbf0099a58e ?? "equip_molotov_pool_mp_p";

  if(burnsource.weapon_name == "gas_can_mp") {
    scriptablename = "equip_propane_tank_pool_br";
  }

  var_597e5cdae12a04c0 = isDefined(burnsource.blueprintdefindex) ? [#"genericblueprint", burnsource.blueprintdefindex] : undefined;
  scriptable = spawnscriptable(scriptablename, origin, angles, undefined, var_597e5cdae12a04c0);
  scriptable utility::function_8a74027bdea84771(&molotov_delete_scriptable);
  scriptable.stuckto = stuckto;
  scriptable.owner = owner;
  scriptable.burnsource = burnsource;
  scriptable.burnid = burnid;
  scriptable.starttime = starttime;
  scriptable.var_8cc216147cfdbdd2 = var_8cc216147cfdbdd2;
  scriptable.orientation = orientation;

  if(isent(stuckto)) {
    offset = rotatevectorinverted(origin - stuckto.origin, stuckto.angles);
    angleoffset = combineangles(invertangles(stuckto.angles), angles);
    scriptable utility::scriptable_setparententity(stuckto, offset, angleoffset);
  }

  if(isDefined(self.var_c4aa8bf8393e8d4d)) {
    scriptable.var_c4aa8bf8393e8d4d = self.var_c4aa8bf8393e8d4d;
    scriptable thread function_844fc7687ed733ca(self.var_c4aa8bf8393e8d4d);
  }

  scriptable thread molotov_watch_cleanup_pool();
  return scriptable;
}

function private function_844fc7687ed733ca(var_83ee444d12f0b999) {
  self endon(#"death");
  ent = spawn("script_model", (var_83ee444d12f0b999.origin[0], var_83ee444d12f0b999.origin[1], self.origin[2]));
  ent.angles = (0, 0, 0);
  posoffset = rotatevectorinverted(self.origin - ent.origin, ent.angles);
  angleoffset = combineangles(invertangles(ent.angles), self.angles);
  var_8653a2e48feb6721 = var_83ee444d12f0b999 scriptabledoorangle();
  waitframe();
  utility::scriptable_setparententity(ent, posoffset, angleoffset);

  while(true) {
    ent.angles = (0, var_83ee444d12f0b999 scriptabledoorangle() - var_8653a2e48feb6721, 0);
    waitframe();
  }
}

function molotov_branch_create_pool(origin, angles, stuckto, var_9f96afbf0099a58e, grenade) {
  up = anglestoup(angles);
  dot = vectordot(up, (0, 0, 1));
  bundle = function_3e9310b1a77da960();
  orientation = self.shareddata.orientation ?? "";

  if(dot <= -0.81915) {
    if(self.var_8cc216147cfdbdd2.typeid == "tendril" && bundle.var_ac0813437bce24ec) {
      self.var_cbb55a54b632ec96 = 1;
      return;
    }

    orientation = "Ceil";
  } else if(dot <= 0.5) {
    orientation = "Wall";
  }

  if(bundle.var_e36b84555e7df1d3 && grenade.weapon_object && grenade.weapon_object hasattachmenthash(bundle.var_e36b84555e7df1d3)) {
    starttime = self.preventstarttime + self.var_8cc216147cfdbdd2.var_3493a072c1acd244;
  } else {
    starttime = self.preventstarttime + self.var_8cc216147cfdbdd2.startdelayms;
  }

  scriptable = molotov_create_pool(origin, angles, stuckto, self.shareddata.owner, self.shareddata.burnsource, self.shareddata.burnid, starttime, self.var_8cc216147cfdbdd2, orientation, var_9f96afbf0099a58e);
  self.preventstarttime = starttime;
  self.ents[self.ents.size] = scriptable;
  scriptable molotov_register_scriptable(self.shareddata);
  return scriptable;
}

function molotov_pool_start() {
  if(self.started) {
    return;
  }

  self.started = 1;
  self endon(#"death");
  self endon(#"molotov_pool_end");

  while(gettime() < self.starttime) {
    waitframe();
  }

  if(!isDefined(self)) {
    return;
  }

  self.ended = 0;
  molotov_watch_pool();
  endimmediate = 0;

  if(isDefined(self.burnsource.var_5b038f631de3ad97)) {
    endimmediate = istrue(self.burnsource.var_5b038f631de3ad97.endimmediate);
  }

  thread molotov_pool_end(endimmediate);
}

function private molotov_watch_pool() {
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");

  if(isalive(self.stuckto)) {
    self.stuckto endon(#"death");
  }

  self notify(#"molotov_pool_watch");
  self.trigger = molotov_create_pool_trigger(self.var_8cc216147cfdbdd2.triggerradius, self.var_8cc216147cfdbdd2.triggerheight, self.var_8cc216147cfdbdd2.triggeroffset);
  molotov_pool_update_scriptable();

  if(isDefined(self.burnsource.var_5b038f631de3ad97)) {
    var_5fa3cd1f5e41f2d9 = self.burnsource.var_5b038f631de3ad97.var_17b6db336154419b ?? 6.5;
    var_5f80df1f5e1bd2b7 = self.burnsource.var_5b038f631de3ad97.flamemaxduration ?? 6.75;

    if(var_5fa3cd1f5e41f2d9 == var_5f80df1f5e1bd2b7) {
      burnloopduration = var_5fa3cd1f5e41f2d9;
    } else {
      burnloopduration = randomfloatrange(var_5fa3cd1f5e41f2d9, var_5f80df1f5e1bd2b7);
    }
  } else {
    bundle = function_3e9310b1a77da960(self.burnsource);
    burnloopduration = randomfloatrange(bundle.var_b4261d601af6a28a ?? 6.5, bundle.var_797382a688d68a64 ?? 6.75);
  }

  if(bundle.var_58cff294430da3ad) {
    thread function_e7da09d5090e0fad(burnloopduration);
  }

  wait burnloopduration;
}

function private function_e7da09d5090e0fad(var_b592c4615cc3bc4c) {
  self endon(#"death");
  self endon(#"molotov_pool_end");
  self function_70576dbab4f88e19("molotovLoopDuration", 0);
  var_96cedc791ce2d454 = var_b592c4615cc3bc4c / 2;
  wait var_96cedc791ce2d454;

  if(utility::function_de1f80d93273abf5()) {
    self function_70576dbab4f88e19("molotovLoopDuration", 1);
  }
}

function molotov_pool_end(immediate) {
  self endon(#"death");

  if(self.ended) {
    return;
  }

  self.ended = 1;
  self.var_a34c4611dfb67c37 = 1;
  self notify(#"molotov_pool_end");
  molotov_pool_update_scriptable();
  bundle = function_3e9310b1a77da960(self.burnsource);

  if(!immediate) {
    wait bundle.var_1a52d576e5c859bb ?? 1;
  }

  if(isDefined(self.trigger)) {
    self.trigger thread molotov_delete_trigger();
  }

  if(!immediate) {
    wait 3.5;
  }

  thread molotov_delete_scriptable();
}

function private molotov_watch_cleanup_pool() {
  self endon(#"death");
  molotov_watch_cleanup_pool_internal();
  thread molotov_delete_scriptable();
}

function private molotov_watch_cleanup_pool_internal() {
  self.owner endon(#"disconnect");
  self.owner endon(#"joined_team");

  if(isalive(self.stuckto)) {
    self.stuckto endon(#"death");
  }

  self waittill(#"forever");
}

function private function_1bd51045bb440e71(var_83ee444d12f0b999, triggeroffset) {
  self endon(#"death");

  while(true) {
    self.origin = var_83ee444d12f0b999.origin - anglestoup(var_83ee444d12f0b999.angles) * triggeroffset;
    self.angles = var_83ee444d12f0b999.angles;
    waitframe();
  }
}

function private molotov_create_pool_trigger(triggerradius, triggerheight, triggeroffset) {
  var_b8d7b4a6f5ccf1b3 = isent(self.stuckto) && (!isai(self.stuckto) || isalive(self.stuckto));
  var_aac7e6188083f575 = var_b8d7b4a6f5ccf1b3 ? "trigger_rotatable_radius" : "noent_volume_trigger_radius";
  origin = self.origin - anglestoup(self.angles) * triggeroffset;

  if(var_aac7e6188083f575 == "noent_volume_trigger_radius" && self.orientation == "Ceil") {
    origin -= (0, 0, triggerheight);
  }

  var_bb32ed4005de239c = level.var_ddb0652fbf187f6e ?? 0;
  trigger = spawn(var_aac7e6188083f575, origin, var_bb32ed4005de239c, triggerradius, triggerheight);
  trigger.angles = self.angles;
  trigger.scriptable = self;
  self.trigger = trigger;

  if(level.dbgmolodrawhits) {
    cylinder(origin, origin + (0, 0, triggerheight), triggerradius, (1, 0, 0), 0, 10000);
  }

  if(var_b8d7b4a6f5ccf1b3) {
    trigger enablelinkTo();
    trigger linkTo(self.stuckto);
  } else if(isDefined(self.var_c4aa8bf8393e8d4d)) {
    trigger thread function_1bd51045bb440e71(self.var_c4aa8bf8393e8d4d, triggeroffset);
  }

  if(var_aac7e6188083f575 == "trigger_rotatable_radius") {
    trigger hide();
  }

  struct = spawnStruct();
  struct.trigger = trigger;
  struct.attacker = self.owner;
  struct.inflictor = self.burnsource;
  struct.killcament = self.burnsource;
  struct.burnid = self.burnid;
  struct.stuckto = self.stuckto;
  struct.starttime = self.starttime;
  struct.playersintrigger = [];
  trigger.struct = struct;
  struct thread molotov_watch_pool_trigger_enter();
  struct thread molotov_watch_pool_trigger_exit();
  struct thread molotov_cleanup_pool_trigger();
  trigger molotov_register_trigger();
  return trigger;
}

function private molotov_watch_pool_trigger_enter() {
  if(isDefined(self.inflictor)) {
    self.inflictor endon(#"death");
  }

  level endon(#"game_ended");
  self.trigger endon(#"death");
  self.attacker endon(#"disconnect");
  self.attacker endon(#"joined_team");

  while(true) {
    self.trigger waittill(#"trigger", entity);

    if(!isPlayer(entity) && !isagent(entity) && !(entity vehicle::is_vehicle() && vehicle_damage::get_data(entity vehicle::get_ref()).var_24bf434df6ca4c8b) && !function_d115d9398073878d(entity)) {
      continue;
    }

    if(isPlayer(entity) && !player::isreallyalive(entity)) {
      continue;
    }

    if(entity.isjuggernaut && entity.juggcontext.var_307d13ca97e891d9) {
      continue;
    }

    entnum = entity getentitynumber();

    if(isDefined(self.playersintrigger[entnum])) {
      continue;
    }

    self.playersintrigger[entnum] = entity;
    entity molotov_start_burning(self.attacker, self.inflictor, self.killcament, self.stuckto, self.burnid, self.starttime);
    waittime = level.gamemodebundle.var_acf417e8577b1168;

    if(isDefined(waittime)) {
      wait waittime;
    }
  }
}

function private molotov_watch_pool_trigger_exit() {
  level endon(#"game_ended");
  self.trigger endon(#"death");

  while(true) {
    foreach(playerentnum, player in self.playersintrigger) {
      if(!isDefined(player)) {
        continue;
      }

      if(!player::isreallyalive(player)) {
        continue;
      }

      if(player istouching(self.trigger)) {
        continue;
      }

      self.playersintrigger[playerentnum] = undefined;

      if(utility::callsharedfunc(#"hash_4ebb536fa5369d75", #"hash_48a422748ecc9bde")) {
        player utility::callsharedfunc(#"hash_4ebb536fa5369d75", #"hash_ab5112d64a237129");
      }

      player molotov_stop_burning(self.burnid);
    }

    waitframe();
  }
}

function private molotov_cleanup_pool_trigger() {
  level endon(#"game_ended");
  molotov_cleanup_pool_trigger_end_early();

  foreach(playerentnum, player in self.playersintrigger) {
    if(!isDefined(player)) {
      continue;
    }

    if(!player::isreallyalive(player)) {
      continue;
    }

    self.playersintrigger[playerentnum] = undefined;
    player molotov_stop_burning(self.burnid);
  }

  if(isvalidmissile(self.inflictor)) {
    self.inflictor forcehidegrenadehudwarning(1);
  }

  if(isDefined(self.trigger)) {
    self.trigger thread molotov_delete_trigger();
  }
}

function private molotov_cleanup_pool_trigger_end_early() {
  self.trigger endon(#"death");
  self.attacker endon(#"disconnect");
  self.attacker endon(#"joined_team");

  if(isalive(self.stuckto)) {
    self.stuckto endon(#"death");
  }

  self waittill(#"forever");
}

function private function_c0f1cedb65e4270c(state, bundle) {
  if(bundle.var_27b3c1e001f19263.size > 0) {
    foreach(override_state in bundle.var_27b3c1e001f19263) {
      if(!(isDefined(override_state.locationtype) && isDefined(override_state.firetype) && isDefined(override_state.overridestate))) {
        continue;
      }

      locationstr = override_state.locationtype;

      if(override_state.locationtype == "Ground") {
        locationstr = "";
      }

      defaultstatename = override_state.firetype + locationstr;

      if(defaultstatename === state) {
        return override_state.overridestate;
      }
    }
  }

  return state;
}

function private molotov_pool_update_scriptable() {
  bundle = function_3e9310b1a77da960(self.burnsource);
  state = self.var_8cc216147cfdbdd2.typeid + (self.var_a34c4611dfb67c37 ? "DieDown" : "") + self.orientation;
  state = function_c0f1cedb65e4270c(state, bundle);
  self setscriptablepartstate("effects", state, 0);

  if(bundle.var_b2bcc33572c0bd72 && self.var_8cc216147cfdbdd2.typeid == "coreCenter" && !self.var_a34c4611dfb67c37 && isDefined(self.owner.team)) {
    self function_474bcbb86b733bef("effects", self.owner.team);
  }
}

function private molotov_branch_create_sub_branch(id, starttime, firstforwarddist, firstforwardmindist, firstforwardmodanglesfunc, firstforwarddistwall, maxcasts, maxents, startbranch, var_9f96afbf0099a58e, var_5e91f7306f9e558f) {
  shareddata = self.shareddata;
  var_8cc216147cfdbdd2 = function_d314556c83ef2be5(id);

  if(isDefined(self.var_8cc216147cfdbdd2)) {
    if(self.castfails > self.var_8cc216147cfdbdd2.maxfails) {
      return;
    }

    if(self.castfails > var_8cc216147cfdbdd2.maxfails) {
      return;
    }
  }

  if(isDefined(firstforwarddist)) {
    var_8cc216147cfdbdd2.firstforwarddist = firstforwarddist;
  }

  if(isDefined(firstforwardmindist)) {
    var_8cc216147cfdbdd2.firstforwardmindist = firstforwardmindist;
  }

  if(isDefined(firstforwardmodanglesfunc)) {
    var_8cc216147cfdbdd2.firstforwardmodanglesfunc = firstforwardmodanglesfunc;
  }

  if(isDefined(firstforwarddistwall)) {
    var_8cc216147cfdbdd2.firstforwarddistwall = firstforwarddistwall;
  }

  if(isDefined(maxcasts)) {
    var_8cc216147cfdbdd2.maxcasts = maxcasts;
  }

  if(isDefined(maxents)) {
    var_8cc216147cfdbdd2.maxents = maxents;
  }

  branch = molotov_create_branch(shareddata, var_8cc216147cfdbdd2, self, self.caststart, self.castangles, undefined, self.casttype, self.preventstarttime);

  branch.id = var_5e91f7306f9e558f;

  branch.castfails = self.castfails;
  self.branches[self.branches.size] = branch;
  shareddata.branches[shareddata.branches.size] = branch;

  if(startbranch) {
    branch thread molotov_start_branch(var_9f96afbf0099a58e);
    utility::delaythread(10, &molotov_cleanup_branch, branch, 1);
  }

  return branch;
}

function private molotov_branch_create_forward_tendril_cone(var_9f96afbf0099a58e) {
  branch = molotov_branch_create_sub_branch("tendril", self.preventstarttime, 35, 8, undefined, 44, undefined, undefined, 1, var_9f96afbf0099a58e, "forward_tendril_cone");
}

function private molotov_branch_create_left_tendril_cone(var_9f96afbf0099a58e) {
  branch = molotov_branch_create_sub_branch("tendril", self.preventstarttime, 35, 8, &molotov_left_tendril_mod_angles, 44, undefined, undefined, 1, var_9f96afbf0099a58e, "left_tendril_cone");
}

function private molotov_branch_create_right_tendril_cone(var_9f96afbf0099a58e) {
  branch = molotov_branch_create_sub_branch("tendril", self.preventstarttime, 35, 8, &molotov_right_tendril_mod_angles, 44, undefined, undefined, 1, var_9f96afbf0099a58e, "right_tendril_cone");
}

function molotov_branch_create_tendril_radial(var_9f96afbf0099a58e) {
  branch = molotov_branch_create_sub_branch("tendril", self.preventstarttime, 35, 8, &molotov_tendril_mod_angles_radial, 44, 6, 1, 1, var_9f96afbf0099a58e, "tendril_radial");
}

function private molotov_rotate_angles_about_up(angles, amount) {
  forward = anglesToForward(angles);
  up = anglestoup(angles);
  right = undefined;
  forward = rotatepointaroundvector(up, forward, amount);
  right = vectorNormalize(vectorcross(forward, up));
  up = vectorcross(right, forward);
  return axistoangles(forward, right, up);
}

function private molotov_left_tendril_mod_angles(angles) {
  amount = randomfloatrange(50, 75);
  return molotov_rotate_angles_about_up(angles, amount);
}

function private molotov_right_tendril_mod_angles(angles) {
  amount = -1 * randomfloatrange(50, 75);
  return molotov_rotate_angles_about_up(angles, amount);
}

function private molotov_tendril_mod_angles_radial(angles) {
  amount = randomfloatrange(-60, 60);
  return molotov_rotate_angles_about_up(angles, amount);
}

function molotov_cleanup_burn_source() {
  self endon(#"death");
  wait 20;
  self delete();
}

function private molotov_cleanup_grenade(grenade) {
  grenade endon(#"death");
  utility::waittill_any("disconnect", "joined_team");
  grenade delete();
}

function private molotov_get_level_data() {
  assert(isDefined(level.molotov), "<dev string:x2e1>");
  return level.molotov;
}

function function_d314556c83ef2be5(castid) {
  bundle = function_3e9310b1a77da960();

  if(castid == "coreCenter") {
    return structcopy(bundle.var_f6f5ac8ff65f04a8);
  } else if(castid == "core") {
    return structcopy(bundle.var_e49e62c5ddf71be1);
  } else if(castid == "tendril") {
    return structcopy(bundle.var_394db5a246de59ce);
  } else if(castid == "cone") {
    return structcopy(bundle.var_d8fc6e1ab4620775);
  }

  assertmsg("<dev string:x318>" + castid);
  return bundle.var_394db5a246de59ce;
}

function private molotov_get_cast_dir(angles, casttype) {
  switch (casttype) {
    case 0:
      return anglesToForward(angles);
    case 1:
      return (-1 * anglestoup(angles));
    case 2:
      return anglestoup(angles);
    case 3:
      return self.var_b823966cf8de67e1;
  }
}

function private molotov_get_cast_dist(casttype, var_8cc216147cfdbdd2, iswallcast) {
  switch (casttype) {
    case 0:
      if(isDefined(var_8cc216147cfdbdd2.firstforwarddist)) {
        return var_8cc216147cfdbdd2.firstforwarddist;
      } else if(iswallcast && isDefined(var_8cc216147cfdbdd2.distforwardwall)) {
        return var_8cc216147cfdbdd2.distforwardwall;
      } else {
        return var_8cc216147cfdbdd2.distforward;
      }
    case 1:
      return var_8cc216147cfdbdd2.distdown;
    case 2:
      return var_8cc216147cfdbdd2.distup;
    case 3:
      return var_8cc216147cfdbdd2.var_4c90a31b08ed77f9;
  }
}

function molotov_get_cast_contents() {
  return physics_createcontents(["physicscontents_missileclip", "physicscontents_glass", "physicscontents_water", "physicscontents_item", "physicscontents_vehicle"]);
}

function molotov_rebuild_angles_up_right(up, right) {
  forward = vectorNormalize(vectorcross(up, right));
  right = vectorcross(forward, up);
  return axistoangles(forward, right, up);
}

function molotov_rebuild_angles_up_forward(up, forward) {
  right = vectorNormalize(vectorcross(forward, up));
  forward = vectorcross(up, right);
  return axistoangles(forward, right, up);
}

function function_3e9310b1a77da960(grenade) {
  outbundle = undefined;

  if(!isDefined(level)) {
    return outbundle;
  }

  if(isDefined(level.var_66fd79d91a313ecc) && isDefined(grenade)) {
    outbundle = [[level.var_66fd79d91a313ecc]](grenade);

    if(isDefined(outbundle)) {
      return outbundle;
    }
  }

  if(!isDefined(level.molotov)) {
    return outbundle;
  }

  if(!isDefined(level.molotov.bundledata)) {
    bundledata = equipment_mp::getequipmentbundlefromweaponname("molotov_mp");

    if(!isDefined(bundledata)) {
      bundledata = level.equipment.table["equip_molotov"].bundle;
    }

    level.molotov.bundledata = bundledata;
  }

  outbundle = level.molotov.bundledata;
  return outbundle;
}

function private molotov_start_burning(attacker, inflictor, killcament, stuckto, id, starttime) {
  if(isunderwater()) {
    return;
  }

  if(utility::function_92f6c5dd7f8b6166("molotov", attacker.team)) {
    return;
  }

  if(!isDefined(id)) {
    assert(isDefined(attacker), "<dev string:x32e>");
  }

  function_4c1d64175bda61ba();
  function_31e0900547dc4545(attacker, inflictor, killcament, stuckto, id, starttime);
  player::codcastersetplayerstatuseffect("fire", -1);
  thread molotov_update_burning();
}

function private molotov_stop_burning(id) {
  info = molotov_get_burning_info();

  if(!isDefined(info)) {
    return;
  }

  source = molotov_get_burning_source(info, id);

  if(isDefined(source)) {
    if(source.count > 0) {
      source.count--;
    }

    if(source.count == 0) {
      info.sources[source.id] = undefined;
    }
  }
}

function molotov_burn_for_time(time, attacker, inflictor, killcament) {
  self endon(#"death_or_disconnect");
  self endon(#"clear_burning");
  id = molotov_get_next_burning_id();
  molotov_start_burning(attacker, inflictor, killcament, self, id);
  wait time;
  molotov_stop_burning(id);
}

function function_574ec38e92d90ce9(note, attacker, inflictor, killcament) {
  self endon(#"death_or_disconnect");
  self endon(#"clear_burning");
  id = molotov_get_next_burning_id();
  molotov_start_burning(attacker, inflictor, killcament, self, id);
  self waittill(note);
  molotov_stop_burning(id);
}

function molotov_clear_burning(immediate) {
  self notify(#"clear_burning");

  if(isDefined(self.burninginfo.sources)) {
    foreach(source in self.burninginfo.sources) {
      self.burninginfo.sources[source.id] = undefined;
    }
  }

  if(isagent(self)) {
    level thread ai::remove_blackboard_isburning(self);
  }

  player::codcastersetplayerstatuseffect("fire", 0);
  self.burninginfo = undefined;

  if(isPlayer(self) && callback::exists(#"hash_566efdfdef29a72", &function_ae70f0a027613cba)) {
    callback::remove(#"hash_566efdfdef29a72", &function_ae70f0a027613cba);
  }
}

function private function_ae70f0a027613cba(params) {
  if(level.var_5026f1e2b78e3e22) {
    molotov_clear_burning(1);
  }
}

function private molotov_update_burning() {
  self endon(#"death_or_disconnect");
  self endon(#"clear_burning");
  level endon(#"game_ended");
  self notify(#"update_burning");
  self endon(#"update_burning");
  thread molotov_cleanup_burning();
  info = molotov_get_burning_info();

  if(gettime() <= info.updatetimestamp) {
    waitframe();
  }

  var_dda038722457ed1 = 0;

  while(isalive(self) || self.var_68d56cb9e7f0999a) {
    info = molotov_get_burning_info();

    if(isunderwater()) {
      thread molotov_clear_burning();
    }

    foreach(source in info.sources) {
      if(!source molotov_burning_source_is_valid()) {
        info.sources[source.id] = undefined;
      }
    }

    if(info.sources.size > 0) {
      info.timeoff = 0;
      info.timeon += 0.05;
      damagedealt = 0;

      if(info.timetodamage <= 0 || !info.firstdamagedone) {
        var_e6cd0fcfc3f168e9 = undefined;
        var_215935fb02f1d6c3 = 0;

        foreach(source in info.sources) {
          if(info.sources.size > 1) {
            foo = 1;
          }

          damage = function_a0ee25f16dc19376(source, info.timeon);

          if(damage > var_215935fb02f1d6c3) {
            var_e6cd0fcfc3f168e9 = source;
            var_215935fb02f1d6c3 = damage;
          }
        }

        if(isDefined(var_e6cd0fcfc3f168e9)) {
          damageorigin = function_cc517a513d29e460(var_e6cd0fcfc3f168e9);
          burnbundle = var_e6cd0fcfc3f168e9.bundle;
          meansofdeath = burnbundle.means_of_death ?? "MOD_EXPLOSIVE";
          self.var_553ae45c1a5786fb = gettime();
          inflictor = undefined;

          if(isDefined(var_e6cd0fcfc3f168e9.inflictor)) {
            inflictor = var_e6cd0fcfc3f168e9.inflictor;
          }

          if(isagent(self) && !var_dda038722457ed1) {
            molotovburnenemy(damageorigin);
            var_dda038722457ed1 = 1;
          }

          if(burnbundle.var_e64e0870a69922db && damage >= self.health) {
            throttle::throttle_wait_in_queue(level.molotovdamagethrottle, self);
          }

          if(!isDefined(self)) {
            return;
          }

          if(isDefined(burnbundle.var_61041a515545d346) && var_215935fb02f1d6c3 >= self.health) {
            self.var_e797f68de73ece4e = burnbundle.var_61041a515545d346;
          }

          if(var_e6cd0fcfc3f168e9.var_a1914c698c2f3b20) {
            var_8e043291fa29f8db = function_217d26d5d72e60e1(var_e6cd0fcfc3f168e9.attacker);

            if(isPlayer(var_8e043291fa29f8db)) {
              var_f0b03a609b4a60b = var_e6cd0fcfc3f168e9.var_f0b03a609b4a60b ?? var_e6cd0fcfc3f168e9.var_a1914c698c2f3b20;
              var_8e043291fa29f8db weapon_utility::function_502496613f00eb2a(var_e6cd0fcfc3f168e9.var_a1914c698c2f3b20, var_f0b03a609b4a60b);
            }
          }

          damageflags = 65536;

          if(burnbundle.var_1f8245a2ed38024) {
            var_1f8245a2ed38024 = isarray(burnbundle.var_1f8245a2ed38024) ? burnbundle.var_1f8245a2ed38024 : [burnbundle.var_1f8245a2ed38024];

            foreach(flag in var_1f8245a2ed38024) {
              damageflags |= flag;
            }
          }

          if(self.var_68d56cb9e7f0999a && !self isscriptable()) {
            self scriptabledodamage(var_215935fb02f1d6c3, inflictor, var_e6cd0fcfc3f168e9.attacker, damageorigin, undefined, meansofdeath, var_e6cd0fcfc3f168e9.var_a1914c698c2f3b20);
          } else {
            self dodamage(var_215935fb02f1d6c3, damageorigin, var_e6cd0fcfc3f168e9.attacker, inflictor, meansofdeath, var_e6cd0fcfc3f168e9.var_a1914c698c2f3b20, "none", undefined, damageflags);
          }

          damagedealt = 1;
          info.firstdamagedone = 1;
          info.timetodamage = burnbundle.var_29dd3c8b7a515774 ?? 0.25;
        }
      }

      if(!damagedealt) {
        info.timetodamage -= 0.05;
      }
    } else {
      info.timeoff += 0.05;

      if(info.timeoff >= 0.25) {
        thread molotov_clear_burning();
      }
    }

    info.updatetimestamp = gettime();
    wait 0.05;
  }
}

function private function_217d26d5d72e60e1(attacker) {
  if(!attacker) {
    return;
  }

  if(!isPlayer(attacker)) {
    if(isPlayer(attacker.owner)) {
      return attacker.owner;
    } else if(isPlayer(attacker.var_bd22ba6c600a23a3)) {
      return attacker.var_bd22ba6c600a23a3;
    }
  }

  return attacker;
}

function private function_cc517a513d29e460(source) {
  if(isDefined(source.inflictor)) {
    return source.inflictor.origin;
  }

  return source.attacker.origin;
}

function private function_a0ee25f16dc19376(source, timeon) {
  burnbundle = source.bundle;
  damageorigin = function_cc517a513d29e460(source);

  if(burnbundle.var_4aadd79a2305447) {
    if(!isDefined(source.starttime)) {
      source.starttime = gettime();
    }

    timeon = (gettime() - source.starttime) / 1000;
  }

  if(!self.var_3343534bd4a927d8) {
    var_1e45fc87d4c6c493 = self damageconetrace(damageorigin);
  } else {
    var_1e45fc87d4c6c493 = 1;
  }

  if(var_1e45fc87d4c6c493 == 0) {
    return 0;
  }

  bundle = function_3e9310b1a77da960();
  var_f5e5cfd6c2b781f1 = bundle.var_c7709714d768097c && source.inflictor.weapon_object && source.inflictor.weapon_object hasattachmenthash(bundle.var_c7709714d768097c);
  stage3time = burnbundle.var_726e9b33a65af54f ?? 1.5;
  stage2time = burnbundle.var_209153533613c440 ?? 0.5;

  if(var_f5e5cfd6c2b781f1) {
    damage = burnbundle.var_47d856eff90235e9 ?? 0;
  } else {
    damage = burnbundle.var_c3f25b11c2247a29 ?? 0;
  }

  if(timeon > stage3time) {
    if(var_f5e5cfd6c2b781f1) {
      damage = burnbundle.var_eb99e6b002e495d3 ?? 0;
    } else {
      damage = burnbundle.var_7ceb375188b38c13 ?? 0;
    }
  } else if(timeon > stage2time) {
    if(var_f5e5cfd6c2b781f1) {
      damage = burnbundle.var_51784736e1613a44 ?? 0;
    } else {
      damage = burnbundle.var_78880e1476d45684 ?? 0;
    }
  }

  if(isPlayer(self)) {
    damage_scalar = burnbundle.var_13727c7357581d8d ?? 1;
    damage *= damage_scalar;
  }

  if((isPlayer(self) || isagent(self)) && self ismeatshieldvictim()) {
    damage *= level.meatshieldhealthscale ?? 1;
  }

  damage *= var_1e45fc87d4c6c493;

  if(burnbundle.var_9053adff1df4a849 && isDefined(source.stuckto) && source.stuckto == self) {
    if(damage >= self.health) {
      damage = self.health - 1;
    }
  }

  if(isDefined(burnbundle.var_349cfc3c57636b4b)) {
    var_af3132f85e42f52 = self[[burnbundle.var_349cfc3c57636b4b]](source);

    if(isDefined(var_af3132f85e42f52) && var_af3132f85e42f52 != -1) {
      return var_af3132f85e42f52;
    }
  }

  return damage;
}

function private molotovburnenemy(origin) {
  if(self._blackboard) {
    self._blackboard.isburning = 1;
  }

  self.burningdirection = undefined;
  right = anglestoright(self.angles);
  var_6ee32f0f8a9aa93 = vectorNormalize(origin - self.origin);

  if(vectordot(right, var_6ee32f0f8a9aa93) > 0) {
    self.burningdirection = "right";
    return;
  }

  self.burningdirection = "left";
}

function molotov_is_burning() {
  info = molotov_get_burning_info();
  return isDefined(info) && info.sources.size > 0;
}

function private function_4c1d64175bda61ba() {
  if(!isDefined(self.burninginfo)) {
    info = spawnStruct();
    info.timeon = 0;
    info.timeoff = 0;
    info.timetodamage = 0.25;
    info.updatetimestamp = 0;
    info.victim = self;
    info.sources = [];
    info.firstdamagedone = 0;
    self.burninginfo = info;

    if(isPlayer(self) && !callback::exists(#"hash_566efdfdef29a72", &function_ae70f0a027613cba)) {
      callback::add(#"hash_566efdfdef29a72", &function_ae70f0a027613cba);
    }
  }
}

function private molotov_get_burning_info(create) {
  return self.burninginfo;
}

function private function_31e0900547dc4545(attacker, inflictor, killcament, stuckto, id, starttime) {
  info = molotov_get_burning_info();

  if(!isDefined(info.sources[id])) {
    source = spawnStruct();
    source.attacker = attacker;
    source.inflictor = inflictor;
    source.hasinflictor = isDefined(inflictor);
    source.killcament = killcament;
    source.stuckto = stuckto;
    source.info = info;
    source.id = id;
    source.starttime = starttime;
    source.count = 1;
    source.var_f0b03a609b4a60b = inflictor.weapon_object;

    if(!source.var_f0b03a609b4a60b && inflictor.weapon_name) {
      if(inflictor.weapon_name == "napalm_burst_augment") {
        inflictor.weapon_name = % "sat_molotov_zm_napalmburst";
      }

      source.var_f0b03a609b4a60b = utility::function_64003742d8f5c781(inflictor.weapon_name);
    }

    var_2a6de227f53419d = isDefined(inflictor.var_5b038f631de3ad97) && (isPlayer(self) || inflictor.var_5b038f631de3ad97.var_35807474702938c6 && isagent(self));

    if(var_2a6de227f53419d) {
      source.bundle = inflictor.var_5b038f631de3ad97;
    } else {
      source.bundle = function_3e9310b1a77da960(inflictor);
    }

    source.var_a1914c698c2f3b20 = utility::function_64003742d8f5c781(source.bundle.useweapon ?? "molotov_mp");
    info.sources[id] = source;
    return;
  }

  info.sources[id].count++;
}

function private molotov_get_burning_source(info, id) {
  source = info.sources[id];
  return source;
}

function molotov_burning_source_is_valid() {
  if(!isDefined(self.attacker)) {
    return false;
  }

  if(!isDefined(self.info.victim)) {
    return false;
  }

  if(isPlayer(self.info.victim) && !player::isreallyalive(self.info.victim)) {
    return false;
  }

  if(self.attacker != self.info.victim && !player_utility::playersareenemies(self.attacker, self.info.victim) && isDefined(self.inflictor) && !self.inflictor.var_8ff93b06c28b78e2 && !function_d115d9398073878d(self.info.victim) && !self.info.victim.var_68d56cb9e7f0999a) {
    return false;
  }

  if(self.hasinflictor && !isDefined(self.inflictor)) {
    return false;
  }

  if(self.count <= 0) {
    return false;
  }

  return true;
}

function molotov_get_next_burning_id() {
  leveldata = molotov_get_level_data();

  if(!isDefined(leveldata.burningid)) {
    leveldata.burningid = 0;
  }

  id = leveldata.burningid;
  leveldata.burningid++;
  return id;
}

function private molotov_cleanup_burning() {
  self notify(#"cleanup_burning");
  self endon(#"cleanup_burning");
  childthread molotov_cleanup_burning_on_death();
  childthread molotov_cleanup_burning_on_game_end();
}

function private molotov_cleanup_burning_on_death() {
  self endon(#"disconnect");
  self endon(#"clear_burning");
  level endon(#"game_ended");
  self waittill(#"death");
  thread molotov_clear_burning(1);
}

function private molotov_cleanup_burning_on_game_end() {
  self endon(#"death_or_disconnect");
  self endon(#"clear_burning");
  level waittill(#"game_ended");
  thread molotov_clear_burning();
}

function private molotov_on_player_damaged(data) {
  if(data.meansofdeath == "MOD_IMPACT") {
    return true;
  }

  bundle = function_3e9310b1a77da960();

  if(data.attacker) {
    hitmarkersoundalias = utility::callsharedfunc(#"hud", #"hash_785d65fc31ffd85", 0);

    if(hitmarkersoundalias) {
      data.attacker playlocalsound(hitmarkersoundalias);
    }
  }

  data.victim thread damage_effects::enableburnfxfortime(0.5, undefined, bundle.var_a0477622ba8b51c8, bundle.var_d399d81ccb8fce5d);
  return true;
}

function private function_d2f760d9ab0e9a9d(data) {
  if(!(isDefined(data.attacker) && isDefined(data.victim)) || data.attacker == data.victim || !(data.inflictor.equipmentref == "equip_molotov")) {
    return;
  }

  data.inflictor thread function_70f83f8498993333();
}

function private function_70f83f8498993333() {
  self notify(#"hash_d44d468df933b29e");
  self endon(#"hash_d44d468df933b29e");
  self endon(#"death");

  if(!isDefined(self.var_de70aa57113c48c3)) {
    self.var_de70aa57113c48c3 = 0;
  }

  self.var_de70aa57113c48c3++;

  if(isDefined(self.owner) && self.var_de70aa57113c48c3 % 2 == 0) {
    self.owner thread points::doscoreevent(#"double_molotov");
  }

  wait 2;
  self.var_de70aa57113c48c3 = 0;
}

function private function_48a9cd9f27dcf8b6(params) {
  bundle = function_3e9310b1a77da960();
  grenades = getentarrayinradius("grenade", #classname, params.origin, params.radius);

  if(grenades && grenades.size > 0) {
    foreach(grenade in grenades) {
      if(grenade.equipmentref == "equip_molotov") {
        grenade thread function_a6500f32739907f();
      }
    }
  }

  if(level.molotov.scriptables) {
    var_e1d36039d0a50cc2 = [];

    foreach(var_3bf1a6c3e2687616 in level.molotov.scriptables) {
      var_ae72a4375a0d5cd5 = params.origin[2] - 10;
      toppoint = params.origin[2] + params.height + 10;

      if(utility::ispointinsidecircle(var_3bf1a6c3e2687616.origin, params.origin, params.radius) && var_3bf1a6c3e2687616.origin[2] >= var_ae72a4375a0d5cd5 && var_3bf1a6c3e2687616.origin[2] <= toppoint) {
        var_e1d36039d0a50cc2[var_e1d36039d0a50cc2.size] = var_3bf1a6c3e2687616;
      }
    }

    foreach(item in var_e1d36039d0a50cc2) {
      item thread molotov_pool_end(1);
    }
  }
}

function function_a6500f32739907f() {
  if(!self) {
    return;
  }

  if(!self.var_aa9f5a40a2f4cec1) {
    self.var_aa9f5a40a2f4cec1 = 1;
    thread utility::callsharedfunc(#"analytics", #"hash_e348d92f8fdade0c", {
      #position: self.origin, #attacker: self.owner, #ent: self
    });
  }

  bundle = function_3e9310b1a77da960(self);
  var_184e4da13be19a8c = bundle.var_184e4da13be19a8c ?? 0.5;
  wait var_184e4da13be19a8c;
  function_884f345c3db7df55(1);
}

function private molotov_watch_fx() {
  self notify(#"hash_945ace4911ac05f2");
  self endon(#"hash_945ace4911ac05f2");
  self endon(#"death_or_disconnect");
  bundle = function_3e9310b1a77da960();
  var_b2a6b1f0e1ac6518 = bundle.useweapon ?? "molotov_mp";
  var_ae464a13e88741b4 = 0;

  while(true) {
    var_9a829255481a6f05 = 0;
    objweapon = self getheldoffhand();

    if(!isnullweapon(objweapon) && objweapon.basename == var_b2a6b1f0e1ac6518) {
      var_9a829255481a6f05 = 1;
    }

    if(var_9a829255481a6f05 && !var_ae464a13e88741b4) {
      thread molotov_begin_fx();
    } else if(var_ae464a13e88741b4 && !var_9a829255481a6f05) {
      thread molotov_end_fx();
    }

    var_ae464a13e88741b4 = var_9a829255481a6f05;
    waitframe();
  }
}

function private molotov_begin_fx() {
  self endon(#"death_or_disconnect");
  self endon(#"molotov_end_fx");
  self.playingmolotovwickfx = 1;
  self setscriptablepartstate("equipMtovFXWorld", "neutral", 0);
  self setscriptablepartstate("equipMtovFXView", "active", 0);
  waittime = 0.4;
  wait waittime;
  self setscriptablepartstate("equipMtovFXWorld", "active", 0);
  self waittill(#"offhand_fired");
  waitframe();
  thread molotov_end_fx();
}

function private molotov_end_fx() {
  self notify(#"molotov_end_fx");

  if(self.playingmolotovwickfx) {
    self setscriptablepartstate("equipMtovFXWorld", "neutral", 0);
    self setscriptablepartstate("equipMtovFXView", "neutral", 0);
  }

  self.playingmolotovwickfx = undefined;
}

function molotov_clear_fx() {
  self notify(#"hash_945ace4911ac05f2");
  thread molotov_end_fx();
}

function private molotov_cleanup_branch(branch, immediate) {
  branch notify(#"hash_c6d3f4c379c80dcc");

  if(isDefined(branch.ents)) {
    foreach(scriptable in branch.ents) {
      if(isDefined(scriptable)) {
        scriptable thread molotov_pool_end(immediate);
      }
    }
  }

  if(isDefined(branch.shareddata)) {
    branch.shareddata = undefined;
  }
}

function molotov_cleanup_pool(grenade, immediate) {
  if(isDefined(grenade.shareddata)) {
    if(isDefined(grenade.shareddata.branches)) {
      foreach(branch in grenade.shareddata.branches) {
        molotov_cleanup_branch(branch, immediate);
      }
    }

    if(isDefined(grenade.shareddata.oldbranchents)) {
      foreach(scriptable in grenade.shareddata.oldbranchents) {
        if(isDefined(scriptable)) {
          scriptable thread molotov_pool_end(immediate);
        }
      }
    }

    grenade.shareddata = undefined;
  }
}

function function_884f345c3db7df55(immediate) {
  molotov_cleanup_pool(self, istrue(immediate));

  if(isDefined(self.shareddata.burnsource)) {
    self.shareddata.burnsource delete();
  }
}

function function_a4ebfb83ec0621b9(callbackfunction) {
  self.elevatordoorsclosecallback = callbackfunction;
}

function private isunderwater() {
  return (isPlayer(self) || isagent(self)) && self isswimunderwater();
}

function molotov_branch_draw_hits() {
  while(true) {
    if(self.shareddata.iscomplete) {
      break;
    }

    if(self.iscomplete) {
      break;
    }

    if(level.dbgmolodrawhits) {
      ids = getarraykeys(self.hitpositions);

      foreach(id in ids) {
        hitposition = self.hitpositions[id];
        hittype = self.hittypes[id];
        function_754027d2d07f55e9(hitposition, hittype, 0.05);
      }
    }

    wait 0.05;
  }

  if(level.dbgmolodrawhits) {
    ids = getarraykeys(self.hitpositions);

    foreach(id in ids) {
      hitposition = self.hitpositions[id];
      hittype = self.hittypes[id];
      function_754027d2d07f55e9(hitposition, hittype, 5);
    }
  }
}

function private function_754027d2d07f55e9(hitposition, hittype, duration) {
  color = undefined;

  switch (hittype) {
    case 0:
      color = (1, 1, 0);
      break;
    case 2:
      color = (1, 0, 0);
      break;
    case 3:
      color = (0, 0, 1);
      break;
    default:
      color = (1, 1, 1);
      break;
  }

  thread debug::drawsphere(hitposition, 2, duration, color);
}

# /