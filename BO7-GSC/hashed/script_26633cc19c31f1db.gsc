/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26633cc19c31f1db.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_c130.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\devgui;
#using scripts\common\math;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\outofbounds;

#namespace namespace_9f3964457e09acb7;

function private autoexec __init__system__() {
  system::register(#"hash_36a29236314b7c74", undefined, &pre_main, undefined);
}

function private pre_main() {
  function_bf11b1a1459e1478();

  if(!level.package_airdrop.enabled) {
    return;
  }

  function_2db01313d7510751();
  utility::registersharedfunc(#"hash_28a0b953fe991701", #"instant_drop", &function_b3b30171322a3417);
  utility::registersharedfunc(#"hash_270838ed4fd5716e", #"custom", &utility::empty_init_func);
  utility::registersharedfunc(#"hash_36a29236314b7c74", #"hash_8145eea3e9d095c", &function_82ceb3b2bf11c40f);
  utility::registersharedfunc(#"hash_36a29236314b7c74", #"hash_a00cf531d6165113", &function_98cf85f8daab9a40);
  thread function_17b24efed14edda5();

  thread debug_init();
}

#using_animtree("script_model");

function private function_2db01313d7510751() {
  if(!isDefined(level.scr_animtree["care_package_chute"])) {
    level.scr_animtree["care_package_chute"] = #animtree;
  }

  if(!isDefined(level.scr_anim["care_package_chute"]["brc130_drop_high"])) {
    level.scr_anim["care_package_chute"]["brc130_drop_high"] = % mp_carepackage_parachute_flyin_10500;
  }

  if(!isDefined(level.scr_anim["care_package_chute"]["brc130_drop_med"])) {
    level.scr_anim["care_package_chute"]["brc130_drop_med"] = % mp_carepackage_parachute_flyin_7500;
  }

  if(!isDefined(level.scr_anim["care_package_chute"]["brc130_drop_low"])) {
    level.scr_anim["care_package_chute"]["brc130_drop_low"] = % mp_carepackage_parachute_flyin_3000;
  }
}

function private function_17b24efed14edda5() {
  level waittill(#"prematch_started");

  if(!isDefined(level.mapcorners) || level.mapcorners.size < 2) {
    return;
  }

  minx = level.mapcorners[0].origin[0];
  maxx = level.mapcorners[1].origin[0];
  miny = level.mapcorners[1].origin[1];
  maxy = level.mapcorners[0].origin[1];
  sizex = maxx - minx;
  sizey = maxy - miny;
  var_7ea27201e2fd4447 = sizex > sizey ? sizey : sizex;
  level.package_airdrop.var_2c7c2f74aaff29ef = ((minx + maxx) * 0.5, (miny + maxy) * 0.5, 0);
  level.package_airdrop.var_fb7707969367ed13 = var_7ea27201e2fd4447 * 0.75;
}

function function_bf11b1a1459e1478() {
  level.package_airdrop = spawnStruct();
  level.package_airdrop.enabled = getdvarint(@ "hash_3f81fafbdd04d8c9", isbrgamemode());

  if(!level.package_airdrop.enabled) {
    return;
  }

  level.package_airdrop.var_2ec089361f7fc547 = [];
  level.package_airdrop.var_7ddb05aec45027d8 = [];
  level.package_airdrop.loadedeffects = [];
  level.package_airdrop.activeplanes = [];
  level.package_airdrop.var_a98dfcb2ca5e95bf = [];
  level.package_airdrop.var_4dfa54f2d1f0e195 = [];
  level.package_airdrop.var_c8ea1e210052cfc0 = [];
  level.package_airdrop.activevehicles = [];
  level.package_airdrop.var_af8a9d708d570e08 = trace::function_bbd81e56529ef225();
  level.package_airdrop.crates = [];
}

function function_d95b296cb7d6b294(var_80bfe8b1a7e67c58, var_ad54e5d7a97ecb0b, var_7a6e24e3a92eefed, var_ebddd7839f92bef6) {
  assert(!function_fa19528c206bd43(var_80bfe8b1a7e67c58), "<dev string:x24>" + var_80bfe8b1a7e67c58);

  if(!isDefined(level.package_airdrop)) {
    script::demoforcesre("Airdrop Scriptbundle: package_airdrop data needs to be initialized before registering airdrops.");
    return;
  }

  if(!level.package_airdrop.enabled) {
    return;
  }

  packagescriptbundle = getscriptbundle(isxhashasset(var_80bfe8b1a7e67c58) ? var_80bfe8b1a7e67c58 : hashcat(%"hash_6d8c41a1f85cf7b", var_80bfe8b1a7e67c58));

  if(!isDefined(packagescriptbundle)) {
    script::demoforcesre("Could not find scriptbundle package airdrop type " + var_80bfe8b1a7e67c58);
    return;
  }

  packagescriptbundle.var_80bfe8b1a7e67c58 = var_80bfe8b1a7e67c58;
  packagescriptbundle.var_4388c06e93713cee = [];
  level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58] = packagescriptbundle;
  function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_5a3b90f35a2d22c9", var_ad54e5d7a97ecb0b);
  function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_10aa0fcbbcad75fb", var_7a6e24e3a92eefed);
  function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, #"hash_9975d82eada04c6c", var_ebddd7839f92bef6);
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[packagescriptbundle.var_80bfe8b1a7e67c58].packages[0].variant_object;
  assert(utility::issharedfuncdefined(#"hash_270838ed4fd5716e", var_9515ae8f5098529b.type), "<dev string:x74>" + var_9515ae8f5098529b.type);
  utility::callsharedfunc(#"hash_270838ed4fd5716e", var_9515ae8f5098529b.type, packagescriptbundle);
  function_c2c7e96c761d2b60(packagescriptbundle);

  if(level.package_airdrop.var_12c690b2f8308332) {
    function_4f0936ba109e0241(var_80bfe8b1a7e67c58);
  }
}

function function_2ea9c926b7db765(var_80bfe8b1a7e67c58) {
  level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58] = undefined;

  function_a5edbf0cec93d025(var_80bfe8b1a7e67c58);
}

function function_eeb87fc1f31bec35(var_80bfe8b1a7e67c58, functype, func, var_efa12150bd254ea1 = 0) {
  if(!isDefined(level.package_airdrop.var_7ddb05aec45027d8)) {
    waitframe();
  }

  if(!isDefined(level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58])) {
    script::demoforcesre("setAirdropFunc() called with an invalid airdropIdentifier: " + var_80bfe8b1a7e67c58);
  }

  if(level.package_airdrop.enabled) {
    var_c9be7d02cdf136fb = level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58];
    assert(isDefined(var_c9be7d02cdf136fb), "<dev string:xc3>" + var_80bfe8b1a7e67c58);

    if(!var_efa12150bd254ea1) {
      assert(!isDefined(var_c9be7d02cdf136fb.var_4388c06e93713cee[functype]), "<dev string:xff>" + var_80bfe8b1a7e67c58 + "<dev string:x14e>" + functype);
    }

    var_c9be7d02cdf136fb.var_4388c06e93713cee[functype] = func;
  }
}

function function_e9dbf2aaef9f1c96(var_43afd42204b001ce, functype, ...) {
  var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58];

  if(var_9ae4b3950522d64e.var_4388c06e93713cee[functype]) {
    self[[var_9ae4b3950522d64e.var_4388c06e93713cee[functype]]](flat_args(vararg, varargcount));
  }
}

function function_fa19528c206bd43(var_80bfe8b1a7e67c58) {
  return level.package_airdrop.enabled && isDefined(level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58]);
}

function function_b4c731c3e4c3c17d(effectname) {
  if(effectname && !level.package_airdrop.loadedeffects[effectname]) {
    level.package_airdrop.loadedeffects[effectname] = loadfxasset(effectname);
  }
}

function function_2e675cc8eac7be39(effectname) {
  return level.package_airdrop.loadedeffects[effectname];
}

function function_aef9ca62004f1c71(var_cad8a2f2426b15a9) {
  surface = physics_getsurfacetypefromflags(var_cad8a2f2426b15a9);
  return getsubstr(surface["name"], 9);
}

function private function_86f0b6655e0b30b2(var_d6821a6a00d79949) {
  return getsubstr(var_d6821a6a00d79949["surfacetype"], 9);
}

function function_b5d766a4a8dbccd8(surfacetype) {
  return surfacetype == "water";
}

function function_cb34dc3c8597c121(surfacetype) {
  return surfacetype == "glass_pane";
}

function function_8372b749a15d1bab(surfacetype, origin, var_1e01ae26b771cc9) {
  if(!function_cb34dc3c8597c121(surfacetype)) {
    return false;
  }

  dir = vectorNormalize(var_1e01ae26b771cc9 - origin);
  traceend = var_1e01ae26b771cc9 + dir * 20;
  var_ed8983d03c0bc377 = trace::ray_trace(origin, traceend, undefined, trace::create_contents(0, 0, 1));
  return var_ed8983d03c0bc377["hittype"] != "hittype_none";
}

function private function_82ceb3b2bf11c40f(ent) {
  level.package_airdrop.var_2ec089361f7fc547[ent.script_label] = 1;
}

function private function_98cf85f8daab9a40(ent) {
  level.package_airdrop.var_2ec089361f7fc547[ent.script_label] = undefined;
}

function function_f6a906b34d79afe(ent) {
  return isDefined(level.package_airdrop.var_2ec089361f7fc547[ent.script_label]);
}

function private function_fd6dc4ae28817aaf(ent, surfacetype) {
  if(ent && ent.classname != "worldspawn" && !function_f6a906b34d79afe(ent)) {
    return true;
  }

  return !ent && !function_b5d766a4a8dbccd8(surfacetype) && gettime() < (self.var_f7f321cb87219557 ?? 0);
}

function function_f2c0966ac33e9339(ent, surfacetype, var_1e01ae26b771cc9) {
  if(function_8372b749a15d1bab(surfacetype, self.origin, var_1e01ae26b771cc9)) {
    return true;
  }

  if(function_fd6dc4ae28817aaf(ent, surfacetype)) {
    return true;
  }

  return false;
}

function private function_34666c4446aeae99(timeout = 0) {
  waitstarttime = gettime();

  while(true) {
    var_a2a8170e45c7811d = timeout;

    if(timeout > 0) {
      var_92731b310009f2df = (gettime() - waitstarttime) * 0.001;
      var_a2a8170e45c7811d = max(0, timeout - var_92731b310009f2df);

      if(var_a2a8170e45c7811d <= 0) {
        return {
          #timedout: 1
        };
      }
    }

    collisionresult = utility::function_61754ffd8e0a4959(var_a2a8170e45c7811d, "collision");

    if(collisionresult["message"] == "timeout") {
      return {
        #timedout: 1
      };
    }

    surfacetype = function_aef9ca62004f1c71(collisionresult[3]);

    if(function_f2c0966ac33e9339(collisionresult[7], surfacetype, collisionresult[4])) {
      continue;
    }

    return {
      #surfacetype: surfacetype, #ent: collisionresult[7], #impulse: collisionresult[6] ?? 0, #normal: collisionresult[5], #position: collisionresult[4], #flag1: collisionresult[3], #timedout: 0
    };
  }
}

function private function_f50bbabe80c24d44(var_99f32d5d0e855a53, var_e4feeb17534cd233) {
  var_b69228df2f64f6c = var_99f32d5d0e855a53 - var_e4feeb17534cd233 * 4;
  var_9b21a1701b018035 = var_b69228df2f64f6c - var_e4feeb17534cd233 * 512;
  groundtrace = trace::ray_trace(var_b69228df2f64f6c, var_9b21a1701b018035, self, trace::create_itemclip_contents(), 1);

  if(!groundtrace || groundtrace["hittype"] == "hittype_none") {
    return;
  }

  return {
    #var_46cfcd687c2f9dee: distance(var_99f32d5d0e855a53, groundtrace["position"]), #surfacetype: function_86f0b6655e0b30b2(groundtrace), #normal: groundtrace["normal"], #position: groundtrace["position"], #impulse: 0
  };
}

function private function_31b7e4dbbd93c51c(var_143f590ccf7463d1) {
  while(true) {
    var_70354184bd47cb90 = function_34666c4446aeae99(0.75);

    if(!var_70354184bd47cb90 || var_70354184bd47cb90.timedout) {
      return var_143f590ccf7463d1;
    }

    if(function_b5d766a4a8dbccd8(var_70354184bd47cb90.surfacetype)) {
      self.inwater = 1;

      if(distance(var_70354184bd47cb90.position, var_143f590ccf7463d1.position) > 16) {
        continue;
      }
    }

    return var_70354184bd47cb90;
  }
}

function private function_96d7d4722d9bfd7d(impactinfo) {
  return (impactinfo.impulse ?? 0) > 30;
}

function private function_c2c7e96c761d2b60(var_c9be7d02cdf136fb) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_c9be7d02cdf136fb.var_80bfe8b1a7e67c58].packages[0].variant_object;
  function_b4c731c3e4c3c17d(var_9515ae8f5098529b.var_8297d3fbba03df76);
  function_b4c731c3e4c3c17d(var_9515ae8f5098529b.var_7f32806057b0df72);
  function_b4c731c3e4c3c17d(var_9515ae8f5098529b.var_de54ed6d58e8fa50);
  function_b4c731c3e4c3c17d(var_9515ae8f5098529b.var_911a93319e7aa526);
  function_b4c731c3e4c3c17d(var_9515ae8f5098529b.var_64721697f1b91bc7);
}

function function_879c6e5ae52233df(var_80bfe8b1a7e67c58, player, team, var_ec8f5831d8e9e300) {
  level endon(#"game_ended");
  assert(isDefined(level.package_airdrop) && isDefined(level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58]), "<dev string:x15b>");
  var_43afd42204b001ce = function_14577895bfbbf49e(var_80bfe8b1a7e67c58, player, team, var_ec8f5831d8e9e300);
  var_43afd42204b001ce.var_838640e7c9cf34be = function_1ab0abf851fd2a02(var_43afd42204b001ce);

  level notify(#"hash_211dddd4f2bbd2b7");
  level thread function_7cd363b1454f7750(var_43afd42204b001ce.var_838640e7c9cf34be);

  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  assert(utility::issharedfuncdefined(#"hash_28a0b953fe991701", var_ef8325c1086c2688.type), "<dev string:x1ac>" + var_ef8325c1086c2688.type);
  return utility::callsharedfunc(#"hash_28a0b953fe991701", var_ef8325c1086c2688.type, var_43afd42204b001ce);
}

function function_c4567c2030476d19(var_80bfe8b1a7e67c58) {
  airdropbundle = level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58];
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[airdropbundle.var_80bfe8b1a7e67c58].packages[0].variant_object;
  assert(utility::issharedfuncdefined(#"hash_9977cea9e8e46540", var_9515ae8f5098529b.type), "<dev string:x204>" + var_9515ae8f5098529b.type);
  return utility::callsharedfunc(#"hash_9977cea9e8e46540", var_9515ae8f5098529b.type);
}

function function_b3b30171322a3417(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  dropheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_43afd42204b001ce.var_838640e7c9cf34be.origin[2] + var_ef8325c1086c2688.var_d91f041c912f23e7;
  dropangles = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropangles;
  return function_b206a99da8ce60c6(var_43afd42204b001ce, (var_43afd42204b001ce.var_838640e7c9cf34be.origin[0], var_43afd42204b001ce.var_838640e7c9cf34be.origin[1], dropheight), dropheight, dropangles);
}

function private function_14577895bfbbf49e(var_80bfe8b1a7e67c58, player, team, var_ec8f5831d8e9e300) {
  airdropbundle = level.package_airdrop.var_7ddb05aec45027d8[var_80bfe8b1a7e67c58];
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[airdropbundle.var_80bfe8b1a7e67c58].packages[0].variant_object;
  var_26b00cc61fbc49d6 = var_9515ae8f5098529b.var_abc6bc2495fb4956;
  ownerplayer = var_26b00cc61fbc49d6 == "player" ? player : undefined;

  if(!isDefined(team)) {
    team = player.team;
  }

  ownerteam = isDefined(ownerplayer) || var_26b00cc61fbc49d6 == "team" ? team : undefined;
  var_43afd42204b001ce = {
    #team: team, #player: player, #ownerteam: ownerteam, #ownerplayer: ownerplayer, #var_a4021a4bc7d38fea: var_ec8f5831d8e9e300.var_a4021a4bc7d38fea, #instance: var_ec8f5831d8e9e300.instance, #extradata: var_ec8f5831d8e9e300.extradata, #var_ec8f5831d8e9e300: var_ec8f5831d8e9e300, #var_d99cf9bde319cf6f: var_ec8f5831d8e9e300.dropradius, #var_c2fa1e6335a19103: var_ec8f5831d8e9e300.droporigin, #var_80bfe8b1a7e67c58: var_80bfe8b1a7e67c58
  };
  return var_43afd42204b001ce;
}

function function_b206a99da8ce60c6(var_43afd42204b001ce, origin, height, dropangles) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  var_e82dc31782cda4be = var_ef8325c1086c2688.var_bfe41a56ee5786f4;
  var_3b1160404edc6b89 = [];
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  for(i = 0; i < var_e82dc31782cda4be; i++) {
    if(i > 0) {
      waitframe();
    }

    radius = 200 * (var_e82dc31782cda4be - 1) / var_e82dc31782cda4be;
    angle = i * 360 / var_e82dc31782cda4be;
    offset = rotatepointaroundvector((0, 0, 1), (1, 0, 0), angle) * radius;
    dropdestination = origin + offset;

    if(dropangles && var_9515ae8f5098529b.useparachute) {
      dropdestination += anglesToForward(dropangles) * (var_43afd42204b001ce.var_ec8f5831d8e9e300.var_aa2bfcf28487c0ca ?? 500);
    }

    dropdestination = function_70d144f4414e2e81(var_43afd42204b001ce, dropdestination, var_9515ae8f5098529b);

    if(!isDefined(dropdestination)) {
      continue;
    }

    dropposition = (dropdestination[0], dropdestination[1], height);
    package = function_2c2cd0fc4ff63793(var_43afd42204b001ce, dropposition, dropdestination, dropangles);

    if(package) {
      var_3b1160404edc6b89[var_3b1160404edc6b89.size] = package;
    }
  }

  return var_3b1160404edc6b89;
}

function function_2c2cd0fc4ff63793(var_43afd42204b001ce, dropposition, dropdestination, dropangles, initialvelocity = undefined) {
  var_80bfe8b1a7e67c58 = var_43afd42204b001ce.var_80bfe8b1a7e67c58;

  if(!function_c4567c2030476d19(var_80bfe8b1a7e67c58)) {
    script::demoforcesre("Attempted to start an airdrop that cannot be started due to current limits. AirdropIdentifier: " + var_80bfe8b1a7e67c58);
    return;
  }

  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;
  assert(utility::issharedfuncdefined(#"hash_c0543f4480543c68", var_9515ae8f5098529b.type), "<dev string:x25c>" + var_9515ae8f5098529b.type);
  return utility::callsharedfunc(#"hash_c0543f4480543c68", var_9515ae8f5098529b.type, var_43afd42204b001ce, dropposition, dropdestination, dropangles, initialvelocity);
}

function function_db12c5dff94a61c5(var_43afd42204b001ce) {
  return isDefined(var_43afd42204b001ce.var_c2fa1e6335a19103) && (var_43afd42204b001ce.var_d99cf9bde319cf6f ?? 1) <= 1;
}

function function_15ad4ce1fcf6748f(starttrace, var_d5341ff3f19f6b50, avoidwater = 0) {
  droplocation = undefined;
  endtrace = (starttrace[0], starttrace[1], -20000);
  ignorelist = arraycombine(level.package_airdrop.activeplanes, level.package_airdrop.var_a98dfcb2ca5e95bf);
  contents = trace::create_contents(0, 1, 1, 1, 0, 0, 1, 1, 1);

  if(avoidwater && !trace::ray_trace_passed(starttrace, endtrace, undefined, level.package_airdrop.var_af8a9d708d570e08)) {
    return;
  }

  trace = trace::ray_trace(starttrace, endtrace, ignorelist, contents);

  if(isDefined(trace) && trace["hittype"] != "hittype_none") {
    surfacetype = function_86f0b6655e0b30b2(trace);

    if(!avoidwater || !function_b5d766a4a8dbccd8(surfacetype)) {
      droplocation = trace["position"];
    }
  }

  if(isDefined(droplocation) && !var_d5341ff3f19f6b50) {
    validpoint = br_c130::ispointinbounds(droplocation);

    if(!validpoint) {
      droplocation = undefined;
    }
  }

  return droplocation;
}

function function_c471cdc4edef5b4(var_838640e7c9cf34be, avoidwater = 0, var_d5341ff3f19f6b50 = 0) {
  randompoint = br_circle::getrandompointincircle(var_838640e7c9cf34be.origin, var_838640e7c9cf34be.radius);
  starttrace = randompoint + (0, 0, 10000);
  return function_15ad4ce1fcf6748f(starttrace, var_d5341ff3f19f6b50, avoidwater);
}

function function_47a1cf76c5dcb2d3(var_838640e7c9cf34be, point) {
  return distance2dsquared(var_838640e7c9cf34be.origin, point) <= var_838640e7c9cf34be.radius * var_838640e7c9cf34be.radius;
}

function function_9bb59dc8e54b24b6(var_838640e7c9cf34be) {
  for(i = 0; i < 32; i++) {
    dropdestination = function_c471cdc4edef5b4(var_838640e7c9cf34be, 1);

    if(isDefined(dropdestination)) {
      return dropdestination;
    }
  }

  var_5df1809ee8bcd894 = var_838640e7c9cf34be.origin + (0, 0, 10000);
  dropdestination = function_15ad4ce1fcf6748f(var_5df1809ee8bcd894, undefined, 1);

  if(isDefined(dropdestination) && function_47a1cf76c5dcb2d3(var_838640e7c9cf34be, dropdestination)) {
    return dropdestination;
  }

  if(isnavmeshloaded()) {
    navmeshpoint = getclosestpointonnavmesh(var_838640e7c9cf34be.origin);

    if(isDefined(navmeshpoint) && function_47a1cf76c5dcb2d3(var_838640e7c9cf34be, navmeshpoint)) {
      var_b08ef05e266d5b81 = navmeshpoint + (0, 0, 10000);
      dropdestination = function_15ad4ce1fcf6748f(var_b08ef05e266d5b81, undefined, 1);

      if(isDefined(dropdestination) && function_47a1cf76c5dcb2d3(var_838640e7c9cf34be, dropdestination)) {
        return dropdestination;
      }
    }
  }
}

function private function_70d144f4414e2e81(var_43afd42204b001ce, var_eedf11a69d35a3b, var_9515ae8f5098529b) {
  avoidwater = !function_db12c5dff94a61c5(var_43afd42204b001ce);
  dropdestination = undefined;

  if(!avoidwater || function_47a1cf76c5dcb2d3(var_43afd42204b001ce.var_838640e7c9cf34be, var_eedf11a69d35a3b)) {
    dropdestination = function_15ad4ce1fcf6748f(var_eedf11a69d35a3b, undefined, avoidwater);
  }

  if(isDefined(dropdestination) || !avoidwater) {
    return dropdestination;
  }

  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_ef8325c1086c2688.type == #"plane") {
    return function_15ad4ce1fcf6748f(var_eedf11a69d35a3b, undefined, 0);
  }

  return function_9bb59dc8e54b24b6(var_43afd42204b001ce.var_838640e7c9cf34be);
}

function private function_518bcd47d453a16f(var_43afd42204b001ce, origin, var_8d6f733d74c50670, var_a59391bbcc198054) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(var_a59391bbcc198054 == "shallow") {
    soundalias = var_9515ae8f5098529b.var_90a744fd35a2991a ?? var_9515ae8f5098529b.var_c7f0ae33c8add17e;
    effect = var_9515ae8f5098529b.var_7f32806057b0df72 ?? var_9515ae8f5098529b.var_8297d3fbba03df76;
  } else if(var_a59391bbcc198054 == "deep") {
    soundalias = var_9515ae8f5098529b.var_73e5b6ef8af138cc;
    effect = var_9515ae8f5098529b.var_de54ed6d58e8fa50;
  } else {
    var_22f57ee0bfef4c2f = var_9515ae8f5098529b.var_d0bb3dd7b58d957f > 0 && var_8d6f733d74c50670 >= var_9515ae8f5098529b.var_d0bb3dd7b58d957f;

    if(var_22f57ee0bfef4c2f) {
      soundalias = var_9515ae8f5098529b.var_ccbb8f7640a192be ?? var_9515ae8f5098529b.var_c7f0ae33c8add17e;
      effect = var_9515ae8f5098529b.var_911a93319e7aa526 ?? var_9515ae8f5098529b.var_8297d3fbba03df76;
    } else {
      soundalias = var_9515ae8f5098529b.var_c7f0ae33c8add17e;
      effect = var_9515ae8f5098529b.var_8297d3fbba03df76;
    }
  }

  if(soundalias) {
    playsoundatpos(origin, soundalias);
  }

  if(!isDefined(effect)) {
    return;
  }

  playFX(function_2e675cc8eac7be39(effect), origin);
}

function private function_6117623c4e3a8840(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(!isDefined(var_9515ae8f5098529b.var_64721697f1b91bc7)) {
    return;
  }

  waitframe();
  playFXOnTag(function_2e675cc8eac7be39(var_9515ae8f5098529b.var_64721697f1b91bc7), self, "tag_origin");
}

function private function_fc5847ceea8be2ef(var_43afd42204b001ce) {
  var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].packages[0].variant_object;

  if(!isDefined(var_9515ae8f5098529b.var_64721697f1b91bc7)) {
    return;
  }

  stopFXOnTag(function_2e675cc8eac7be39(var_9515ae8f5098529b.var_64721697f1b91bc7), self, "tag_origin");
}

function function_4c121ea2c29854e8(var_43afd42204b001ce) {
  level endon(#"game_ended");
  self endon(#"death");
  childthread function_6117623c4e3a8840(var_43afd42204b001ce);
  spawnheight = self.var_83f994db6ffbd58d ?? self.origin[2];
  impactinfo = function_34666c4446aeae99();

  if(!impactinfo || impactinfo.timedout) {
    function_fc5847ceea8be2ef(var_43afd42204b001ce);
    return;
  }

  if(function_b5d766a4a8dbccd8(impactinfo.surfacetype)) {
    self.inwater = 1;
    var_4c1b3d72afdc2b50 = function_f50bbabe80c24d44(impactinfo.position, impactinfo.normal);

    if(isDefined(var_4c1b3d72afdc2b50) && var_4c1b3d72afdc2b50.var_46cfcd687c2f9dee < 50) {
      var_8d6f733d74c50670 = spawnheight - var_4c1b3d72afdc2b50.position[2];
      function_518bcd47d453a16f(var_43afd42204b001ce, var_4c1b3d72afdc2b50.position, var_8d6f733d74c50670, "shallow");
      function_fc5847ceea8be2ef(var_43afd42204b001ce);
      return;
    } else {
      var_8d6f733d74c50670 = spawnheight - impactinfo.position[2];
      function_518bcd47d453a16f(var_43afd42204b001ce, impactinfo.position, var_8d6f733d74c50670, "deep");
      function_fc5847ceea8be2ef(var_43afd42204b001ce);

      if(isDefined(var_4c1b3d72afdc2b50)) {
        var_f2323ba7cf2a4873 = function_31b7e4dbbd93c51c(var_4c1b3d72afdc2b50);

        if(isDefined(var_f2323ba7cf2a4873) && function_96d7d4722d9bfd7d(var_f2323ba7cf2a4873)) {
          var_8d6f733d74c50670 = spawnheight - var_f2323ba7cf2a4873.position[2];
          function_518bcd47d453a16f(var_43afd42204b001ce, var_f2323ba7cf2a4873.position, var_8d6f733d74c50670);
        }
      }

      return;
    }
  }

  var_8d6f733d74c50670 = spawnheight - impactinfo.position[2];
  function_518bcd47d453a16f(var_43afd42204b001ce, impactinfo.position, var_8d6f733d74c50670);
  function_fc5847ceea8be2ef(var_43afd42204b001ce);
}

function function_4c196eb0fa6f3ddb(var_43afd42204b001ce) {
  return function_1ab0abf851fd2a02(var_43afd42204b001ce);
}

function private function_1ab0abf851fd2a02(var_43afd42204b001ce) {
  var_9ae4b3950522d64e = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58];
  droplocationtype = var_43afd42204b001ce.var_ec8f5831d8e9e300.droplocationtype ?? var_9ae4b3950522d64e.droplocationtype;
  var_8e83b15472993439 = var_43afd42204b001ce.var_ec8f5831d8e9e300.var_8e83b15472993439 ?? var_9ae4b3950522d64e.var_8e83b15472993439;

  if(var_43afd42204b001ce.var_c2fa1e6335a19103) {
    var_30b7e315315f84cf = {
      #radius: var_43afd42204b001ce.var_d99cf9bde319cf6f ?? 1, #origin: var_43afd42204b001ce.var_c2fa1e6335a19103
    };
    assert(droplocationtype == "<dev string:x2a9>" || droplocationtype == "<dev string:x2b0>", "<dev string:x2bb>");
  } else {
    var_30b7e315315f84cf = function_c430849f1444afce();
  }

  switch (droplocationtype) {
    case #"hash_87d1443ef2805760":
      assert(isDefined(var_43afd42204b001ce.player), "<dev string:x32b>");

      if(isDefined(var_43afd42204b001ce.player)) {
        var_838640e7c9cf34be = var_43afd42204b001ce.player function_a1c7fb7a6789175f();
        break;
      }
    case #"hash_33857c6e26098e6c":
      assert(isDefined(var_43afd42204b001ce.team), "<dev string:x377>");

      if(isDefined(var_43afd42204b001ce.team)) {
        playerfound = undefined;
        teamplayers = arrayrandomize(teams::getteamdata(var_43afd42204b001ce.team, "players"));

        foreach(player in teamplayers) {
          if(player::isreallyalive(player) && !player br_public::isplayeringulag()) {
            var_838640e7c9cf34be = player function_a1c7fb7a6789175f();
            playerfound = 1;
            break;
          }
        }

        if(playerfound) {
          break;
        }
      }
    case #"hash_82dd7c3e206217c2":
      if(var_8e83b15472993439) {
        var_838640e7c9cf34be = function_3ce287de9991afb3(var_43afd42204b001ce, var_30b7e315315f84cf);
      } else {
        var_838640e7c9cf34be = var_30b7e315315f84cf;
      }

      var_c97dc7f4bc2dc257 = var_838640e7c9cf34be.origin;
      var_a4ced1b9822867eb = var_838640e7c9cf34be.radius;
      var_838640e7c9cf34be.origin = br_circle::getrandompointincircle(var_c97dc7f4bc2dc257, var_a4ced1b9822867eb);
      var_838640e7c9cf34be.radius = var_a4ced1b9822867eb - distance2d(var_838640e7c9cf34be.origin, var_c97dc7f4bc2dc257);
      break;
    case #"hash_9bd11cf37195abdf":
      if(var_8e83b15472993439) {
        var_838640e7c9cf34be = function_3ce287de9991afb3(var_43afd42204b001ce, var_30b7e315315f84cf);
      } else {
        var_838640e7c9cf34be = var_30b7e315315f84cf;
      }

      break;
    default:
      script::demoforcesre("Scriptbunle Package Airdrop: Drop location type not supported " + droplocationtype);
      var_838640e7c9cf34be = function_3ce287de9991afb3(var_43afd42204b001ce, var_30b7e315315f84cf);
      break;
  }

  return var_838640e7c9cf34be;
}

function private function_a1c7fb7a6789175f() {
  player = self;
  forward = anglesToForward(player.angles);
  rotationangle = randomfloatrange(0, 360);
  offset = rotatepointaroundvector((0, 0, 1), forward, rotationangle) + (0, 200, 0);

  if(isnavmeshloaded()) {
    safeorigin = getclosestpointonnavmesh(player.origin + offset);

    if(distance2dsquared(player.origin, safeorigin) > 500000 && !outofbounds::isoob(player)) {
      safeorigin = player.origin;
    }
  } else {
    safeorigin = player.origin;
  }

  var_838640e7c9cf34be = {
    #radius: 50, #origin: safeorigin
  };
  return var_838640e7c9cf34be;
}

function private function_c430849f1444afce() {
  circle = {};

  if(!level.br_circle_disabled && br_circle::islastcircle()) {
    circle.origin = (level.br_circle.dangercircleent.origin[0], level.br_circle.dangercircleent.origin[1], 0);
    circle.radius = level.br_circle.dangercircleent.origin[2];
  } else if(level.br_multi_circle_enabled) {
    circle.origin = level.br_level.br_circlecenters[level.br_circle.circleindex + 1];
    circle.radius = level.br_level.br_circleradii[level.br_circle.circleindex + 1];
  } else if(isDefined(level.br_circle.safecircleent)) {
    circle.origin = (level.br_circle.safecircleent.origin[0], level.br_circle.safecircleent.origin[1], 0);
    circle.radius = level.br_circle.safecircleent.origin[2];
  } else if(isDefined(level.br_level.br_mapcenter)) {
    circle.origin = level.br_level.br_mapcenter + br_c130::function_40c70dc273b74619();
    circle.radius = br_c130::getplanepathsaferadiusfromcenter();
  } else if(isDefined(level.package_airdrop.var_2c7c2f74aaff29ef)) {
    circle.origin = level.package_airdrop.var_2c7c2f74aaff29ef;
    circle.radius = level.package_airdrop.var_fb7707969367ed13;
  } else {
    script::demoforcesre("Scriptbunle Package Airdrop: Could not find any valid map center");
  }

  return circle;
}

function function_7d52124313f56a(var_838640e7c9cf34be, var_9501319a9b5395cf, var_5f9609bc7ee62ff3, var_ac66f9920fd56b55 = 0, var_4e495e1384ee5a32, var_83daa9f5e7d5124c = undefined) {
  intersection = math::function_58dd1731345885d3(var_9501319a9b5395cf, var_5f9609bc7ee62ff3, var_838640e7c9cf34be.origin, var_838640e7c9cf34be.radius);

  if(!isDefined(intersection)) {
    return (var_83daa9f5e7d5124c ?? var_838640e7c9cf34be);
  }

  if(intersection.radius < var_ac66f9920fd56b55) {
    if(isDefined(var_4e495e1384ee5a32)) {
      logstring(var_4e495e1384ee5a32);
    }
  }

  var_5ab183ae8cfd86f3 = {
    #radius: int(max(1, intersection.radius)), #origin: intersection.center
  };
  return var_5ab183ae8cfd86f3;
}

function private function_3ce287de9991afb3(var_43afd42204b001ce, var_838640e7c9cf34be) {
  if(!isbrgamemode()) {
    return var_838640e7c9cf34be;
  }

  var_7fb8be2132b766f3 = level.br_level.br_mapcenter + br_c130::function_40c70dc273b74619();
  var_775868ffd27f178c = br_c130::getplanepathsaferadiusfromcenter();
  return function_7d52124313f56a(var_838640e7c9cf34be, var_7fb8be2132b766f3, var_775868ffd27f178c, 2000, "Scriptbundle Package Airdrop: Intersection is too small, using snapped drop area for " + var_43afd42204b001ce.var_80bfe8b1a7e67c58);
}

function private debug_init() {
  level endon(#"game_ended");
  wait 1;

  if(!isDefined(level.package_airdrop.var_7ddb05aec45027d8) || level.package_airdrop.var_7ddb05aec45027d8.size <= 0) {
    return;
  }

  foreach(var_80bfe8b1a7e67c58, _ in level.package_airdrop.var_7ddb05aec45027d8) {
    function_4f0936ba109e0241(var_80bfe8b1a7e67c58);
  }

  devgui::function_9082edeb5db93280("<dev string:x3bf>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x3d8>", "<dev string:x3f3>", &function_7e78ffaf476da2c3);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x40e>", "<dev string:x428>", &function_45cc7ea2623bc1);
  devgui::function_77df7fe7dd273e10();
  level.package_airdrop.var_12c690b2f8308332 = 1;
}

function private function_4f0936ba109e0241(var_80bfe8b1a7e67c58) {
  devgui::function_9082edeb5db93280("<dev string:x3bf>" + var_80bfe8b1a7e67c58 + "<dev string:x43b>");
  devgui::function_cd4e263c1f3018ae("<dev string:x43d>", "<dev string:x443>" + var_80bfe8b1a7e67c58, &function_69219920dba57fcd);
  devgui::function_77df7fe7dd273e10();
}

function private function_a5edbf0cec93d025(var_80bfe8b1a7e67c58) {
  devgui::function_d8125b61a464a741("<dev string:x3bf>" + var_80bfe8b1a7e67c58);
}

function private function_c69a02c2d292c86d() {
  packagetypes = [];

  foreach(packagestruct in level.package_airdrop.var_7ddb05aec45027d8) {
    var_9515ae8f5098529b = level.package_airdrop.var_7ddb05aec45027d8[packagestruct.var_80bfe8b1a7e67c58].packages[0].variant_object;
    packagetypes = arraycombineunique(packagetypes, [var_9515ae8f5098529b.type]);
  }

  return packagetypes;
}

function private function_7e78ffaf476da2c3() {
  packagetypes = function_c69a02c2d292c86d();

  foreach(packagetype in packagetypes) {
    assert(utility::issharedfuncdefined(#"hash_957e5882bc1fa7c5", packagetype), "<dev string:x451>" + packagetype);
    utility::callsharedfunc(#"hash_957e5882bc1fa7c5", packagetype);
  }

  level.package_airdrop.var_a345529f4315b20 = undefined;
  level notify(#"hash_bee8fbe5e51d87e5");
}

function function_cbfae468752db826(origin, var_80bfe8b1a7e67c58, color) {
  line(origin, origin + (0, 0, 2000), color);
  print3d(origin + (0, 0, 15), "<dev string:x4be>" + var_80bfe8b1a7e67c58, color, 1, 0.4);
}

function function_45cc7ea2623bc1() {
  self notify(#"hash_9dc3f9023da9ec77");
  self endon(#"hash_9dc3f9023da9ec77");
  level endon(#"game_ended");

  if(level.package_airdrop.var_a345529f4315b20) {
    level.package_airdrop.var_a345529f4315b20 = undefined;
    return;
  }

  level.package_airdrop.var_a345529f4315b20 = 1;
  function_337c85ff68d4b0d7();
}

function private function_a25b32e923ba45b7() {
  packagetypes = function_c69a02c2d292c86d();

  foreach(packagetype in packagetypes) {
    if(utility::issharedfuncdefined(#"hash_da0b3038771ec485", packagetype)) {
      utility::callsharedfunc(#"hash_da0b3038771ec485", packagetype);
    }
  }
}

function function_337c85ff68d4b0d7() {
  self notify(#"hash_f915d0f0fcc693c0");
  self endon(#"hash_f915d0f0fcc693c0");
  level endon(#"game_ended");
  level endon(#"hash_bee8fbe5e51d87e5");

  while(level.package_airdrop.var_a345529f4315b20) {
    function_a25b32e923ba45b7();
    waitframe();
  }
}

function private function_69219920dba57fcd(params) {
  var_80bfe8b1a7e67c58 = params[0];
  thread function_879c6e5ae52233df(var_80bfe8b1a7e67c58, level.players[0], level.players[0].team);
}

function function_7cd363b1454f7750(var_838640e7c9cf34be) {
  self notify(#"hash_b2d5f612bbe54194");
  self endon(#"hash_b2d5f612bbe54194");

  if(!getdvarint(@ "hash_6760942c9936694d", 0)) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_bee8fbe5e51d87e5");

  if(isDefined(level.var_32caaae7c3aaba66)) {
    level.var_32caaae7c3aaba66 delete();
  }

  level.var_32caaae7c3aaba66 = spawnquestcircle("<dev string:x4c8>", var_838640e7c9cf34be.origin[0], var_838640e7c9cf34be.origin[1], var_838640e7c9cf34be.radius, level.players[0]);

  while(getdvarint(@ "hash_6760942c9936694d", 0)) {
    utility::draw_circle(var_838640e7c9cf34be.origin, var_838640e7c9cf34be.radius, (0, 1, 0), 1, 0, 1);
    waitframe();
  }

  if(isDefined(level.var_32caaae7c3aaba66)) {
    level.var_32caaae7c3aaba66 delete();
  }
}

# /