/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2202b0478c57bf0d.gsc
**********************************************/

#using script_26633cc19c31f1db;
#using script_3c8ea7f78632414c;
#using script_3f883e880904e5df;
#using script_400030cfadc03f31;
#using scripts\mp\br\gametypes\br_redeploy_drone.gsc;
#using scripts\common\script;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\damagefeedback;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;
#using scripts\mp\weapons;

#namespace namespace_df4ff65d6946b16b;

function private autoexec __init__system__() {
  system::register(#"hash_e530a7c8440f2456", #"hash_36a29236314b7c74", &pre_main, undefined);
}

function private pre_main() {
  if(!level.package_airdrop.enabled) {
    return;
  }

  utility::registersharedfunc(#"hash_28a0b953fe991701", #"drone", &function_a6b97d86b3d5be99);
}

function private function_a6b97d86b3d5be99(var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  groundlocation = namespace_9f3964457e09acb7::function_15ad4ce1fcf6748f(var_43afd42204b001ce.var_838640e7c9cf34be.origin) ?? var_43afd42204b001ce.var_838640e7c9cf34be.origin;
  dropheight = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_ef8325c1086c2688.dropheight;
  droplocation = (groundlocation[0], groundlocation[1], groundlocation[2] + dropheight);
  direction = function_df1dbe06b913fcaa(var_43afd42204b001ce, droplocation);

  if(!isDefined(direction)) {
    direction = vectornormalize2(getclosestpointonnavmesh(groundlocation) - droplocation);
  }

  angles = generateaxisanglesfromforwardvector(direction, (0, 0, 1));
  var_fbd0503fa8434271 = direction * -1 * var_ef8325c1086c2688.var_c19302c2e279c016 + (0, 0, var_ef8325c1086c2688.var_bde4c92c3498277a);
  goto = {
    #angles: angles, #exit: (var_fbd0503fa8434271[0] + droplocation[0], var_fbd0503fa8434271[1] + droplocation[1], var_fbd0503fa8434271[2]), #groundorigin: groundlocation, #origin: droplocation
  };
  drone = spawndrone(goto, var_43afd42204b001ce);
  drone function_189d2f8a4ccd9ccf();
  return [drone.package];
}

function spawndrone(goto, var_43afd42204b001ce) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  drone = spawn("script_model", goto.exit);
  drone.type = "portable_buy_drone";
  drone setModel(var_ef8325c1086c2688.dronemodel);
  drone forcenetfieldhighlod(1);
  level.package_airdrop.var_a98dfcb2ca5e95bf[level.package_airdrop.var_a98dfcb2ca5e95bf.size] = drone;
  drone.goto = goto;
  drone.angles = (0, randomint(360), 0);
  drone.speed = 0;
  drone.health = var_ef8325c1086c2688.dronehealth;
  drone.maxhealth = drone.health;
  drone.owner = var_43afd42204b001ce.player;
  drone.team = var_43afd42204b001ce.team;
  drone.var_43afd42204b001ce = var_43afd42204b001ce;
  drone.spawnlocation = goto.exit;
  drone.var_fe3437bbc52ad866 = var_ef8325c1086c2688.var_fe3437bbc52ad866;
  drone namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(var_43afd42204b001ce, #"hash_cb68d69fe85eb56f", drone);
  drone function_8eeb9413290d228a();
  drone function_10e8d6741e0d6693();
  calloutmarkerping::function_6052d1ed5729bcfc(drone);

  if(drone.var_fe3437bbc52ad866) {
    utility::callsharedfunc(#"emp", #"hash_71bd51894f6f9085", drone, &function_977dafe3d7f3dc2a);

    if(level.var_36218e71baa7e689) {
      drone.var_c5ccf9dff3b5e393 = &function_9df8d8c8ffb546dd;
    }

    if(level.var_36218e71baa7e689) {
      level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = drone;
    }
  }

  if(var_ef8325c1086c2688.var_c11f182c49a6ea82) {
    drone setCanDamage(1);
    drone.package.maxhealth = 999999999;
    drone.package.health = 999999999;
    weapons::function_ef0cb557b1a93af9(drone);
    drone thread function_3478c089f2f490c3();
  } else {
    drone setCanDamage(0);
  }

  return drone;
}

function private function_df1dbe06b913fcaa(var_43afd42204b001ce, location) {
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  spawnangles = (0, 0, 0);

  if(!isDefined(var_43afd42204b001ce.player)) {
    spawnangles = (0, randomfloatrange(0, 360), 0);
  } else {
    spawnangles = var_43afd42204b001ce.player.angles;
  }

  contents = trace::create_default_contents(1);
  targetpos = location;
  targetheightoffset = var_43afd42204b001ce.var_ec8f5831d8e9e300.dropheight ?? var_ef8325c1086c2688.dropheight;
  ownerforward = anglesToForward(spawnangles);
  ownerright = anglestoright(spawnangles);
  var_4159891f0b5bc03 = [targetpos + (-1 * ownerforward - ownerright) * 100, targetpos + (ownerright - ownerforward) * 100, targetpos - ownerforward * 100, targetpos + ownerforward * 100, targetpos + ownerright * 100, targetpos - ownerright * 100, targetpos + (ownerforward + ownerright) * 100, targetpos + (ownerforward - ownerright) * 100];
  bestdirection = vectorNormalize(var_4159891f0b5bc03[2] - targetpos);
  var_102bbb6895ac37ca = 0;

  foreach(dirpos in var_4159891f0b5bc03) {
    var_8ba4b8834e7ce583 = vectorNormalize(dirpos - targetpos);
    var_95a138eeb696530a = targetpos * (1, 1, 0) + (0, 0, targetheightoffset);
    var_abf75242f26b5e61 = var_95a138eeb696530a - var_8ba4b8834e7ce583 * 24000;
    var_fe99d25d98da8c34 = var_95a138eeb696530a + var_8ba4b8834e7ce583 * 24000;
    traceresult = trace::ray_trace_passed(var_abf75242f26b5e61, var_fe99d25d98da8c34, undefined, contents);

    if(!traceresult) {
      continue;
    }

    var_74b5881494d6d647 = var_95a138eeb696530a - var_8ba4b8834e7ce583 * int(8000);
    var_34a14ec7788b1717 = [targetpos, targetpos - var_8ba4b8834e7ce583 * 512, targetpos - var_8ba4b8834e7ce583 * 256, targetpos + var_8ba4b8834e7ce583 * 256, targetpos + var_8ba4b8834e7ce583 * 512];
    successfulhits = 0;

    foreach(endtracepos in var_34a14ec7788b1717) {
      results = trace::ray_trace(var_74b5881494d6d647, endtracepos, undefined, contents);
      traceresult = results["fraction"] == 1;

      if(!traceresult) {
        continue;
      }

      successfulhits++;
    }

    if(successfulhits > var_102bbb6895ac37ca) {
      bestdirection = var_8ba4b8834e7ce583;
      var_102bbb6895ac37ca = successfulhits;

      if(successfulhits >= 3) {
        break;
      }
    }
  }

  return bestdirection;
}

function private function_10e8d6741e0d6693() {
  drone = self;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  package = namespace_f00cbee467b4e1f3::createcrate(drone.var_43afd42204b001ce, drone.origin, drone.goto.groundorigin, (0, 0, 0), undefined, 0);
  package.drone = drone;
  package.var_57eb671c310bb38e = drone function_c48a408d8c7eb9be();
  drone.skipminimapicon = 1;
  package linkTo(drone, "tag_origin", (0, 0, -100), (0, 0, 0));

  if(var_ef8325c1086c2688.var_c11f182c49a6ea82) {
    package setCanDamage(1);
    package thread function_49207a4eaf4d0353();
  } else {
    package setCanDamage(0);
  }

  drone function_9e7626e811447e42();

  if(!var_ef8325c1086c2688.var_df84b7e421e56c71) {
    package setscriptablepartstate(#"objective", #"inactive", 0);
  }

  drone.package = package;
}

function function_273cf4bf486db488(var_ef8325c1086c2688) {
  drone = self;

  if(!var_ef8325c1086c2688.var_8d7e5a7b809e8661 && !drone.var_43afd42204b001ce.extradata.skipdrop && !drone.var_a1e594c2cae42e0b) {
    drone function_e3d98a41bdf8695();
  }
}

function private function_e3d98a41bdf8695(eattacker, var_ef6ca27a752e4a4e = undefined) {
  drone = self;

  if(!isDefined(drone.package)) {
    return;
  }

  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  drone.package airdrop::cratephysicson(undefined, var_ef6ca27a752e4a4e);
  drone.package setCanDamage(0);
  drone.package.eattacker = eattacker;
  drone.package.var_57eb671c310bb38e = drone function_c48a408d8c7eb9be();
  drone function_3168a034ee7decb5();

  if(utility::issharedfuncdefined(#"redeploy_drone", #"hash_d49bf9dc6525ee12")) {
    drone.package thread[[utility::getsharedfunc(#"redeploy_drone", #"hash_d49bf9dc6525ee12")]]();
  }

  drone playSound("br_deployable_kiosk_detach");

  if(!var_ef8325c1086c2688.var_df84b7e421e56c71) {
    drone.package setscriptablepartstate(#"objective", #"active", 0);
  }

  drone.var_a1e594c2cae42e0b = 1;
  drone function_ac21134d994378d4();
  calloutmarkerping::function_9bd4bf4f8fe74b16(drone, drone.package, 9);
  calloutmarkerping::function_ab4e5514677fba94(drone);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_e9a6accd033eb4b9", drone, eattacker);
}

function function_189d2f8a4ccd9ccf() {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"hash_23d2726520ea7988");
  drone.var_a1e594c2cae42e0b = 0;
  goto = {
    #angles: drone.goto.angles, #origin: drone.goto.origin
  };
  function_59d9be5ab3c97a45(goto, 0);
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_ef8325c1086c2688.var_c0fb7c4e7d7e5925 > 0) {
    goto.origin = (drone.goto.origin[0], drone.goto.origin[1], drone.goto.origin[2] - var_ef8325c1086c2688.var_c0fb7c4e7d7e5925);
    drone function_59d9be5ab3c97a45(goto, 0, var_ef8325c1086c2688.var_45aa07a9a3fad2e1, 1);
  }

  function_273cf4bf486db488(var_ef8325c1086c2688);
  drone thread function_7a48b23074c12bce();
}

function function_59d9be5ab3c97a45(goto, var_b8fbf20fc35e0017, speed, var_b8c731fc87f6c67f) {
  drone = self;
  drone thread function_81c71353bbf9044e();
  drone.var_7b8be66435327a52 = undefined;
  drone.var_fe7274eb7e5153e7 = undefined;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(!var_b8fbf20fc35e0017 && !isDefined(speed)) {
    drone.speed = var_ef8325c1086c2688.var_975fca1eaa4989af;
  }

  var_c9ba3343f54f1e08 = namespace_ca685a693c94e0ac::function_4932b017680a36b1();
  var_c9ba3343f54f1e08.var_5276c775964358a6 = 2;
  var_c9ba3343f54f1e08.var_2aa2badb3451a78c = speed ?? var_ef8325c1086c2688.var_b23dd50afb4efe09;
  drone thread namespace_ca685a693c94e0ac::function_f8019c12697fcf50(goto, var_c9ba3343f54f1e08);

  if(!var_b8c731fc87f6c67f) {
    drone thread namespace_ca685a693c94e0ac::function_76cb6eb6a9700637(goto, var_c9ba3343f54f1e08);
  }

  drone waittill(#"hash_c7ed5fd77ecd0018");

  while(!var_b8fbf20fc35e0017 && (!isDefined(drone.var_7b8be66435327a52) || !isDefined(drone.var_fe7274eb7e5153e7) && !var_b8c731fc87f6c67f)) {
    wait 1;
  }

  drone.var_7b8be66435327a52 = undefined;
  drone.var_fe7274eb7e5153e7 = undefined;
}

function private function_7a48b23074c12bce(var_51c40de57d9f0f54 = 3) {
  drone = self;

  if(drone.var_44f52ace6119ee1d) {
    return;
  }

  drone.var_44f52ace6119ee1d = 1;
  wait var_51c40de57d9f0f54;
  goto = drone.goto;
  goto.origin = drone.goto.exit;
  function_59d9be5ab3c97a45(goto, 1);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_82fb75eefaf0a89a", drone);
  drone function_526012cdc7caf315();
  function_9d0a73236dc5f3dd(drone);
}

function private function_977dafe3d7f3dc2a(data) {
  drone = self;

  if(drone.var_dcf7b7678590b6c5) {
    return;
  }

  drone.var_dcf7b7678590b6c5 = 1;
  drone setCanDamage(0);
  drone notify(#"stop_moving");
  drone notify(#"hash_23d2726520ea7988");

  if(!drone.var_a1e594c2cae42e0b) {
    drone function_e3d98a41bdf8695(data.attacker);
  }

  drone thread function_7a48b23074c12bce(0);
}

function private function_9df8d8c8ffb546dd(data) {
  thread function_977dafe3d7f3dc2a(data);
}

function function_9d0a73236dc5f3dd(drone) {
  if(drone) {
    if(!drone.var_a1e594c2cae42e0b && drone.package) {
      drone.package delete();
    }

    namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_be72da1e5785d4d0", drone);
    weapons::function_d5eafafe8f6a97bf(drone);
    level.package_airdrop.var_a98dfcb2ca5e95bf = arrayremove(level.package_airdrop.var_a98dfcb2ca5e95bf, drone);
    drone delete();
    return;
  }

  level.package_airdrop.var_a98dfcb2ca5e95bf = function_5713d46873b29625(level.package_airdrop.var_a98dfcb2ca5e95bf);
}

function function_81c71353bbf9044e() {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  wait 1;
  drone setscriptablepartstate("redeploy_drone_relocation_sfx", "kiosk_drone_move_sfx");
  drone waittill(#"hash_c7ed5fd77ecd0018");
  drone setscriptablepartstate("redeploy_drone_relocation_sfx", "kiosk_drone_idle_sfx");
}

function private function_49207a4eaf4d0353() {
  package = self;
  level endon(#"game_ended");
  package endon(#"entitydeleted");
  package endon(#"death");
  package.drone endon(#"hash_5c4d542a8fefaf18");

  while(true) {
    package waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isDefined(package.drone) && !package.drone.var_a1e594c2cae42e0b) {
      package.drone function_52b3f12af75e9030(idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon);
    }
  }
}

function private function_3478c089f2f490c3() {
  drone = self;
  level endon(#"game_ended");
  drone endon(#"entitydeleted");
  drone endon(#"hash_de7d63119763ef43");

  while(true) {
    drone waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon);
    drone function_52b3f12af75e9030(idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon);
  }
}

function private function_52b3f12af75e9030(idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon) {
  drone = self;
  var_71e9dc6d57cd0631 = isPlayer(eattacker) ? eattacker : isPlayer(eattacker.owner) ? eattacker.owner : undefined;
  var_795e8a31194a39ac = {
    #var_3e13d05260eee4e1: 1, #var_4dba57e6e29ded8e: 1, #var_f561a4dd442b0d91: 1
  };

  if(var_71e9dc6d57cd0631) {
    var_71e9dc6d57cd0631 damagefeedback::updatehitmarker("hitequip", drone.health == 0, 0, 1, "hitequip", undefined, undefined, var_795e8a31194a39ac, 1);
  }

  if(eattacker.model == "veh8_mil_air_lbravo_mp_flyable" || eattacker.model == "veh8_mil_air_lbravo_mp_flyable_mg") {
    level thread namespace_ca685a693c94e0ac::function_cbbeb2f71936b10e(eattacker, drone.origin);
  }

  switch (smeansofdeath) {
    case #"hash_3c20f39c73a1422b":
    case #"hash_571e46e17a3cf2e3":
    case #"hash_66cb246f3e55fbe2":
    case #"hash_a86d8c43482948a4":
    case #"hash_a911a1880d996edb":
    case #"hash_c22b13f81bed11f0":
      idamage = int(idamage * level.var_cbf6d7a94b0fdd62.var_9e437065f024b3dd);
      break;
  }

  if(modelname == "ks_airstrike_target_br_ch3") {
    idamage = level.var_cbf6d7a94b0fdd62.var_4f3cd2a57aac6ea6;
  }

  drone.health -= idamage;

  if(!isDefined(drone.var_1994a551a4e4de5b)) {
    drone.var_1994a551a4e4de5b = 0;
  }

  drone.var_1994a551a4e4de5b += 1;

  if(isDefined(objweapon) && objweapon.basename == "toma_proj_mp") {
    drone.health = 0;
  }

  if(drone.health <= 0) {
    drone thread function_e083636f4fa9aab3(var_71e9dc6d57cd0631);
    drone notify(#"hash_de7d63119763ef43");
    return;
  }

  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_ef8325c1086c2688.var_1fc1ea618268b617 && isDefined(self.var_a1e594c2cae42e0b) && !self.var_a1e594c2cae42e0b) {
    drone thread function_7bb71bd8617aab6c(var_71e9dc6d57cd0631);
  }

  drone function_c86427bd7d0b3189(var_71e9dc6d57cd0631);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_ad000e5ba06523ee", drone, var_71e9dc6d57cd0631);
}

function function_7bb71bd8617aab6c(eattacker) {
  drone = self;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  healthbaramount = drone.maxhealth / var_ef8325c1086c2688.var_41fb6a3d01916f5c;

  if(!isDefined(drone.var_90ff7795f6dcc3e2)) {
    drone.var_90ff7795f6dcc3e2 = var_ef8325c1086c2688.var_41fb6a3d01916f5c + 1;
  }

  for(i = var_ef8325c1086c2688.var_41fb6a3d01916f5c; i > 0; i--) {
    if(drone.health < healthbaramount * i) {
      if(drone.var_90ff7795f6dcc3e2 > i) {
        drone.var_90ff7795f6dcc3e2 = i;
        droporigin = drone.package.origin - (0, 0, 200);
        var_92c6a259d9d62b22 = common_item::function_65c7b093a7001815(droporigin);
        var_92c6a259d9d62b22.ignoreents = [drone];
        common_item::function_38cde6a6acb68ea6(var_ef8325c1086c2688.var_1fc1ea618268b617, 1, var_92c6a259d9d62b22);
        break;
      }
    }
  }
}

function function_fe5e5ec4101d44dc() {
  startorigin = self.origin;
  waitframe();

  if(!isDefined(self)) {
    return;
  }

  return (self.origin - startorigin) * 1 / level.framedurationseconds;
}

function function_e083636f4fa9aab3(eattacker) {
  drone = self;
  level endon(#"game_ended");
  function_ce8365a343fe648d(eattacker);
  drone function_fb19909cdff52447(eattacker);
  namespace_9f3964457e09acb7::function_e9dbf2aaef9f1c96(drone.var_43afd42204b001ce, #"hash_852023c9f529dca6", drone, eattacker);

  if(!drone.var_a1e594c2cae42e0b && isDefined(drone.package)) {
    drone function_e3d98a41bdf8695(eattacker);
    wait 0.3;

    if(!isDefined(drone)) {
      return;
    }
  }

  drone setscriptablepartstate("redeploy_drone_relocation_smoke_vfx", "enabled");
  drone physics_registerforcollisioncallback();
  drone thread namespace_ca685a693c94e0ac::function_2f9ddf986e50897();
  drone waittill(#"collision");
  drone function_256f49a397e552ff();
  function_9d0a73236dc5f3dd(drone);
}

function function_ce8365a343fe648d(eattacker) {
  if(isPlayer(eattacker) && eattacker.team != self.var_43afd42204b001ce.team) {
    var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[self.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

    if(var_ef8325c1086c2688.var_ce8365a343fe648d) {
      eattacker points::doscoreevent(var_ef8325c1086c2688.var_ce8365a343fe648d);
    }
  }
}

function function_c86427bd7d0b3189(eattacker) {
  if(!isDefined(self.var_904083cc887feb96)) {
    self.var_904083cc887feb96 = [];
  }

  if(!arraycontains(self.var_904083cc887feb96, eattacker) && eattacker.team != self.var_43afd42204b001ce.team) {
    var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[self.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
    self.var_904083cc887feb96[self.var_904083cc887feb96.size] = eattacker;

    if(var_ef8325c1086c2688.var_c86427bd7d0b3189) {
      eattacker points::doscoreevent(var_ef8325c1086c2688.var_c86427bd7d0b3189);
    }
  }
}

function function_256f49a397e552ff() {
  drone = self;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;
  nearbyplayers = getplayersinradius(drone.origin, var_ef8325c1086c2688.droneexplosionradius);

  foreach(player in nearbyplayers) {
    player dodamage(var_ef8325c1086c2688.var_c9812fd06559a36e, drone.origin, player, player, "MOD_CRUSH");
  }

  if(var_ef8325c1086c2688.explosionscriptable) {
    level thread function_6958f357d4e3bb7d(drone.origin, var_ef8325c1086c2688.explosionscriptable);
  }
}

function private function_6958f357d4e3bb7d(origin, var_3cbcf438defc649d) {
  vfx = spawnscriptable(var_3cbcf438defc649d, origin);
  wait 0.5;
  vfx freescriptable();
}

function function_9e7626e811447e42() {
  drone = self;
  var_43afd42204b001ce = drone.var_43afd42204b001ce;
  var_ef8325c1086c2688 = level.package_airdrop.var_7ddb05aec45027d8[drone.var_43afd42204b001ce.var_80bfe8b1a7e67c58].airdropbehavior[0].variant_object;

  if(var_ef8325c1086c2688.var_9e7626e811447e42 || var_ef8325c1086c2688.var_df84b7e421e56c71) {
    drone setscriptablepartstate("redeploy_drone_relocation_objective", "inactive");

    if(var_ef8325c1086c2688.var_df84b7e421e56c71) {
      return;
    }
  } else {
    return;
  }

  var_9b7a6e48b9a336b5 = isDefined(var_43afd42204b001ce.team) && isDefined(var_ef8325c1086c2688.var_32bd400d23eac6e2);
  objid = objidpoolmanager::requestobjectiveid(1);
  objective_state(objid, "active");
  objective_position(objid, drone.origin);
  objective_setplayintro(objid, 0);
  objective_onentity(objid, drone);
  objective_setzoffset(objid, 50);
  objective_setshowdistance(objid, 0);
  objective_setshowoncompass(objid, 0);
  function_5a1f9b4d7de0b23b(objid, 1);
  function_461834c350793158(objid, 1);
  function_ab75a2ff49451957(objid, istrue(var_ef8325c1086c2688.var_35cd5ee6a36596db));
  objidpoolmanager::update_objective_icon(objid, var_ef8325c1086c2688.var_9e7626e811447e42);
  objidpoolmanager::update_objective_setbackground(objid, 5);
  objidpoolmanager::function_c34959a44b376957(objid, 12);
  objidpoolmanager::function_b525bee82d7796da(objid, var_ef8325c1086c2688.var_b56e67acf0cc0094);
  objective_setlabel(objid, var_ef8325c1086c2688.var_a1b2b7b2937cc778);

  if(var_9b7a6e48b9a336b5) {
    objidpoolmanager::objective_teammask_addtomask(objid, var_43afd42204b001ce.team);
  } else {
    objidpoolmanager::objective_playermask_showtoall(objid);
  }

  function_44a344c68a68f28d(objid, istrue(var_ef8325c1086c2688.var_e62d1d2635dac87a));
  objective_sethideelevation(objid, 1);
  drone.allyobjid = objid;

  if(var_9b7a6e48b9a336b5) {
    objid = objidpoolmanager::requestobjectiveid(1);
    objective_state(objid, "active");
    objective_position(objid, drone.origin);
    objective_setplayintro(objid, 0);
    objective_onentity(objid, drone);
    objective_setzoffset(objid, 50);
    objective_setshowdistance(objid, 0);
    objective_setshowoncompass(objid, 0);
    function_461834c350793158(objid, 1);
    function_ab75a2ff49451957(objid, istrue(var_ef8325c1086c2688.var_35cd5ee6a36596db));
    objidpoolmanager::update_objective_icon(objid, var_ef8325c1086c2688.var_32bd400d23eac6e2);
    objidpoolmanager::update_objective_setbackground(objid, 5);
    objidpoolmanager::function_c34959a44b376957(objid, 12);
    objidpoolmanager::function_b525bee82d7796da(objid, var_ef8325c1086c2688.var_b56e67acf0cc0094);
    objective_setlabel(objid, var_ef8325c1086c2688.var_a1b2b7b2937cc778);
    function_82680923a320d0af(objid);
    objidpoolmanager::objective_teammask_removefrommask(objid, var_43afd42204b001ce.team);
    function_44a344c68a68f28d(objid, istrue(var_ef8325c1086c2688.var_e62d1d2635dac87a));
    objective_sethideelevation(objid, 1);
    drone.enemyobjid = objid;
  }
}

function function_3168a034ee7decb5() {
  drone = self;

  if(!isDefined(drone)) {
    script::demoforcesre("Scriptbundle Package Airdrop: Drone loaded icons cleanup called on undefined drone.");
    return;
  }

  drone setscriptablepartstate("redeploy_drone_relocation_objective", "active");

  if(drone.allyobjid) {
    objective_hidefromplayersinmask(drone.allyobjid);
    objidpoolmanager::returnobjectiveid(drone.allyobjid);
    drone.allyobjid = undefined;
  }

  if(drone.enemyobjid) {
    objective_hidefromplayersinmask(drone.enemyobjid);
    objidpoolmanager::returnobjectiveid(drone.enemyobjid);
    drone.enemyobjid = undefined;
  }
}

function function_c48a408d8c7eb9be() {
  if(!isDefined(self.var_57eb671c310bb38e)) {
    if(!isDefined(level.package_airdrop.var_189cb8899e0d4e3e)) {
      level.package_airdrop.var_189cb8899e0d4e3e = 0;
    }

    level.package_airdrop.var_189cb8899e0d4e3e += 1;
    self.var_57eb671c310bb38e = level.package_airdrop.var_189cb8899e0d4e3e;
  }

  return self.var_57eb671c310bb38e;
}

function function_2afc02120a7203cf() {
  return !self.var_43afd42204b001ce.extradata.skipdrop;
}

function function_8eeb9413290d228a() {
  self.spawntime = gettime();
  var_57eb671c310bb38e = function_c48a408d8c7eb9be();
  candrop = function_2afc02120a7203cf();
  poi = poi::poi_findpoioriginisin(self.origin);
  poiname = poi::function_356e66e91a150a02(poi);
  dlog_recordevent("dlog_event_airdrop_drone_spawned", ["circle_index", level.br_circle.circleindex ?? -1, "airdrop_name", self.var_43afd42204b001ce.var_80bfe8b1a7e67c58, "drone_instance_id", var_57eb671c310bb38e, "can_drop", candrop, "poi_name", poiname]);
}

function function_fb19909cdff52447(eattacker) {
  if(!isPlayer(eattacker)) {
    return;
  }

  lifetime = gettime() - (self.spawntime ?? gettime());
  var_57eb671c310bb38e = function_c48a408d8c7eb9be();
  candrop = function_2afc02120a7203cf();
  poi = poi::poi_findpoioriginisin(self.origin);
  poiname = poi::function_356e66e91a150a02(poi);
  var_8fc0dc626bf2f3ad = distance(self.origin, eattacker.origin);
  eattacker dlog_recordplayerevent("dlog_event_airdrop_drone_destroyed", ["circle_index", level.br_circle.circleindex ?? -1, "airdrop_name", self.var_43afd42204b001ce.var_80bfe8b1a7e67c58, "drone_instance_id", var_57eb671c310bb38e, "can_drop", candrop, "poi_name", poiname, "lifetime", lifetime, "already_delivered", self.var_a1e594c2cae42e0b, "shot_distance", var_8fc0dc626bf2f3ad]);
}

function function_526012cdc7caf315() {
  if(self.var_a1e594c2cae42e0b) {
    return;
  }

  var_57eb671c310bb38e = function_c48a408d8c7eb9be();
  poi = poi::poi_findpoioriginisin(self.origin);
  poiname = poi::function_356e66e91a150a02(poi);
  dlog_recordevent("dlog_event_airdrop_drone_left_without_delivery", ["circle_index", level.br_circle.circleindex ?? -1, "airdrop_name", self.var_43afd42204b001ce.var_80bfe8b1a7e67c58, "drone_instance_id", var_57eb671c310bb38e, "poi_name", poiname, "on_game_end", istrue(self.var_6c49c172ab28db01)]);
}

function function_ac21134d994378d4() {
  var_57eb671c310bb38e = function_c48a408d8c7eb9be();
  candrop = function_2afc02120a7203cf();
  poi = poi::poi_findpoioriginisin(self.origin);
  poiname = poi::function_356e66e91a150a02(poi);
  dlog_recordevent("dlog_event_airdrop_drone_delivery", ["circle_index", level.br_circle.circleindex ?? -1, "airdrop_name", self.var_43afd42204b001ce.var_80bfe8b1a7e67c58, "drone_instance_id", var_57eb671c310bb38e, "can_drop", candrop, "poi_name", poiname]);
}