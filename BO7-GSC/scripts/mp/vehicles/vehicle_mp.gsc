/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\vehicle_mp.gsc
**********************************************/

#using script_33e3590e7eb028f3;
#using scripts\mp\br\gametypes\br_armory_kiosk.gsc;
#using scripts\mp\common\equipment\trophy_system.gsc;
#using script_5560f3066718e34c;
#using script_70843a09189799b6;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_ai;
#using scripts\common\vehicle_damage;
#using scripts\mp\gameobjects;
#using scripts\mp\outofbounds;
#using scripts\mp\vehicles\damage;
#using scripts\mp\vehicles\light_tank_mp;
#using scripts\mp\vehicles\vehicle_compass_mp;
#using scripts\mp\vehicles\vehicle_damage_mp;
#using scripts\mp\vehicles\vehicle_mines_mp;
#using scripts\mp\vehicles\vehicle_occupancy_mp;
#using scripts\mp\vehicles\vehicle_oob_mp;
#using scripts\mp\vehicles\vehicle_spawn_mp;

#namespace vehicle_mp;

function vehicle_mp_init() {
  callback::add(#"vehicle_create", &vehicle_mp_create);
  utility::registersharedfunc(#"vehicle", #"deletenextframe", &vehicle_mp_deletenextframe);
  utility::registersharedfunc(#"vehicle", #"deletenextframelate", &vehicle_mp_deletenextframelate);
  utility::registersharedfunc(#"vehicle", #"hash_bbcf6b28172f620", &gameobjects::createhintobject);
  callback::add(#"vehicle_occupancy_init", &vehicle_occupancy_mp::vehicle_occupancy_mp_init);
  utility::registersharedfunc(#"vehicle_mines", #"init", &vehicle_mines_mp::vehicle_mines_mp_init);
  utility::registersharedfunc(#"vehicle_spawn", #"init", &vehicle_spawn_mp::vehicle_spawn_mp_init);
  utility::registersharedfunc(#"vehicle_compass", #"init", &vehicle_compass_mp::vehicle_compass_mp_init);
  utility::registersharedfunc(#"vehicle_damage", #"init", &vehicle_damage_mp::vehicle_damage_mp_init);
  utility::registersharedfunc(#"vehicle_upgrade", #"init", &br_armory_kiosk::_runpurchasemenu);
  utility::registersharedfunc(#"hash_3b0f956c77c81972", #"init", &trophy_system::trophy_watchprotection);
  utility::registersharedfunc(#"hash_37a09a3f61fad325", #"init", &trophy_system::function_3ef7d9b33d884442);
  utility::registersharedfunc(#"hash_8fbc7580ee7f4ca9", #"init", &trophy_system::trophy_createexplosion);
  utility::registersharedfunc(#"hash_5af790a704e01be7", #"init", &trophy_system::trophy_explode);
  utility::registersharedfunc(#"vehicle", #"hack", &namespace_7482da0ef97c9b6::function_7482da0ef97c9b6);
  utility::registersharedfunc(%"hash_511d52fb0fdd07c7", #"init", &light_tank_mp::light_tank_mp_init);
  damage::init();
  vehicle_oob_mp::vehicle_oob_mp_init();

  function_9ad5779da431ddb9();
}

function fastrope_anim(model, animation, flag) {
  model dontinterpolate();
  model scriptmodelclearanim();
  model scriptmodelplayanimdeltamotionfrompos(getanimname(animation), model.origin, model.angles, flag);
}

#using_animtree("mp_vehicles_always_loaded");

function vehicle_anim(vehicle, animation) {
  vehicle endon(#"death");

  if(isDefined(vehicle)) {
    if(vehicle vehicle_ai::has_anim_intro()) {
      if(!vehicle.var_cb77d7510de9ffc9) {
        vehicle.var_cb77d7510de9ffc9 = 1;
        vehicle vehicle_cleardrivingstate();
        vehicle vehphys_forcekeyframedmotion();
        vehicle animScripted("placeholder", vehicle.scenenode.origin, vehicle.scenenode.angles, animation);
        wait vehicle vehicle_ai::function_e88eb42ddd02765b();
        vehicle stopanimScripted();
        vehicle function_d2b8ee2e1275daaf(0);
        vehicle vehphys_setdefaultmotion();
        vehicle cleargoalyaw();
        vehicle.var_cb77d7510de9ffc9 = undefined;
      }

      return;
    }

    if(getdvarint(@ "hash_fd91e28597d37f91", 1) == 1) {
      vehicle function_ae42635bd61384d0(1);
    }

    if(getdvarint(@ "hash_8c25d25dcf77c272", 1) == 1) {
      vehicle animScripted("placeholder", vehicle.origin, vehicle.angles, %iw9_veh_blank_5_seconds);
    }

    vehicle vehicleplayanim(animation, 0);
  }
}

function vehicle_mp_create(params) {
  vehicle = params.vehicle;
  vehicle.maxhealth = vehicle_damage::get_max_health(vehicle);
  vehicle.health = vehicle.maxhealth;
  outofbounds::registerentforoob(vehicle, "vehicle");
  vehicle enableplayermarks(#"killstreak");
  vehicle_occupancy_mp::vehicle_occupancy_mp_updatemarkfilter(vehicle);
}

function vehicle_mp_deletenextframe(vehicle) {
  outofbounds::clearoob(vehicle, 1);
  weapon_utility::clearlockedon(vehicle);
  vehicle namespace_7482da0ef97c9b6::clear();
}

function vehicle_mp_deletenextframelate(vehicle) {}

function function_a37d52efb9e9115a(vehicle) {
  if(!(isDefined(vehicle) && isDefined(vehicle vehicle::get_ref()))) {
    return 0;
  }

  switch (vehicle vehicle::get_ref()) {
    case % "hash_38f9469ea4893813":
    case % "hash_3dff816eedc0901c":
    case % "hash_79bb1c850aa99b89":
    case % "hash_7ad965933c54dd53":
      return 1;
    default:
      return 0;
  }
}

function function_9ad5779da431ddb9() {
  if(getdvarint(@ "nodebug", 0) >= 1) {
    return;
  }

  thread function_db1342d990f1c2df();
}

function function_db1342d990f1c2df() {
  while(true) {
    if(getdvarint(@ "hash_f29bd33b293b2675", 0) != 0) {
      function_4e38fa93d3b4e836();
    }

    wait level.framedurationseconds;
  }
}

function function_4e38fa93d3b4e836() {
  vehicles = getEntArray("<dev string:x24>", #classname);

  foreach(vehicle in vehicles) {
    point = vehicle.origin;
    point += anglesToForward(vehicle.angles) * getdvarint(@ "hash_a765ffa626d484ef", 0);
    point += anglestoright(vehicle.angles) * getdvarint(@ "hash_46a8210687b62330", 0);
    point += anglestoup(vehicle.angles) * getdvarint(@ "hash_29007f0daffa3caf", 0);
    thread debug_utility::drawsphere(point, 2, level.framedurationseconds, (1, 1, 1));
  }
}

# /