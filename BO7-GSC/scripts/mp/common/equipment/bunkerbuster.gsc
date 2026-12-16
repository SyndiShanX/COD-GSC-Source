/********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\common\equipment\bunkerbuster.gsc
********************************************************/

#using script_13865ca76df87ea;
#using script_16ea1b94f0f381b3;
#using script_2d7afcaab397c334;
#using scripts\mp\common\weapons\underbarrel.gsc;
#using script_33e3590e7eb028f3;
#using script_3528d80049ffbcc0;
#using script_4f9ce8d249a99f4a;
#using script_5560f3066718e34c;
#using script_734dce84c468439b;
#using scripts\common\ai;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_occupancy;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\gamelogic;
#using scripts\mp\outofbounds;
#using scripts\mp\riotshield;
#using scripts\mp\weapons;

#namespace bunkerbuster;

function autoexec init() {
  utility::flag_wait("equipment_initialized");
  utility::registersharedfunc(#"bunkerbuster", #"isbunkerbustergl", &isbunkerbustergl);
  utility::registersharedfunc(#"bunkerbuster", #"dronegun_emp", &function_f6c868afcd1a3a23);
  weapons::registerusedcallback("bunkerbuster", &used);
  equipment_mp::registercallback("equip_bunkerbuster", "onPlayerDamaged", &on_player_damaged);
  underbarrel::function_ad8d55243cf37b5b("specialty_ub_drill", &function_34b50cbefbb80687);
}

function private function_600d140b16e0cfba(data) {
  destroy(1, 0);
}

function private function_d34c517263178c70(data) {
  self endon(#"death");
  self setscriptablepartstate(#"shoot", #"explode", 0);
  waitframe();
  self detonate();
}

function function_34b50cbefbb80687(glgrenade, isgl, objweapon) {
  glgrenade endon(#"death");
  self endon(#"disconnect");
  self endon(#"joined_team");
  self endon(#"joined_spectators");
  stuckdata = spawnStruct();
  var_2c76eff819eaf3d = objweapon.basename == "jup_jp26_la_mike32_mp";

  if(var_2c76eff819eaf3d) {
    childthread equipment_mp::function_a6d3e652b9c9f89c(stuckdata);
    childthread equipment_mp::function_efd7fb0edc3f4f6d(stuckdata);
  } else {
    childthread function_d164551305416c10(glgrenade, stuckdata);
    childthread function_324e7a0b031494fd(glgrenade, stuckdata);
  }

  glgrenade waittill(#"missile_stuck", stuckto, stuckpart, surfacetype, velocity, position, normal);
  self notify(#"hash_aa0f957df202266c");
  var_b544679be0cb8872 = var_2c76eff819eaf3d ? "equip_bunkerbuster_mike32" : "equip_bunkerbuster_gl";
  tableinfo = weapon::getequipmenttableinfo(var_b544679be0cb8872);
  assert(isDefined(tableinfo), "<dev string:x24>");
  visualweapon = tableinfo.bundle.useweapon;
  assert(isDefined(visualweapon));
  grenade = weapon::_launchgrenade(visualweapon, glgrenade.origin, (0, 0, 0));
  weapons::grenadeinitialize(grenade, makeweapon(visualweapon));
  grenade.angles = glgrenade.angles;
  grenade.glgrenadeparent = objweapon;
  grenade.glgrenade = glgrenade;
  grenade.var_84944d70bd5e9c2d = 1;
  grenade.stuckdata = stuckdata;

  if(isDefined(stuckto)) {
    if(isPlayer(stuckto) || isagent(stuckto)) {
      if(stuckto player::isreallyalive()) {
        weapons::grenadestuckto(grenade, stuckto, 1);

        if(isDefined(stuckpart)) {
          grenade linkTo(stuckto, stuckpart);
        } else {
          grenade linkTo(stuckto, "j_spine4", (0, 0, 0));
        }
      }
    } else if(shouldlink(stuckto, stuckpart)) {
      if(isDefined(stuckpart) && stuckpart != "scriptbrushmodeldummy" && stuckto.classname != "script_brushmodel" && isDefined(stuckto.model) && modelhastag(stuckto.model, stuckpart)) {
        grenade linkTo(stuckto, stuckpart);
      } else {
        grenade linkTo(stuckto);
      }
    }

    grenade.stuckdata.stuckto = stuckto;
    grenade thread function_299398447facbe9a(stuckto);
  } else {
    staticlink = utility::spawn_script_origin(glgrenade.origin, normal);
    grenade linkTo(staticlink);
    grenade.staticlink = staticlink;
  }

  glgrenade thread entity::deleteatframeend();
  grenade thread function_ce90360a1ed974ba();
  grenade thread function_b03adef181897f38();
  thread used(grenade);
}

function private function_fc5314bb16dadbc1(grenade) {
  weaponref = grenade.weapon_name;
  bundle = equipment_mp::getequipmentbundlefromweaponname(grenade.weapon_object.basenamehash);
  equipment_utility::function_2d044a0367c41bbf(weaponref, #"burrow_offset", @ "hash_e3ecbcc6d770d476", bundle.burrow_offset, 50);
  equipment_utility::function_2d044a0367c41bbf(weaponref, #"riot_shield_offset", @ "hash_3550d36068c86a93", bundle.riot_shield_offset, 12);
  equipment_utility::function_2d044a0367c41bbf(weaponref, #"hash_a6b93ce1cbf6b921", @ "hash_8766c486f2519ffb", bundle.var_ec944352b5148454, 300);
  equipment_utility::function_2d044a0367c41bbf(weaponref, #"hash_22f9b30f10107181", @ "hash_6bffd30022e9bcab", bundle.var_82a5ffd1841764f6, 0);
  equipment_utility::function_2d044a0367c41bbf(weaponref, #"burrowed_step", @ "hash_e3ecbcc6d770d476", bundle.burrowed_step, 50);
  equipment_utility::function_19ac700f043604(weaponref, #"hash_cc1222273c597c90", @ "hash_f1406ba08fa573e", bundle.var_541a39493b36c347, 0);
  equipment_utility::function_2d044a0367c41bbf(weaponref, #"hash_4f2f60d1d1a21c2f", @ "hash_36b6fe748db87bee", bundle.var_6b3b9253f4cfa0, 20);
  equipment_utility::function_2d044a0367c41bbf(weaponref, #"hash_45c7fa11bd67f431", @ "hash_d7df18c5f0ec5694", bundle.var_9667ec07fff445da, 5);
  equipment_utility::function_19ac700f043604(weaponref, #"hash_f757078747615c42", @ "hash_6eb6ba9e7ce00943", bundle.var_2a0026d3391d0669, 0.6);
  equipment_utility::function_19ac700f043604(weaponref, #"fuse_timer", @ "bunkerbuster_fuse_timer", bundle.fuse_timer, 1);
  equipment_utility::function_19ac700f043604(weaponref, #"hash_53efc09cf6ee129e", @ "hash_b75d73bdceff168f", bundle.var_4e2e9321fd44541d, 0.5);

  if(!isDefined(level.bunkerbuster_params)) {
    level.bunkerbuster_params = [];
  }

  if(!isDefined(level.bunkerbuster_params[weaponref])) {
    level.bunkerbuster_params[weaponref] = spawnStruct();
  }

  params = level.bunkerbuster_params[weaponref];
  params.var_ffede5929d4960cc = bundle.var_ffede5929d4960cc ?? 200;
  params.explosion_offset = bundle.explosion_offset ?? 8;
  params.var_b6992fbfbfb2b6a9 = bundle.var_b6992fbfbfb2b6a9 ?? 3;
  params.var_18a674dd66a7642a = bundle.var_9e227dec82170020 ?? 1.5;
  assert(isDefined(bundle.var_fbb1de3d23080f97), "<dev string:x81>");
  assert(isDefined(bundle.var_ed39a593cd6faa6e), "<dev string:xb0>");
  params.var_5923ea9a7f3d5490 = bundle.var_fbb1de3d23080f97;
  params.var_2ca870b6ee00a233 = bundle.var_ed39a593cd6faa6e;
}

function used(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"explode");
  grenade endon(#"death");
  function_fc5314bb16dadbc1(grenade);
  grenade thread function_19b3ce2d987a8568();
  grenade thread monitordeath();
  grenade namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(grenade, &function_600d140b16e0cfba, undefined, undefined);

  if(level.var_36218e71baa7e689) {
    grenade.var_c5ccf9dff3b5e393 = &function_600d140b16e0cfba;
  }

  if(level.var_36218e71baa7e689) {
    level.var_89fe7f9fa2bc945d[level.var_89fe7f9fa2bc945d.size] = grenade;
  }

  if(isDefined(grenade.stuckdata)) {
    stuckdata = grenade.stuckdata;
  } else {
    stuckdata = grenade equipment_mp::function_ea51ae6c8436d3cd();
  }

  utility::function_969f9f5596dba07a(grenade, &function_9103a94f2840a06);
  function_e5c321bff1f73694(grenade, stuckdata);
}

function function_9103a94f2840a06() {
  destroy(1, 0);

  if(isDefined(self) && self islinked()) {
    self unlink();
  }
}

function private function_e5c321bff1f73694(grenade, stuckdata) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade endon(#"explode");
  bundle = equipment_mp::getequipmentbundlefromweaponname(grenade.weapon_object.basenamehash);

  if(isDefined(bundle.var_e3bdf2afe4da740)) {
    grenade.origin += anglestoup(grenade.angles) * bundle.var_e3bdf2afe4da740;
  }

  var_fc9829fd02078b92 = equipment_utility::function_ba332b3b54d2a9c4(grenade.weapon_name, #"hash_cc1222273c597c90");
  wait var_fc9829fd02078b92;
  grenade setscriptablepartstate(#"effects", #"plant", 0);
  stuckto = stuckdata.stuckto;
  isunderwater = stuckdata.isunderwater;
  grenade thread watchgameended();

  if(isunderwater) {
    underwater(grenade);
    return;
  }

  if(isDefined(stuckto)) {
    if(!isPlayer(stuckto)) {
      if(isagent(stuckto)) {
        ai::function_9b5d55d642edff87(grenade, stuckto);
      }

      grenade childthread equipment_mp::function_2c8f51009c3dd68f(stuckto, &destroy, 0);
    }

    grenade.stuckto = stuckto;

    if(isPlayer(stuckto) || isagent(stuckto) && !stuckto.ishostage) {
      function_1e2abf8beca3dc67(grenade, stuckto, istrue(grenade.riotshieldhit));
    } else if(stuckto.classname == "grenade" || stuckto.classname == "misc_turret" || stuckto.classname == "scriptable" || stuckto.ishostage) {
      function_441fcab7af7b2dfe(grenade);
    } else if(stuckto.classname == "script_vehicle") {
      function_1f37feddf5664ae6(grenade, stuckto);
    } else {
      grenade thread function_6e7ca2abbe1dd0e6();
      function_f9050a2f63fa0123(grenade);
    }

    return;
  }

  grenade thread function_6e7ca2abbe1dd0e6();
  function_f9050a2f63fa0123(grenade);
}

function private underwater(grenade) {
  grenadestate = "dig_fail";
  function_82033037bd9f2284(grenade, grenadestate);
  function_e4383f241d596967(grenade, grenadestate);
}

function private function_441fcab7af7b2dfe(grenade) {
  grenadestate = "dig_fail";
  function_82033037bd9f2284(grenade, grenadestate);
  function_e4383f241d596967(grenade, grenadestate);
}

function private function_1e2abf8beca3dc67(grenade, stuckto, hasriotshield) {
  grenade.owner thread gamelogic_mp::threadedsetweaponstatbyname(grenade.weapon_object, 1, "special_hits");

  if(hasriotshield) {
    function_3bf221df595178c(grenade, stuckto);
    return;
  }

  function_abd07bcd46314050(grenade, stuckto);
}

function private function_3bf221df595178c(grenade, stuckto) {
  victim = stuckto;
  grenadestate = "dig_success";
  fwdvec = anglestoup(grenade.angles) * -1;
  offsetunits = equipment_utility::function_ba332b3b54d2a9c4(grenade.weapon_name, #"riot_shield_offset");
  offset = fwdvec * offsetunits;
  function_82033037bd9f2284(grenade, grenadestate, offset, fwdvec);

  if(!grenade.var_caf8ecadb8b4bebe) {
    weapons::grenadestuckto(grenade, victim);
  }

  function_e4383f241d596967(grenade, grenadestate);
}

function private function_abd07bcd46314050(grenade, stuckto) {
  victim = stuckto;
  grenadestate = "character_stuck";
  var_7f3fdce4d25dd061 = weapon_utility::function_7f3fdce4d25dd061(grenade);
  weapons::grenadestuckto(grenade, victim, 0, var_7f3fdce4d25dd061);
  function_82033037bd9f2284(grenade, grenadestate);

  if(isDefined(victim)) {
    weapons::grenadestuckto(grenade, victim, 1);
    victim childthread function_da6da7df14efd244(grenade);
  }

  function_e4383f241d596967(grenade, grenadestate);
}

function private function_da6da7df14efd244(grenade) {
  weapref = grenade.weapon_name;
  var_4c9d59d7b1e2db8a = equipment_utility::function_ba332b3b54d2a9c4(weapref, #"hash_4f2f60d1d1a21c2f");
  numticks = equipment_utility::function_ba332b3b54d2a9c4(weapref, #"hash_45c7fa11bd67f431");
  maxtime = equipment_utility::function_ba332b3b54d2a9c4(weapref, #"hash_f757078747615c42");
  self playlocalsound("eqp_bunkerbuster_drill_npc");

  for(curticks = 0; curticks < numticks; curticks++) {
    self dodamage(var_4c9d59d7b1e2db8a, grenade.origin, grenade.owner, grenade, "MOD_BLEEDOUT", grenade.weapon_object, "torso_upper");
    wait maxtime / numticks;
  }
}

function private function_f9050a2f63fa0123(grenade) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade endon(#"explode");
  weapref = grenade.weapon_name;
  upvec = anglestoup(grenade.angles);
  var_71fc6be57dab260a = equipment_utility::function_ba332b3b54d2a9c4(weapref, #"burrow_offset");
  offset = var_71fc6be57dab260a;
  ignorearray = [grenade];

  if(isDefined(grenade.glgrenade)) {
    ignorearray[ignorearray.size] = grenade.glgrenade;
  }

  var_fd98cc64cf588635 = upvec * -1;
  var_e74d998f05ab62f4 = vectorNormalize(vectorcross(var_fd98cc64cf588635, (0, 0, 1)));
  var_8aaa9c8e1d52b0d8 = grenade.bundle.var_1f3b1aeabd70d392;
  var_b47e72e0d309dd6b = 32;
  var_5dbee09bef289d60 = 8;
  var_e02a9a6235f7735f = var_b47e72e0d309dd6b * var_fd98cc64cf588635;
  var_6ddb0ce56ff8542d = var_5dbee09bef289d60 * var_e74d998f05ab62f4;
  var_ef6b4a0d0f1ba487 = var_fd98cc64cf588635 * 0.24;
  var_30cbb231d5dbab4a = var_fd98cc64cf588635 * 5;
  tracecontents = trace::create_contents(0, 1, 1, 1, 0, 1, !grenade.bundle.var_64f595ec1c7a35c9, 0, 0);
  var_bbaa9006aeef8092 = grenade.origin;
  var_4c2b74cad96380e0 = var_bbaa9006aeef8092;
  surfacenormal = anglestoup(grenade.angles);
  var_f5bca36ff7f71085 = 0;
  var_c239eb77adf611f4 = level.bunkerbuster_params[weapref].var_ffede5929d4960cc;
  var_75ea007b72bcd2f3 = vectordot(surfacenormal, (0, 0, 1)) > -0.707 && vectordot(surfacenormal, (0, 0, 1)) <= 0.707;
  var_deba9c557a966064 = grenade.bundle.var_b3db7fe6979950dc;

  while(offset <= var_c239eb77adf611f4) {
    var_8863f6f83a099ae7 = var_fd98cc64cf588635 * offset;
    endorigin = grenade.origin + var_8863f6f83a099ae7;
    traceback = trace::ray_trace(endorigin, var_bbaa9006aeef8092, ignorearray, tracecontents, 1);

    if(traceback["hittype"] != "hittype_none") {
      var_e585abe4c0c66fd4 = traceback["position"];

      if(var_75ea007b72bcd2f3 && var_deba9c557a966064) {
        closestnavmeshpoint = utility::function_5918594658d3ffba(endorigin, 0, undefined, 2000);

        if(!isDefined(closestnavmeshpoint)) {
          level thread utility::draw_line_for_time(endorigin, var_bbaa9006aeef8092, 1, 0, 0, 100);

          offset += length(var_bbaa9006aeef8092 - grenade.origin) + var_71fc6be57dab260a;
          continue;
        }

        tracepos = var_e585abe4c0c66fd4 + traceback["normal"] * 2;
        trace = trace::ray_trace(closestnavmeshpoint, tracepos, ignorearray, tracecontents, 1);

        level thread utility::draw_line_for_time(closestnavmeshpoint, tracepos, 0, 0, 0, 100);

        if(trace["hittype"] != "hittype_none" && trace["fraction"] < 0.7) {
          level thread debug_utility::drawsphere(trace["<dev string:xdd>"], 2, 100, (1, 0, 0));
          level thread debug_utility::drawsphere(trace["<dev string:xdd>"], 2, 100, (0, 0, 1));
          level thread debug_utility::drawsphere(trace["<dev string:xdd>"], 2, 100, (1, 0, 0));

          offset += length(var_bbaa9006aeef8092 - grenade.origin) + var_71fc6be57dab260a;
          continue;
        }
      }

      if(var_8aaa9c8e1d52b0d8) {
        var_bab36b86cf8b2701 = trace::ray_trace(var_e585abe4c0c66fd4 - var_ef6b4a0d0f1ba487, var_e585abe4c0c66fd4 + var_e02a9a6235f7735f, ignorearray, tracecontents, 1);

        if(var_bab36b86cf8b2701["hittype"] != "hittype_none") {
          var_bbaa9006aeef8092 = var_bab36b86cf8b2701["position"] + var_ef6b4a0d0f1ba487;
          offset = length(var_bbaa9006aeef8092 - grenade.origin) + var_71fc6be57dab260a;
          continue;
        }

        var_45763348ceae577 = trace::ray_trace(var_e585abe4c0c66fd4 + var_e02a9a6235f7735f, var_e585abe4c0c66fd4 + var_ef6b4a0d0f1ba487, ignorearray, tracecontents, 1);

        if(var_45763348ceae577["hittype"] != "hittype_none") {
          var_bbaa9006aeef8092 = var_45763348ceae577["position"] - var_ef6b4a0d0f1ba487;
          offset = length(var_bbaa9006aeef8092 - grenade.origin) + var_71fc6be57dab260a;
          continue;
        }

        if(getdvarint(@ "hash_bd5518e51571529b", 0)) {
          utility::draw_capsule(var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a + var_6ddb0ce56ff8542d, 5, 5, undefined, (1, 0, 0), undefined, 1000);
          utility::draw_capsule(var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a - var_6ddb0ce56ff8542d, 5, 5, undefined, (1, 1, 0), undefined, 1000);
        }

        var_1fb13f91d253cb66 = trace::ray_trace(var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a + var_6ddb0ce56ff8542d, var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a, ignorearray, tracecontents, 1);

        if(var_1fb13f91d253cb66["hittype"] != "hittype_none") {
          var_bbaa9006aeef8092 = var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a;
          offset = length(var_bbaa9006aeef8092 - grenade.origin) + var_71fc6be57dab260a;
          continue;
        }

        var_d856e8f28aabb5ed = trace::ray_trace(var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a - var_6ddb0ce56ff8542d, var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a, ignorearray, tracecontents, 1);

        if(var_d856e8f28aabb5ed["hittype"] != "hittype_none") {
          var_bbaa9006aeef8092 = var_e585abe4c0c66fd4 + var_30cbb231d5dbab4a;
          offset = length(var_bbaa9006aeef8092 - grenade.origin) + var_71fc6be57dab260a;
          continue;
        }
      }

      if(grenade.bundle.var_5180afd79f75e3d9) {
        var_c65abeaaea1eb625 = 30;
        var_951e3b60f0bb4e76 = (0, 0, -1);

        if(vectordot(var_951e3b60f0bb4e76, var_fd98cc64cf588635) > cos(var_c65abeaaea1eb625)) {
          var_4b3d0f38dc06ac68 = 8000;
          var_419b67aac73011a8 = trace::ray_trace(var_e585abe4c0c66fd4, var_e585abe4c0c66fd4 + var_951e3b60f0bb4e76 * var_4b3d0f38dc06ac68, ignorearray, tracecontents, 1);

          if(var_419b67aac73011a8["hittype"] == "hittype_none") {
            var_f5bca36ff7f71085 = 0;
            break;
          }
        }
      }

      var_f5bca36ff7f71085 = 1;
      var_4c2b74cad96380e0 = var_e585abe4c0c66fd4 - grenade.origin;
      surfacenormal = vectorNormalize(var_e585abe4c0c66fd4 - grenade.origin);

      if(getdvarint(@ "hash_bd5518e51571529b", 0)) {
        level thread utility::draw_line_for_time(var_4c2b74cad96380e0 + grenade.origin, grenade.origin, 1, 0, 0, 100);
      }

      break;
    }

    offset += var_71fc6be57dab260a;
  }

  if(var_f5bca36ff7f71085) {
    var_f5bca36ff7f71085 = function_72b7866a662142c3(grenade, var_4c2b74cad96380e0, surfacenormal);
  }

  worldup = anglestoup(self getworldupreferenceangles());
  grenadeup = anglestoup(grenade.angles);
  dotresult = vectordot(vectorNormalize(worldup), vectorNormalize(grenadeup));
  grenade.var_ae56ff01670735f = dotresult >= -0.5 && dotresult <= 0.5;

  if(dotresult >= -0.1 && dotresult <= 0.1) {
    grenade.var_d5fcc3251e658c29 = "wall";
  } else if(dotresult > 0.9 && dotresult <= 1) {
    grenade.var_d5fcc3251e658c29 = "floor";
  } else if(dotresult < -0.9 && dotresult >= -1) {
    grenade.var_d5fcc3251e658c29 = "ceiling";
  } else {
    grenade.var_d5fcc3251e658c29 = "other";
  }

  grenadestate = var_f5bca36ff7f71085 ? "dig_success" : "dig_fail";
  function_82033037bd9f2284(grenade, grenadestate, var_4c2b74cad96380e0, surfacenormal);
  var_255353f280022bf9 = getdvarfloat(@ "hash_dcc19c96af625740", 0);
  wait var_255353f280022bf9;

  if(var_f5bca36ff7f71085) {
    var_582d55b3e4561c63 = 0;
    killcamorigin = undefined;
    horizontaloffset = var_e74d998f05ab62f4 * 100;

    for(i = 0; i < 12 && !var_582d55b3e4561c63; i++) {
      tracecontents = trace::create_contents(1, 1, 1, 1, 1, 1, 0, 0, 0, 0, 0, 0, 0);
      traceorigin = var_e585abe4c0c66fd4 + var_fd98cc64cf588635 * (200 - i % 3 * 50) + (i < 6 ? (0, 0, 0) : (0, 0, -50)) + horizontaloffset * (i % 6 < 3 ? 1 : -1);
      raytrace = trace::ray_trace(traceorigin, var_e585abe4c0c66fd4, undefined, tracecontents);

      if(raytrace["hittype"] != "hittype_none") {
        continue;
      }

      killcamorigin = traceorigin;
      var_582d55b3e4561c63 = 1;
    }

    if(isDefined(killcamorigin)) {
      killcament = spawn("script_model", killcamorigin);
      killcament setModel("tag_origin");
      grenade.killcament = killcament;
    }

    function_d246427ac87f501e(grenade, var_4c2b74cad96380e0, surfacenormal);
  } else {
    killcament = spawn("script_model", grenade.origin + (0, 0, 30));
    killcament setModel("tag_origin");
    killcament linkTo(grenade);
    killcament setscriptmoverkillcam("offset explosive", 30, 120);
    grenade.killcament = killcament;
  }

  function_e4383f241d596967(grenade, grenadestate);
}

function private function_82033037bd9f2284(grenade, digstate, spawnoffset, referencevec, var_4c8f7d3da135e81) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade endon(#"explode");
  spawnpoint = grenade.origin;

  if(isDefined(spawnoffset)) {
    spawnpoint = spawnoffset + grenade.origin;
  }

  if(!isDefined(referencevec)) {
    referencevec = anglesToForward(grenade.angles);
  }

  if(digstate == "dig_fail") {
    effectsent = utility::spawn_script_origin(spawnpoint, grenade.angles);
    effectsent.var_be6e8f5c5d18acc = 1;
    grenade.effectsent = effectsent;
    grenade setscriptablepartstate(#"effects", #"sizzle-fail", 0);
    grenade setscriptablepartstate(#"danger-icon", #"on", 0);
    return;
  }

  effectsent = spawn("script_model", spawnpoint);
  effectsent.var_be6e8f5c5d18acc = 1;
  effectsent.angles = vectortoangles(referencevec);
  effectsent setModel(level.bunkerbuster_params[grenade.weapon_name].var_5923ea9a7f3d5490);
  effectsent linkTo(grenade);
  grenade.effectsent = effectsent;

  if(digstate == "character_stuck" && isdismembermentenabled() && !var_4c8f7d3da135e81) {
    grenade setscriptablepartstate(#"effects", #"sizzle-player-stuck", 0);
    return;
  }

  grenade setscriptablepartstate(#"effects", #"sizzle-success", 0);
  var_85ce8f0dcb898163 = getdvarfloat(@ "hash_dd3f674055086845", 0.75);
  wait var_85ce8f0dcb898163;
  effectsent setscriptablepartstate(#"thermal_lance", #"active", 0);
}

function private function_e4383f241d596967(grenade, grenadestate) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"explode");
  grenade endon(#"death");
  weapref = grenade.weapon_name;
  bunkerbuster_params = level.bunkerbuster_params[weapref];
  var_e196955476239dbc = equipment_utility::function_ba332b3b54d2a9c4(weapref, #"fuse_timer");

  if(grenadestate == "vehicle_stuck") {
    var_e196955476239dbc = bunkerbuster_params.var_b6992fbfbfb2b6a9;
  }

  if(grenadestate == "player_stuck") {
    var_e196955476239dbc = bunkerbuster_params.var_18a674dd66a7642a;
  }

  wait getdvarfloat(@ "hash_4e0c2a5ace3abb90", var_e196955476239dbc);
  _detonate(grenade, grenadestate);
}

function private function_1f37feddf5664ae6(grenade, vehicle) {
  weapon_utility::function_b2f98346d4b4da5(vehicle, self.team);
  grenadestate = "vehicle_stuck";
  grenade.vehicleent = vehicle;
  function_82033037bd9f2284(grenade, grenadestate);
  function_e4383f241d596967(grenade, grenadestate);
}

function private function_d246427ac87f501e(grenade, spawnoffset, surfacenormal) {
  spawnpoint = grenade.origin;

  if(isDefined(spawnoffset)) {
    spawnpoint += spawnoffset;
  }

  if(getdvarint(@ "hash_bd5518e51571529b", 0)) {
    level thread utility::draw_angles(grenade.effectsent.angles, grenade.effectsent.origin, (1, 0, 0), 1000, 20);
  }

  grenade setscriptablepartstate(#"effects", #"sizzle-success", 0);
  grenade.effectsent setscriptablepartstate(#"danger-icon", #"on", 0);
}

function private function_72b7866a662142c3(grenade, var_df42af647e8bb272, surfacevec) {
  offset = getdvarint(@ "hash_8feb82dd51a5a0c2", 25);
  var_afbcfd2afcd23a09 = var_df42af647e8bb272 + grenade.origin;
  var_afbcfd2afcd23a09 += surfacevec * offset;
  isoob = outofbounds::ispointinoutofbounds(var_afbcfd2afcd23a09, self.team);

  if(isoob) {
    return 0;
  }

  return 1;
}

function _detonate(grenade, grenadestate) {
  level endon(#"game_ended");
  self endon(#"disconnect");
  grenade endon(#"death");
  grenade endon(#"explode");
  weapref = grenade.weapon_name;
  bunkerbuster_params = level.bunkerbuster_params[weapref];
  stuckto = grenade.stuckto;

  if(isDefined(stuckto) && (grenadestate == "vehicle_stuck" || grenadestate == "character_stuck")) {
    function_778348405760767f(grenade);
  } else if(grenadestate == "dig_success") {
    var_cb3a743c62872d8a = grenade.effectsent.angles;
    var_e8265b465ca696f1 = grenade.effectsent.origin;
    velocityvec = (0, 0, 0);
    roundspawnorigin = var_e8265b465ca696f1 + anglestoup(grenade.angles) * -1 * bunkerbuster_params.explosion_offset;
    var_2769371b99dc7ac7 = isDefined(grenade.riotshieldvictim) && grenade.riotshieldvictim riotshield::riotshield_hasweapon();

    if(var_2769371b99dc7ac7) {
      roundspawnorigin = grenade.riotshieldvictim gettagorigin("j_spine4");
    } else {
      velocityvec += anglesToForward(var_cb3a743c62872d8a) * getdvarint(@ "hash_8766c486f2519ffb", 300);

      if(grenade.var_ae56ff01670735f) {
        velocityvec += anglestoup(var_cb3a743c62872d8a) * getdvarint(@ "hash_6bffd30022e9bcab", 0) * -1;
      }

      velocityvec += function_36cd00eb5990c564();
    }

    weapon_object = namespace_de7b719e85d98dcc::function_59f0aef415632a71(grenade, "explosiveRoundWeapon") ?? weapon_utility::function_d2c8356dc369d9ce(bunkerbuster_params.var_2ca870b6ee00a233);
    grenade.explodingent = weapon::_launchgrenade(weapon_object, roundspawnorigin, velocityvec, 100, 1);
    grenade.explodingent.weapon_object = weapon_object;
    weapons::grenadeinitialize(grenade.explodingent, grenade.explodingent.weapon_object);
    grenade.explodingent namespace_9d8e359c3b1041e5::function_9b4fb0a03905926d(grenade.explodingent, &function_d34c517263178c70, undefined, undefined);
    grenade.explodingent.glgrenadeparent = grenade.glgrenadeparent;
    grenade.explodingent.angles = var_cb3a743c62872d8a;
    grenade.explodingent setscriptablepartstate(#"shoot", #"shoot", 0);
    grenade setscriptablepartstate(#"effects", #"shoot", 0);
    grenade.explodingent.var_cad106e30bb98d88 = 1;
    grenade.explodingent.var_d5fcc3251e658c29 = grenade.var_d5fcc3251e658c29;
    grenade.explodingent setscriptablepartstate(#"danger-icon", #"on", 0);

    if(isDefined(grenade.effectsent)) {
      grenade.effectsent setscriptablepartstate(#"danger-icon", #"off", 0);
    }

    if(isDefined(grenade.killcament)) {
      grenade.explodingent.killcament = grenade.killcament;
    }

    if(var_2769371b99dc7ac7) {
      weapons::grenadestuckto(grenade.explodingent, grenade.riotshieldvictim, 1);
    }

    grenade.explodingent.angles = var_cb3a743c62872d8a;
    grenade.explodingent setscriptablepartstate(#"shoot", #"shoot", 0);
    grenade setscriptablepartstate(#"effects", #"shoot", 0);
    bursttime = equipment_utility::function_ba332b3b54d2a9c4(weapref, #"hash_53efc09cf6ee129e");
    grenade.explodingent utility::waittill_any_timeout(bursttime, "missile_stuck");

    if(isDefined(grenade.explodingent)) {
      grenade.explodingent setscriptablepartstate(#"shoot", #"explode", 0);
    }
  } else {
    grenade setscriptablepartstate(#"effects", #"explode_drill_fail", 0);
  }

  wait 0.1;

  if(isDefined(grenade.explodingent)) {
    grenade.explodingent.detonated = 1;
    grenade.explodingent detonate();

    if(isDefined(grenade.glgrenadeparent)) {
      self.var_41d1470f095bbfc8 = grenade.glgrenadeparent;
      thread clearlastusedgl();
    }
  }

  grenade thread destroy(0, grenadestate == "dig_success" ? 1 : 0);
}

function private function_778348405760767f(grenade) {
  stuckto = grenade.stuckto;

  if(stuckto.classname == "script_vehicle") {
    function_614ada8c91bb9dfb(grenade, stuckto);
    return;
  }

  if(isPlayer(stuckto) || isagent(stuckto)) {
    function_10fefe0472ada352(grenade, stuckto);
  }
}

function private function_36cd00eb5990c564() {
  returnvec = (0, 0, 0);
  movingplatform = self getmovingplatformparent();

  if(isDefined(movingplatform)) {
    velvec = movingplatform.velocity;

    if(!isDefined(velvec) && movingplatform vehicle::is_vehicle()) {
      velvec = movingplatform vehicle_getvelocity();
    }

    if(isDefined(velvec)) {
      returnvec += velvec;
    }
  }

  return returnvec;
}

function private function_614ada8c91bb9dfb(grenade, vehicle) {
  if(isDefined(vehicle)) {
    grenade.effectsent setscriptablepartstate(#"thermal_lance", #"neutral", 0);
    weapon_utility::function_83acd124c7845a3e(vehicle, self.team);
    var_8d125612181e965 = vehicle.health / vehicle.maxhealth;

    if(!vehicle::function_977daeae4e2f0e30(vehicle, self.team) && vehicle::has_data(vehicle vehicle::get_ref()) && vehicle vehicle_damage::get_state() == "heavy") {
      if(isDefined(vehicle_damage::get_data(vehicle vehicle::get_ref()))) {
        vehicleweaponname = vehicle_damage::get_weapon_string(vehicle vehicle::get_ref());

        if(isDefined(vehicleweaponname)) {
          damagedata = spawnStruct();
          damagedata.inflictor = vehicle;
          damagedata.objweapon = makeweapon(vehicleweaponname);
          damagedata.meansofdeath = "MOD_EXPLOSIVE";
          damagedata.attacker = grenade.owner;
          damagedata.objweapon = makeweapon(vehicleweaponname);
          exitdata = {
            #nocorpse: 1
          };
          vehicle vehicle_occupancy::kill_occupants(vehicle, damagedata, exitdata);
        }
      }
    }
  }

  grenade setscriptablepartstate(#"effects", #"explode_vehicle", 0);
}

function private function_10fefe0472ada352(grenade, player) {
  if(isdismembermentenabled() || isagent(player)) {
    grenade setscriptablepartstate(#"effects", #"explode-player-stuck", 0);
    return;
  }

  grenade setscriptablepartstate(#"effects", #"explode_drill_fail", 0);
}

function private function_19b3ce2d987a8568() {
  level endon(#"game_ended");
  self endon(#"explode");
  self.owner utility::waittill_any("disconnect", "joined_team", "joined_spectators");
  thread destroy();
}

function private watchgameended() {
  self endon(#"death");
  level waittill(#"game_ended");

  if(isDefined(self)) {
    if(isDefined(self.effectsent)) {
      self.effectsent delete();
    }

    self delete();
  }
}

function private function_6e7ca2abbe1dd0e6() {
  level endon(#"start_game_ended");
  self endon(#"death");
  self endon(#"explode");
  var_2048085c1ad8861 = 30;
  var_5cbee90934d28905 = var_2048085c1ad8861 * var_2048085c1ad8861;
  var_aa7e5239d0e0fd3c = 150;

  while(true) {
    foreach(player in level.players) {
      if(distance2dsquared(self.origin, player.origin) < var_5cbee90934d28905 && abs(self.origin[2] - player.origin[2]) <= var_aa7e5239d0e0fd3c / 2 && vectordot(vectorNormalize(player.origin - self.origin), anglestoup(self.angles)) > 0) {
        player dodamage(1, self.origin, self, self.owner, "MOD_TRIGGER_HURT", self.weapon_object, "none", undefined, 65536);
      }
    }

    wait 0.1;
  }
}

function destroy(immediate, var_f5bca36ff7f71085) {
  level endon(#"game_ended");
  self endon(#"death");
  self notify(#"explode");

  if(!isDefined(self) || self.exploding) {
    return;
  }

  self.exploding = 1;

  if(var_f5bca36ff7f71085) {
    var_135139249ff54607 = getdvarfloat(@ "hash_a72d28a8eef62114", 0.5);
    wait var_135139249ff54607;
  } else {
    function_d56c373baa0a05d7();
    self detonate();
    return;
  }

  self setscriptablepartstate(#"effects", #"destroy", 0);

  if(!immediate) {
    wait 0.25;
  }

  function_d56c373baa0a05d7();
  self delete();
}

function function_f6c868afcd1a3a23() {
  thread destroy();
}

function private monitordeath() {
  level endon(#"game_ended");
  self endon(#"explode");
  self waittill(#"death");
  function_d56c373baa0a05d7();
}

function private function_d56c373baa0a05d7() {
  if(self.killcament) {
    self.killcament delete();
  }

  if(isDefined(self.effectsent)) {
    bundle = equipment_mp::getequipmentbundlefromweaponname(self.weapon_object.basenamehash);

    if(bundle.var_25b1481ad53e4316 > 0) {
      self.effectsent thread function_e2b30cceb2ada19f(bundle.var_25b1481ad53e4316);
    } else {
      self.effectsent delete();
    }
  }

  if(isDefined(self.staticlink)) {
    self.staticlink delete();
  }
}

function private function_e2b30cceb2ada19f(delay) {
  level endon(#"game_ended");
  wait delay;
  self delete();
}

function on_player_damaged(data) {
  grenade = data.inflictor;
  victim = data.victim;

  if(data.meansofdeath == "MOD_IMPACT" && data.hitloc == "shield") {
    grenade.riotshieldhit = 1;

    if(isDefined(victim)) {
      grenade.riotshieldvictim = victim;
    }
  }
}

function private function_d164551305416c10(glgrenade, stuckdata) {
  self endon(#"hash_aa0f957df202266c");
  glgrenade waittill(#"hash_c167e145cfc24a47", var_e36555dded012686);
  stuckdata.var_4ca36b89aa230d40 = var_e36555dded012686;
}

function private function_324e7a0b031494fd(glgrenade, stuckdata) {
  self endon(#"hash_aa0f957df202266c");
  glgrenade waittill(#"missile_water_impact");
  stuckdata.isunderwater = 1;
}

function private function_ce90360a1ed974ba() {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");
  self waittill(#"hash_3d838154ca19d458");

  if(self islinked()) {
    self unlink();
  }
}

function private function_299398447facbe9a(stuckto) {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");

  while(isDefined(stuckto)) {
    waitframe();
  }

  self notify(#"hash_3d838154ca19d458");
}

function private function_b03adef181897f38() {
  level endon(#"game_ended");
  self endon(#"explode");
  self endon(#"death");

  if(isDefined(self.stuckdata) && isDefined(self.stuckdata.var_4ca36b89aa230d40) && self.stuckdata.var_4ca36b89aa230d40 scriptableisdoor()) {
    var_5e216732175e8f7d = self.stuckdata.var_4ca36b89aa230d40 scriptabledoorangle();

    while(true) {
      wait 0.1;

      if(!isDefined(self.stuckdata.var_4ca36b89aa230d40)) {
        break;
      }

      doordegrees = self.stuckdata.var_4ca36b89aa230d40 scriptabledoorangle();

      if(doordegrees != var_5e216732175e8f7d) {
        break;
      }
    }

    self notify(#"hash_3d838154ca19d458");
  }
}

function private shouldlink(stuckto, stuckpart) {
  if(stuckto.code_classname == "scriptable") {
    return false;
  }

  if(stuckto.targetname == "dropped_weapon") {
    return false;
  }

  return true;
}

function private clearlastusedgl() {
  self notify(#"hash_cc52e6a5ff61ac0d");
  self endon(#"hash_cc52e6a5ff61ac0d");
  self endon(#"disconnect");
  wait 1;
  self.var_41d1470f095bbfc8 = undefined;
}

function function_16c6341e20bf2906(weapon) {
  return weapon.var_5e3a1c87edc1edd5 == #"bunkerbuster";
}

function isbunkerbustergl(weapon) {
  return weapon.var_5e3a1c87edc1edd5 == #"hash_3810fdcd95233bd1";
}