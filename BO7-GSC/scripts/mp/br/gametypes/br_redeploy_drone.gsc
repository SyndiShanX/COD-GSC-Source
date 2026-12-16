/*********************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_redeploy_drone.gsc
*********************************************************/

#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\structspawnconfig.gsc;
#using script_4a3480d2e0833b9b;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\mp\br\gametypes\br_gametypes.gsc;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using script_df8c162c8d4de02;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\scriptable;
#using scripts\common\throttle;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;
#using scripts\mp\damagefeedback;
#using scripts\mp\emp_debuff;
#using scripts\mp\flags;
#using scripts\mp\parachute;
#using scripts\mp\weapons;

#namespace namespace_ca685a693c94e0ac;

function autoexec main() {
  level thread function_ed6b67ba86cf1f74();
}

function function_ed6b67ba86cf1f74() {
  waitframe();

  if(!getdvarint(@ "redeploy_ascenders_enabled", 0)) {
    return;
  }

  if(level.gametype == "ob" || level.gametype == "ob_pvp") {
    return;
  }

  if(isDefined(level.var_6c903c6228695991) && !level.var_6c903c6228695991) {
    return;
  }

  init();
}

function init() {
  level thread debug_init();

  function_3d109d207b3bed3c();
  initvariables();

  if(level.var_cbf6d7a94b0fdd62.var_9ebe4eb7ada19a41) {
    structspawnconfig::function_7418a260adaec05("redeploy_drone", &function_e2f8d56220cffff5);
    structspawnconfig::function_8c0a09968efe9138("redeploy_drone", &spawn_redeploy_drone_single);
  }

  if(level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de) {
    utility::registersharedfunc(#"redeploy_drone", #"redeploy_drone_repopulation_watcher", &redeploy_drone_repopulation_watcher);
  }

  level thread redeploy_drone_spawn_manager();
}

function function_3d109d207b3bed3c() {
  if(level.var_f54b241031186114) {
    return;
  }

  level.var_f54b241031186114 = 1;
  scriptable::scriptable_adddamagedcallback(&scriptable_redeploy_drone_damaged);
  scriptable::scriptable_addusedcallbackbypart("redeploy_drone_interact", &function_d3b7bea5de5c72);
  audio_utility::snd_transient_load("eqp_redeploy_drone");
  utility::registersharedfunc(#"redeploy_drone", #"hash_aa2d1ec9c68abedf", &precision_airstrike_death);
  utility::registersharedfunc(#"redeploy_drone", #"get_closest_redeploy_drone", &get_closest_redeploy_drone);
  utility::registersharedfunc(#"redeploy_drone", #"hash_d49bf9dc6525ee12", &dropbag_collision_watcher);
  utility::registersharedfunc(#"redeploy_drone", #"redeploy_drone_destroyed", &redeploy_drone_destroyed);
  utility::registersharedfunc(%"hash_49602cb7beee6fba", #"handleworldcollision", &function_ae129ad897a2887c);
  utility::registersharedfunc(%"hash_1dd941f8f4026e3", #"handleworldcollision", &function_ae129ad897a2887c);
  utility::registersharedfunc(%"hash_873d4f44f8688af", #"handleworldcollision", &function_ae129ad897a2887c);
  utility::registersharedfunc(%"hash_75f332a3f5f94027", #"handleworldcollision", &function_ae129ad897a2887c);
  utility::registersharedfunc(%"hash_200f29150357b3c6", #"handleworldcollision", &function_ae129ad897a2887c);
  level.var_c7c34c7053a29846 = getdvarint(@ "hash_c977b0effe861ab8", 0);
}

#using_animtree("scriptables");

function initvariables() {
  level.var_cbf6d7a94b0fdd62 = spawnStruct();
  level.var_cbf6d7a94b0fdd62.i_count = getdvarint(@ "scr_redeploy_drone_count", 4);
  level.var_cbf6d7a94b0fdd62.i_health = getdvarint(@ "scr_redeploy_drone_health", 270);
  level.var_cbf6d7a94b0fdd62.var_752a2de7a9a8ec9d = getdvarint(@ "hash_fc06cf8b2e6ff7c8", 100);
  level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688 = getdvarint(@ "hash_4d3f3ddcf9c9ae8f", 2000);
  level.var_cbf6d7a94b0fdd62.var_1d3ef429548083ec = getdvarint(@ "hash_2044315c6a32e0cf", 512);
  level.var_cbf6d7a94b0fdd62.var_e287bb6858da1470 = getdvarint(@ "hash_3d4c3c323e772733", 60);
  level.var_cbf6d7a94b0fdd62.var_e264b16858b3b6ba = getdvarint(@ "hash_3d7052323e9fd24d", 165);
  level.var_cbf6d7a94b0fdd62.var_563ff6d850570b0 = getdvarint(@ "hash_59ab4e81308f5bfb", 42);
  level.var_cbf6d7a94b0fdd62.var_93c50a30cdabecab = getdvarint(@ "scr_redeploy_drone_despawn_index", 3);
  level.var_cbf6d7a94b0fdd62.var_9e437065f024b3dd = getdvarfloat(@ "hash_590a91e3623c94d", 4);
  level.var_cbf6d7a94b0fdd62.var_b250d13e6f70f782 = getdvarfloat(@ "hash_54123d8a1fcc2b5e", -999);
  level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de = getdvarint(@ "hash_fea84386244345fd", 0);
  level.var_cbf6d7a94b0fdd62.var_282669dff723ff8 = getdvarint(@ "hash_3cd8f7500c4cffcb", 30);
  level.var_cbf6d7a94b0fdd62.var_c91738a31073297d = getdvarint(@ "hash_7a6046af43f645a", 10);
  level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317 = getdvarint(@ "hash_67144a280e505eb0", 10);
  level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c = getdvarint(@ "hash_e0052f554fb1d69", 50);
  level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118 = getdvarint(@ "hash_10bf220a92e29309", 1);
  level.var_cbf6d7a94b0fdd62.var_531c104023c0b6c7 = getdvarfloat(@ "hash_f5fd01a154a295b7", 120);
  level.var_cbf6d7a94b0fdd62.var_9ebe4eb7ada19a41 = getdvarint(@ "scr_ssc_use_redeploy_drone", 1) && getdvarint(@ "scr_ssc_enabled", 1);
  var_e304f85506f34c20 = getdvarint(@ "hash_9bd3724f70106775", 9000);
  level.var_cbf6d7a94b0fdd62.var_2e5a2c13083fe991 = squared(var_e304f85506f34c20);
  var_8318ed3598692919 = getdvarint(@ "hash_59c137234dad4ad6", 7000);
  level.var_cbf6d7a94b0fdd62.var_10fed330f6746fa6 = squared(var_8318ed3598692919);
  level.var_cbf6d7a94b0fdd62.var_12bfa36b3396fee1 = getmatchrulesdata("commonOption", "parachuteOverheadWarningRadius");
  level.var_cbf6d7a94b0fdd62.var_bb39751f42ca73bc = getmatchrulesdata("commonOption", "parachuteOverheadWarningHeight");
  level.var_cbf6d7a94b0fdd62.var_7a0ef63e9d1bf5cb = getmatchrulesdata("commonOption", "parachuteOverheadWarningTimeoutMs");
  level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba = [];
  level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba["veh9_mil_air_drone_redeploy_relocate"] = getanimlength(%veh9_mil_air_drone_redeploy_extend_hook_01_alt);
  level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba["veh9_mil_air_drone_redeploy_relocate_extended"] = getanimlength(%veh9_mil_air_drone_redeploy_extend_hook_02);
  level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba["veh9_mil_air_drone_redeploy_relocate_short"] = getanimlength(%veh9_mil_air_drone_redeploy_extend_hook_short_alt);
  level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba["veh9_mil_air_drone_redeploy_relocate_very_short"] = getanimlength(%veh9_mil_air_drone_redeploy_extend_hook_very_short_alt);
  level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2 = [];
  level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2["veh9_mil_air_drone_redeploy_relocate"] = getanimlength(%veh9_mil_air_drone_redeploy_retract_hook_01_alt);
  level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2["veh9_mil_air_drone_redeploy_relocate_extended"] = getanimlength(%veh9_mil_air_drone_redeploy_retract_hook_02);
  level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2["veh9_mil_air_drone_redeploy_relocate_short"] = getanimlength(%veh9_mil_air_drone_redeploy_retract_hook_short_alt);
  level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2["veh9_mil_air_drone_redeploy_relocate_very_short"] = getanimlength(%veh9_mil_air_drone_redeploy_retract_hook_very_short_alt);
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd = function_e2f8d56220cffff5(undefined);
  level.var_cbf6d7a94b0fdd62.var_2bfdfa4dca37bac4 = level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd;
  level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11 = level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd;

  if(isDefined(level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd)) {
    foreach(redeploy_drone in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      if(isDefined(redeploy_drone)) {
        redeploy_drone.var_1c57fa0c3418118a = 1;
      }
    }
  }

  level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138 = 1;

  if(isDefined(level.br_level) && isDefined(level.br_level.c130_speedoverride)) {
    level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138 = level.br_level.c130_speedoverride / 3044;
  }

  level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862 = [];
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = [];
  level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38 = [];
  level.redeploy_drone_relocate_throttle = throttle::throttle_initialize("redeployDroneRelocate", 1, level.framedurationseconds);
}

function function_e2f8d56220cffff5(structname) {
  return getentitylessscriptablearray("scriptable_scriptable_redeploy_drone", "classname");
}

function redeploy_drone_spawn_manager() {
  waitframe();
  spawn_redeploy_drones();

  while(!isDefined(level.br_ac130)) {
    wait 0.05;
  }

  level notify(#"hash_e46ab5639fea6378");
  level thread respawn_redeploy_drones();
  level thread function_60305ffbf133cfd3();
}

function spawn_redeploy_drones() {
  if(!level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11.size) {
    return;
  }

  function_713e11f8f6f563e8();

  if(!level.var_cbf6d7a94b0fdd62.var_9ebe4eb7ada19a41) {
    function_e6a3b10a4a325792();

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11) {
      scriptable thread spawn_redeploy_drone();
    }
  }

  for(i = 0; i < level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11.size; i++) {
    if(level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11[i] getscriptablepartstate("redeploy_drone") != "available") {
      level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11 = arrayremove(level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11, level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11[i]);
      i--;
    }
  }
}

function spawn_redeploy_drone_single(structname, dronestruct) {
  dronestruct thread spawn_redeploy_drone();
  size = level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11.size;
  level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11[size] = dronestruct;
  return dronestruct;
}

function spawn_redeploy_drone() {
  function_a3fd9eb43538a8fc();
  self setscriptablepartstate("redeploy_drone_sfx", "engine_idle_sfx");
  health_init();
  weapons::function_ef0cb557b1a93af9(self);
  flags::gameflagwait("infil_animatic_complete");
  thread function_1903b4a3be0118f1();
}

function redeploy_drone_emp(data) {
  replace = 0;

  if(!self.var_c38f24869857eab4 && level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de) {
    level thread redeploy_drone_repopulation_watcher(self);
  } else if(!self.var_f392d786d4155431 && level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118) {
    replace = 1;
    level thread function_8dd2309a67900f1f(self);
  }

  vehicleowner = undefined;

  if(isDefined(data.attacker) && isDefined(data.attacker.owner)) {
    vehicleowner = data.attacker.owner;
  }

  if(isDefined(vehicleowner)) {
    redeploy_drone_destroyed(vehicleowner, self.model, undefined, replace);
    return;
  }

  redeploy_drone_destroyed(data.attacker, self.model, undefined, replace);
}

function function_655132aeb9577cc6(data) {
  if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, self)) {
    level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, self);
  }

  if(self.var_e5a67720c08014f8.var_1c57fa0c3418118a) {
    if(!self.var_c38f24869857eab4 && level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de) {
      level thread redeploy_drone_repopulation_watcher(self.var_e5a67720c08014f8);
    } else if(!self.var_f392d786d4155431 && level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118) {
      level thread function_8dd2309a67900f1f(self.var_e5a67720c08014f8);
    }

    self.var_e5a67720c08014f8.b_occupied = 0;
  }

  redeploy_drone_relocate_destroyed(data.attacker, self.model);
}

function respawn_redeploy_drones() {
  level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862 = function_5713d46873b29625(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862);
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = function_5713d46873b29625(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b);

  for(i = 0; i < level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862.size; i++) {
    drone = level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862[i];
    level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862 = arrayremove(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862, drone);

    if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
      level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
    }

    drone delete();
    i--;
  }

  level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862 = undefined;

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable function_ea16207935a98bf0();

    scriptable function_a8470b55ba93350();
  }

  if(!level.var_cbf6d7a94b0fdd62.var_9ebe4eb7ada19a41 && br_gametypes::isfeatureenabled(#"circleearlystart")) {
    function_e6a3b10a4a325792();
  }

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11) {
    if(getdvarint(@ "hash_8cc1035ee7514c26", 0)) {
      scriptable thread redeploy_drone_infil();
      continue;
    }

    scriptable thread spawn_redeploy_drone();
  }
}

function function_e6a3b10a4a325792() {
  redeploy_spawns = arrayrandomize(level.var_cbf6d7a94b0fdd62.var_2bfdfa4dca37bac4);
  var_987b7ab78b302cb0 = flags::gameflag("prematch_done");
  level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11 = [];
  i_spawned = 0;

  foreach(scriptable in redeploy_spawns) {
    if(isDefined(scriptable.script_noteworthy) && scriptable.script_noteworthy != "redeploy_drone_spawn") {
      continue;
    }

    if(i_spawned >= level.var_cbf6d7a94b0fdd62.i_count) {
      scriptable thread function_40b374f871ce7b65();

      continue;
    }

    if(var_987b7ab78b302cb0 && scriptable function_775def086b6a46c8()) {
      scriptable thread function_40b374f871ce7b65();

      continue;
    }

    b_valid_spawn = 1;

    foreach(other in redeploy_spawns) {
      if(!arraycontains(level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11, other)) {
        continue;
      }

      if(distance2dsquared(scriptable.origin, other.origin) > level.var_cbf6d7a94b0fdd62.var_2e5a2c13083fe991) {
        continue;
      }

      b_valid_spawn = 0;

      scriptable thread function_40b374f871ce7b65();

      break;
    }

    if(b_valid_spawn) {
      level.var_cbf6d7a94b0fdd62.var_531f28cf3d055c11[i_spawned] = scriptable;
      i_spawned++;
    }
  }
}

function function_d2571bfea20527f5() {
  minx = level.mapcorners[0].origin[0];
  maxx = level.mapcorners[1].origin[0];
  miny = level.mapcorners[1].origin[1];
  maxy = level.mapcorners[0].origin[1];
  var_dcb7210a96d1a0fb = anglesToForward(level.br_ac130.angles) * -1;
  t_left = (minx - self.origin[0]) / var_dcb7210a96d1a0fb[0];
  t_right = (maxx - self.origin[0]) / var_dcb7210a96d1a0fb[0];
  t_top = (miny - self.origin[1]) / var_dcb7210a96d1a0fb[1];
  t_bottom = (maxy - self.origin[1]) / var_dcb7210a96d1a0fb[1];
  t = -1;

  if(t_left > 0 && (t < 0 || t_left < t)) {
    t = t_left;
  }

  if(t_right > 0 && (t < 0 || t_right < t)) {
    t = t_right;
  }

  if(t_top > 0 && (t < 0 || t_top < t)) {
    t = t_top;
  }

  if(t_bottom > 0 && (t < 0 || t_bottom < t)) {
    t = t_bottom;
  }

  if(t >= 0) {
    t += distance2d(self.origin, level.br_ac130.origin);
    spawnx = self.origin[0] + t * var_dcb7210a96d1a0fb[0];
    spawny = self.origin[1] + t * var_dcb7210a96d1a0fb[1];
    planeheight = level.br_ac130.origin[2];
    return (spawnx, spawny, planeheight);
  }
}

function redeploy_drone_infil() {
  flags::gameflagwait("infil_animatic_complete");
  v_spawn = function_d2571bfea20527f5();

  if(!isDefined(v_spawn)) {
    var_999d2f0daa335631 = vectordot(anglestoright(level.br_ac130.angles), vectorNormalize(self.origin - level.br_ac130.origin));
    v_spawn = level.br_ac130.origin + anglesToForward(level.br_ac130.angles) * -1 * (distance(level.br_ac130.origin, self.origin) - 40000) + anglestoright(level.br_ac130.angles) * 15000 * var_999d2f0daa335631;
  }

  var_59a9f6269998cd9a = 100;
  var_59cce02699bee4f0 = parachute::getc130height() - 4000;
  var_59a9ec269998b79c = var_59a9f6269998cd9a + var_59cce02699bee4f0 / 2;
  var_5b5fb127b73a395b = (var_59cce02699bee4f0 - var_59a9f6269998cd9a) / 2;
  var_d90c62a13a1d87e6 = vectordot(anglesToForward(level.br_ac130.angles), vectorNormalize(v_spawn - level.br_ac130.origin));
  var_c3244d92e5463645 = var_59a9ec269998b79c + var_5b5fb127b73a395b * var_d90c62a13a1d87e6;
  v_spawn += (0, 0, -1 * var_c3244d92e5463645);
  drone = spawn("script_model", v_spawn);
  drone setModel("veh9_mil_air_drone_redeploy_relocate");
  drone.angles = vectortoangles(self.origin - drone.origin);
  var_197c61b16b417511 = level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c * 5 * level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138;
  drone.speed = var_197c61b16b417511;
  drone.health = level.var_cbf6d7a94b0fdd62.i_health;
  drone.type = self.type;
  drone setCanDamage(1);
  drone forcenetfieldhighlod(1);
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b[level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b.size] = drone;

  if(level.var_c7c34c7053a29846) {
    drone emp_debuff::set_apply_emp_callback(&function_655132aeb9577cc6);
    drone.var_5b3dbacfeda0fd01 = &function_655132aeb9577cc6;
  }

  if(getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    debug::sphere(drone, 25, (1, 0, 0), undefined, "<dev string:x24>", "<dev string:x4c>");
    debug::draw_angles(drone, undefined, 150, undefined, "<dev string:x24>", "<dev string:x4c>");
  }

  movementparameters = function_4932b017680a36b1();
  movementparameters.var_5276c775964358a6 = 0;
  movementparameters.var_2aa2badb3451a78c = var_197c61b16b417511;
  movementparameters.var_551db378f3d8f9d9 = var_197c61b16b417511 * 20 * level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138;
  movementparameters.var_97160ac0ed09c3bb = 0.05 / level.var_cbf6d7a94b0fdd62.var_251b2c6b71a01138;
  drone thread function_f8019c12697fcf50(self, movementparameters);
  drone thread function_76cb6eb6a9700637(self, movementparameters);
  drone thread redeploy_drone_sfx_watcher(undefined, self, movementparameters);

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    if(drone.health <= 0) {
      if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
        level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
      }

      return;
    }

    wait 0.05;
  }

  drone cable_deploy();

  if(!isalive(drone)) {
    if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
      level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
    }

    return;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  self.health = drone.health;

  if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
    level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
  }

  drone delete();
  function_a3fd9eb43538a8fc();
  thread function_1903b4a3be0118f1();
}

function function_713e11f8f6f563e8() {
  collisioncontents = physics_createcontents(["physicscontents_aiclip", "physicscontents_water"]);

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    trace = trace::ray_trace(scriptable.origin, scriptable.origin + (0, 0, -3000), undefined, collisioncontents, 1, 1, 0);
    scriptable.str_surftype = trace["surfacetype"];
    scriptable.var_bd4fec0091dedb5c = trace["position"];
  }

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_2bfdfa4dca37bac4) {
    trace = trace::ray_trace(scriptable.origin, scriptable.origin + (0, 0, -3000), undefined, collisioncontents, 1, 1, 0);
    scriptable.str_surftype = trace["surfacetype"];
    scriptable.var_bd4fec0091dedb5c = trace["position"];
  }
}

function function_a3fd9eb43538a8fc() {
  self setscriptablepartstate("redeploy_drone", "available");
  self.b_occupied = 1;
  self.b_used = 1;

  if(level.var_c7c34c7053a29846) {
    emp_debuff::set_apply_emp_callback(&redeploy_drone_emp);
    self.var_5b3dbacfeda0fd01 = &redeploy_drone_emp;
  }

  weapons::function_ef0cb557b1a93af9(self);

  function_65401ca948591d1e();

  if(!isDefined(self.var_bd4fec0091dedb5c)) {
    assertmsg("<dev string:x79>" + self.origin + "<dev string:x8b>");
    self.var_bd4fec0091dedb5c = self.origin - (0, 0, 2727);
  }

  thread function_d88d1783b7fba62d(self.var_bd4fec0091dedb5c, self.str_surftype);

  if(!arraycontains(level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38, self)) {
    level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38[level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38.size] = self;
  }
}

function function_d88d1783b7fba62d(var_2fd99ab22d937172, surfacetype) {
  var_340d0afa189f93e0 = spawnscriptable("scriptable_redeploy_drone_anchor_impact", var_2fd99ab22d937172);

  if(!isDefined(surfacetype)) {
    surfacetype = "surftype_dirt";
  }

  switch (surfacetype) {
    case #"hash_296fec58e16e327":
    case #"hash_588c5c47805606eb":
    case #"hash_5f33d5485b7f33ed":
    case #"hash_6dc36f3e31f59c8b":
      var_340d0afa189f93e0 setscriptablepartstate("redeploy_drone_anchor_impact", "impact_concrete");
      break;
    case #"hash_1f2e430eca34d788":
    case #"hash_5ff12d0a2c109d2c":
    case #"hash_d4e7d6c49368be7f":
      var_340d0afa189f93e0 setscriptablepartstate("redeploy_drone_anchor_impact", "impact_dirt");
      break;
    case #"hash_2fa4167540164873":
      var_340d0afa189f93e0 setscriptablepartstate("redeploy_drone_anchor_impact", "impact_metal");
      break;
    case #"hash_2dc2bd39328def65":
    case #"hash_3990683480267242":
      var_340d0afa189f93e0 setscriptablepartstate("redeploy_drone_anchor_impact", "impact_water");
      break;
  }

  wait 2;
  var_340d0afa189f93e0 freescriptable();
}

function function_7bcf0c5929770dbd() {
  level notify("redeploy_drone_kill_callout_" + self.origin);
  self setscriptablepartstate("redeploy_drone", "unavailable");
  self.b_occupied = 0;
  weapons::function_d5eafafe8f6a97bf(self);

  if(arraycontains(level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38, self)) {
    level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38 = arrayremove(level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38, self);
  }
}

function function_ea16207935a98bf0() {
  function_7bcf0c5929770dbd();

  function_21f17ba620ead39e();
}

function function_775def086b6a46c8() {
  if(!isbrgamemode()) {
    return false;
  }

  if(!level.br_prematchstarted) {
    return false;
  }

  return !br_circle_util::ispointindangercircle(self.origin);
}

function function_2d911c70cbf5caa8() {
  level endon(#"game_ended");
  level endon(#"hash_e46ab5639fea6378");
  self endon(#"hash_7b2e953caabf67d5");

  if(!isbrgamemode()) {
    return 0;
  }

  if(!level.br_prematchstarted) {
    return 0;
  }

  while(true) {
    if(!br_circle_util::ispointindangercircle(self.origin)) {
      self setscriptablepartstate("redeploy_drone", "unavailable");
      self notify(#"hash_a1c79183a6b5e91a");
      break;
    }

    wait 0.5;
  }
}

function cable_deploy() {
  self setscriptablepartstate("redeploy_drone_relocation_sfx", "deploy");
  thread deploy_icon();
  wait function_a0a77736a9d43739();
}

function function_a0a77736a9d43739() {
  var_f002302f831854cf = undefined;

  if(isDefined(self.model)) {
    var_f002302f831854cf = level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba[self.model];
  }

  var_f002302f831854cf = var_f002302f831854cf ?? level.var_cbf6d7a94b0fdd62.var_70f8f33c72450ba["veh9_mil_air_drone_redeploy_relocate"];
  return var_f002302f831854cf;
}

function deploy_icon() {
  deploy_icon = spawnscriptable("scriptable_redeploy_drone_deploy", self.origin);
  wait 0.8;
  deploy_icon freescriptable();
}

function cable_retract() {
  self setscriptablepartstate("redeploy_drone_relocation_sfx", "retract");
  wait function_b62ee9471ee0cd75() - 0.7;
  self setscriptablepartstate("redeploy_drone_cable_sfx", "retract_stop");
  wait 0.7;
}

function function_b62ee9471ee0cd75() {
  var_9733e32c5e633bdb = undefined;

  if(isDefined(self.model)) {
    var_9733e32c5e633bdb = level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2[self.model];
  }

  var_9733e32c5e633bdb = var_9733e32c5e633bdb ?? level.var_cbf6d7a94b0fdd62.var_f662574871be8bd2["veh9_mil_air_drone_redeploy_relocate"];
  return var_9733e32c5e633bdb;
}

function health_init() {
  if(getdvarint(@ "hash_bf9414a8359d7c0", 0)) {
    self.health = 1;
    self.maxhealth = 1;
    return;
  }

  self.health = level.var_cbf6d7a94b0fdd62.i_health;
  self.maxhealth = level.var_cbf6d7a94b0fdd62.i_health;
}

function scriptable_redeploy_drone_damaged(einflictor, eattacker, instance, idamage, idflags, smeansofdeath, objweapon, vdir, vpoint, modelindex, partname) {
  if(!isDefined(instance)) {
    return;
  }

  if(!instance.var_1c57fa0c3418118a) {
    return;
  }

  if(idamage < 2) {
    return;
  }

  if(vpoint[2] < instance.origin[2] - 100) {
    return;
  }

  if(isPlayer(eattacker)) {
    eattacker damagefeedback::updatehitmarker("standard", instance.health == 0, 0, 1, "hitequip");
  } else if(isPlayer(eattacker.owner)) {
    eattacker.owner damagefeedback::updatehitmarker("standard", instance.health == 0, 0, 1, "hitequip");
  }

  vehicleowner = undefined;

  if(eattacker.model == "veh8_mil_air_lbravo_mp_flyable" || eattacker.model == "veh8_mil_air_lbravo_mp_flyable_mg" || eattacker.model == "veh9_mil_air_heli_medium_vehphys_mp") {
    vehicleowner = eattacker.owner;
    level thread function_cbbeb2f71936b10e(eattacker, instance.origin);
  }

  if(smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_GRENADE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE") {
    idamage = int(idamage * level.var_cbf6d7a94b0fdd62.var_9e437065f024b3dd);
  }

  if(isDefined(einflictor) && einflictor.model == "ks_airstrike_target_br_ch3") {
    idamage = level.var_cbf6d7a94b0fdd62.var_4f3cd2a57aac6ea6;
  }

  instance.health -= idamage;

  if(isDefined(objweapon) && objweapon.basename == "toma_proj_mp") {
    instance.health = 0;
  }

  if(instance.health < level.var_cbf6d7a94b0fdd62.i_health * level.var_cbf6d7a94b0fdd62.var_b250d13e6f70f782) {
    instance setscriptablepartstate("redeploy_drone_damage_vfx", "enabled");
  }

  if(instance.health <= 0) {
    replace = 0;

    if(!instance.var_c38f24869857eab4 && level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de) {
      level thread redeploy_drone_repopulation_watcher(instance);
    } else if(!instance.var_f392d786d4155431 && level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118) {
      replace = 1;
      level thread function_8dd2309a67900f1f(instance);
    }

    if(isDefined(vehicleowner)) {
      instance redeploy_drone_destroyed(vehicleowner, einflictor.model, undefined, replace);
      return;
    }

    instance redeploy_drone_destroyed(eattacker, einflictor.model, undefined, replace);
  }
}

function redeploy_drone_destroyed(eattacker, modelname, var_ad3a06d177a39b09, replace) {
  if(replace) {
    self setscriptablepartstate("redeploy_drone", "destroyed");
  } else {
    self setscriptablepartstate("redeploy_drone", "unavailable");
  }

  self setscriptablepartstate("redeploy_drone_sfx", "disabled");
  weapons::function_d5eafafe8f6a97bf(self);

  function_a8470b55ba93350();

  self.b_occupied = 0;
  self notify(#"redeploy_drone_destroyed");

  if(modelname == "ks_airstrike_target_br_ch3" && isDefined(eattacker)) {
    eattacker.var_bf76d1814a73cd34++;
  }

  if(isDefined(eattacker)) {
    challenges::function_37e945722d6497f3(eattacker, "destroy_redeploy_drone", 1);
  }

  analytics_params = {
    #was_relocating: 0, #circle_index: level.br_circle.circleindex ?? -1, #pos: self.origin
  };
  level thread br_analytics::function_fef6725d302a8146(analytics_params);

  if(var_ad3a06d177a39b09) {
    redeploy_drone_explosion(eattacker);
    return;
  }

  thread function_4972205b8c562ca3(self.origin, self.angles, eattacker);
}

function function_4972205b8c562ca3(position, angles, eattacker) {
  level endon(#"game_ended");
  drone = spawn("script_model", position);
  drone setModel("veh9_mil_air_drone_redeploy_relocate");
  drone.angles = angles;
  drone.speed = 0;
  weapons::function_ef0cb557b1a93af9(drone);
  drone.owner = eattacker;
  drone redeploy_drone_freefall();
}

function redeploy_drone_freefall() {
  level endon(#"game_ended");
  waitframe();
  self setscriptablepartstate("redeploy_drone_relocation_smoke_vfx", "enabled");

  if(level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118) {
    self setscriptablepartstate("redeploy_drone_relocation_objective", "inactive");
  }

  self setscriptablepartstate("redeploy_drone_relocation_smoke_vfx", "enabled");
  self physics_registerforcollisioncallback();
  thread function_2f9ddf986e50897();
  self waittill(#"collision");
  redeploy_drone_explosion();
  wait 0.2;
  weapons::function_d5eafafe8f6a97bf(self);
  self delete();
}

function function_2f9ddf986e50897() {
  level endon(#"game_ended");
  self endon(#"collision");
  self endon(#"entitydeleted");
  v_movement = (0, 0, 0);

  if(isDefined(self.v_destination)) {
    v_movement = vectorNormalize(self.v_destination - self.origin);
  }

  self physics_takecontrol(1, self.origin, v_movement * self.speed * 1500);
  i = level.var_cbf6d7a94b0fdd62.var_752a2de7a9a8ec9d;
  x = randomfloatrange(i / 2, i);
  x = utility::cointoss() ? x : x * -1;
  y = randomfloatrange(i / 2, i);
  y = utility::cointoss() ? y : y * -1;
  z = randomfloatrange(i / 10, i / 5);
  z = utility::cointoss() ? z : z * -1;
  self physics_applyimpulse(self.origin + (randomintrange(-50, 51), randomintrange(-50, 51), randomintrange(-50, 51)), (x, y, z));

  while(true) {
    var_9e922f60b00adbff = anglesToForward(self.angles) * randomfloatrange(-1 * level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688, level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688);
    var_54f5cce3f0e25b20 = anglestoright(self.angles) * randomfloatrange(-1 * level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688, level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688);
    var_6fc4450d22b6d93f = anglestoup(self.angles) * randomfloat(level.var_cbf6d7a94b0fdd62.var_725b5a0d669b2688);
    self physics_applyimpulse(self.origin + (randomintrange(-50, 51), randomintrange(-50, 51), randomintrange(-50, 51)), var_9e922f60b00adbff + var_54f5cce3f0e25b20 + var_6fc4450d22b6d93f);
    wait 0.05;
  }
}

function redeploy_drone_explosion(eattacker) {
  thread function_e6eb38f13786318f(self.origin);

  if(!isDefined(eattacker) && isDefined(self.owner)) {
    eattacker = self.owner;
  }

  radiusdamage(self.origin, level.var_cbf6d7a94b0fdd62.var_1d3ef429548083ec, level.var_cbf6d7a94b0fdd62.var_e264b16858b3b6ba, level.var_cbf6d7a94b0fdd62.var_e287bb6858da1470, eattacker, "MOD_EXPLOSIVE");
}

function function_e6eb38f13786318f(position) {
  vfx = spawnscriptable("scriptable_redeploy_drone_explosion", position);
  level utility::waittill_notify_or_timeout("game_ended", 0.5);
  vfx freescriptable();
}

function function_cbbeb2f71936b10e(attacker, v_pos) {
  wait 0.15;

  if(player::isreallyalive(attacker)) {
    attacker dodamage(9999, v_pos);
  }
}

function function_d3b7bea5de5c72(instance, part, state, player, bautouse, usestring) {
  player notify(#"hash_415fe527337747c2");

  if(isDefined(instance)) {
    instance notify(#"hash_deb112044b65f4c", player);
  }

  player thread function_c402a843dfb643ff(instance);
  player thread function_100353b7081f4f4b(instance);
}

function function_c402a843dfb643ff(instance) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  instance endon(#"death");
  level thread br_analytics::function_d35a53c77fb9ea2d(self, instance);
  threshold_sq = squared(19);

  while(distance2dsquared(self.origin, instance.origin) > threshold_sq) {
    waitframe();
  }

  while(distance2dsquared(self.origin, instance.origin) < threshold_sq) {
    waitframe();
  }

  self notify(#"hash_1b72c62214db69bc");
  function_5c0d522c0e3bb441(instance);
  thread function_8245b29bb3cd5c27();
  thread function_11c9995c11585344();
}

function function_8245b29bb3cd5c27() {
  level endon(#"game_ended");
  omnvar_utility::function_58bd31d56367a73d("ui_br_altimeter_state", 2);

  while(isDefined(self)) {
    if(self isskydiving()) {
      self waittill(#"skydive_end");
      break;
    }

    var_4c8494b2d9f8a060 = istrue(self.inlaststand);
    var_26e9e89ab44fa0d5 = self.ffsm_state == 5 || self.ffsm_state == 6 || self.ffsm_state == 3;
    bisland = self isonground() || self isswimming() || self ishanging();
    var_90941ad50be28a34 = self isonladder();
    var_ab97440e881ebc09 = self isonascender();
    bisdead = !player::isreallyalive(self);
    binvehicle = self isvehicleactive();

    if(var_4c8494b2d9f8a060 || var_26e9e89ab44fa0d5 || bisland || var_90941ad50be28a34 || var_ab97440e881ebc09 || bisdead || binvehicle) {
      break;
    }

    waitframe();
  }

  if(isDefined(self)) {
    omnvar_utility::function_58bd31d56367a73d("ui_br_altimeter_state", 0);
  }
}

function function_5c0d522c0e3bb441(instance) {
  if(instance.var_fa94b25ca4c43790) {
    challenges::function_37e945722d6497f3(self, "redeploy_beacon", 1);
  }
}

function function_11c9995c11585344() {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  while(!self isonground()) {
    nearbyplayers = utility::playersincylinder(self.origin, level.var_cbf6d7a94b0fdd62.var_12bfa36b3396fee1, undefined, level.var_cbf6d7a94b0fdd62.var_bb39751f42ca73bc);
    teamcompare = self.team;

    foreach(targetplayer in nearbyplayers) {
      sameteam = teamcompare == targetplayer.team;

      if(sameteam) {
        continue;
      }

      var_7459e3ac9f644b43 = !player::isreallyalive(targetplayer) || targetplayer.inlaststand;

      if(var_7459e3ac9f644b43) {
        continue;
      }

      var_22d7b77f1a492b05 = targetplayer isparachuting() || targetplayer isinfreefall();

      if(var_22d7b77f1a492b05) {
        continue;
      }

      time = gettime();
      var_b663e8985328587a = isDefined(targetplayer.heardparachuteoverheadtime) && time - targetplayer.heardparachuteoverheadtime < level.var_cbf6d7a94b0fdd62.var_7a0ef63e9d1bf5cb;

      if(var_b663e8985328587a) {
        continue;
      }

      targetplayer.heardparachuteoverheadtime = time;
      br_public::brleaderdialog("respawning_enemy_in_area", 1, [targetplayer]);
    }

    waitframe();
  }
}

function function_100353b7081f4f4b(instance) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");
  self endon(#"hash_1b72c62214db69bc");
  instance waittill(#"redeploy_drone_destroyed");
  self dropoffascender();
}

function function_60305ffbf133cfd3() {
  level endon(#"game_ended");
  level waittill(#"br_circle_set");

  while(level.br_circle.circleindex != level.var_cbf6d7a94b0fdd62.var_93c50a30cdabecab) {
    wait level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317;
  }

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    if(scriptable getscriptablepartstate("redeploy_drone") == "available" || scriptable getscriptablepartstate("redeploy_drone") == "deploy" || scriptable getscriptablepartstate("redeploy_drone") == "retract") {
      scriptable thread function_8085580e5330a29e();
      wait randomintrange(5, 10);
    }
  }
}

function redeploy_drone_repopulation_watcher(redeploy_drone) {
  level endon(#"game_ended");
  level endon(#"hash_e46ab5639fea6378");
  v_origin = redeploy_drone.origin;
  wait level.var_cbf6d7a94b0fdd62.var_563ff6d850570b0;
  target_scriptable = undefined;
  var_11f0ec46bf524de9 = undefined;

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    if(scriptable == redeploy_drone) {
      continue;
    }

    if(scriptable.b_occupied) {
      continue;
    }

    if(scriptable.b_used) {
      continue;
    }

    if(scriptable.script_noteworthy != "redeploy_drone_spawn" && scriptable.script_noteworthy != "redeploy_drone_relocate") {
      continue;
    }

    if(scriptable getscriptablepartstate("redeploy_drone") == "available" || scriptable getscriptablepartstate("redeploy_drone") == "deploy" || scriptable getscriptablepartstate("redeploy_drone") == "retract") {
      continue;
    }

    if(scriptable function_775def086b6a46c8()) {
      scriptable function_ea16207935a98bf0();

      continue;
    }

    if(scriptable function_e2169a00d5058341()) {
      scriptable function_40b374f871ce7b65();

      continue;
    }

    distance_sq = distance2dsquared(v_origin, scriptable.origin);

    if(!isDefined(var_11f0ec46bf524de9) || distance_sq < var_11f0ec46bf524de9) {
      var_11f0ec46bf524de9 = distance_sq;
      target_scriptable = scriptable;
    }
  }

  if(!isDefined(target_scriptable)) {
    return;
  }

  target_scriptable.b_occupied = 1;
  target_scriptable.b_used = 1;

  if(isDefined(redeploy_drone)) {
    redeploy_drone.b_occupied = 0;
  }

  var_edbf62b3aa438ff0 = br_circle::getsafecircleorigin();
  v_spawn_origin = v_origin + vectorNormalize(v_origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], v_origin[2])) * 20000;
  v_spawn_angles = vectortoangles(v_origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], v_origin[2]));
  drone = spawn("script_model", v_spawn_origin);
  drone setModel("veh9_mil_air_drone_redeploy_relocate");
  drone.angles = v_spawn_angles;
  drone.speed = 0;
  drone health_init();
  drone setCanDamage(1);
  drone forcenetfieldhighlod(1);
  weapons::function_ef0cb557b1a93af9(drone);
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b[level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b.size] = drone;

  if(level.var_c7c34c7053a29846) {
    drone emp_debuff::set_apply_emp_callback(&function_655132aeb9577cc6);
    drone.var_5b3dbacfeda0fd01 = &function_655132aeb9577cc6;
  }

  if(isDefined(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862)) {
    level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862[level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862.size] = drone;
  }

  if(getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    debug::sphere(drone, 25, (1, 0, 0), undefined, "<dev string:x24>", "<dev string:x4c>");
    debug::draw_angles(drone, undefined, 150, undefined, "<dev string:x24>", "<dev string:x4c>");
  }

  var_9d7349f6823a8948 = function_4932b017680a36b1();
  drone thread function_f8019c12697fcf50(target_scriptable, var_9d7349f6823a8948);
  drone thread function_76cb6eb6a9700637(target_scriptable, var_9d7349f6823a8948);
  drone thread redeploy_drone_sfx_watcher(undefined, target_scriptable, var_9d7349f6823a8948);
  drone thread function_db27aa1265406b53(target_scriptable);

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    if(drone.health <= 0) {
      if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
        level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
      }

      return;
    }

    wait 0.05;
  }

  drone cable_deploy();

  if(!isalive(drone)) {
    if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
      level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
    }

    return;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  target_scriptable.health = drone.health;

  if(isDefined(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862)) {
    level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862 = arrayremove(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862, drone);
  }

  weapons::function_d5eafafe8f6a97bf(drone);

  if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
    level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
  }

  drone delete();
  target_scriptable function_a3fd9eb43538a8fc();
  target_scriptable thread function_1903b4a3be0118f1();
}

function function_8dd2309a67900f1f(redeploy_drone) {
  level endon(#"game_ended");
  level endon(#"hash_e46ab5639fea6378");
  self endon(#"hash_a1c79183a6b5e91a");
  v_origin = redeploy_drone.origin;
  redeploy_drone thread function_2d911c70cbf5caa8();
  wait level.var_cbf6d7a94b0fdd62.var_531c104023c0b6c7;
  redeploy_drone notify(#"hash_7b2e953caabf67d5");

  if(redeploy_drone.b_occupied) {
    return;
  }

  if(redeploy_drone function_775def086b6a46c8()) {
    redeploy_drone function_ea16207935a98bf0();
    return;
  }

  redeploy_drone.b_occupied = 1;
  redeploy_drone.b_used = 1;

  if(level.br_circle_disabled) {
    var_edbf62b3aa438ff0 = (0, 0, 0);
  } else {
    var_edbf62b3aa438ff0 = br_circle::getsafecircleorigin();
  }

  v_spawn_origin = v_origin + vectorNormalize(v_origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], v_origin[2])) * 20000;
  v_spawn_angles = vectortoangles(v_origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], v_origin[2]));
  drone = spawn("script_model", v_spawn_origin);
  drone setModel("veh9_mil_air_drone_redeploy_relocate");
  drone.angles = v_spawn_angles;
  drone.speed = 0;
  drone health_init();
  drone setCanDamage(1);
  drone forcenetfieldhighlod(1);
  weapons::function_ef0cb557b1a93af9(drone);
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b[level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b.size] = drone;

  if(level.var_c7c34c7053a29846) {
    drone emp_debuff::set_apply_emp_callback(&function_655132aeb9577cc6);
    drone.var_5b3dbacfeda0fd01 = &function_655132aeb9577cc6;
  }

  if(isDefined(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862)) {
    level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862[level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862.size] = drone;
  }

  if(getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    debug::sphere(drone, 25, (1, 0, 0), undefined, "<dev string:x24>", "<dev string:x4c>");
    debug::draw_angles(drone, undefined, 150, undefined, "<dev string:x24>", "<dev string:x4c>");
  }

  var_9d7349f6823a8948 = function_4932b017680a36b1();
  drone thread function_f8019c12697fcf50(redeploy_drone, var_9d7349f6823a8948);
  drone thread function_76cb6eb6a9700637(redeploy_drone, var_9d7349f6823a8948);
  drone thread redeploy_drone_sfx_watcher(undefined, redeploy_drone, var_9d7349f6823a8948);
  drone thread function_db27aa1265406b53(redeploy_drone);
  drone thread function_3b976c4cc3dc25b1(redeploy_drone);

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    if(drone.health <= 0) {
      level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
      return;
    }

    wait 0.05;
  }

  drone cable_deploy();

  if(!isalive(drone)) {
    level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
    return;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  redeploy_drone.health = drone.health;

  if(isDefined(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862)) {
    level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862 = arrayremove(level.var_cbf6d7a94b0fdd62.var_416151fca5c5b862, drone);
  }

  weapons::function_d5eafafe8f6a97bf(drone);
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
  drone delete();
  redeploy_drone function_a3fd9eb43538a8fc();
  redeploy_drone thread function_1903b4a3be0118f1();
}

function get_closest_redeploy_drone(v_pos) {
  var_812f1d56ca696e52 = level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd;
  var_bba0bfe93d09df9f = utility::callsharedfunc(#"superredeploydronebeacon", #"hash_3dd4fa0f710a2eff");

  if(isDefined(var_bba0bfe93d09df9f)) {
    var_812f1d56ca696e52 = arraycombine(var_812f1d56ca696e52, var_bba0bfe93d09df9f);
  }

  var_812f1d56ca696e52 = sortbydistance(var_812f1d56ca696e52, v_pos);

  foreach(drone in var_812f1d56ca696e52) {
    scriptablepartstate = drone getscriptablepartstate("redeploy_drone");
    var_9525eadf979c0f3a = scriptablepartstate == "available" || scriptablepartstate == "deploy" || scriptablepartstate == "retract";

    if(var_9525eadf979c0f3a) {
      return drone;
    }
  }
}

function function_5be9e1b2e2545ef7() {
  var_19c7202e565973f0 = arrayremove(level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd, level.var_cbf6d7a94b0fdd62.var_69654e31920f8e38);
  var_19c7202e565973f0 = arrayrandomize(level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd);

  foreach(drone in var_19c7202e565973f0) {
    if(!drone function_775def086b6a46c8()) {
      return drone;
    }
  }
}

function precision_airstrike_death(owner) {
  wait 0.3;

  if(!isDefined(self) || self.health <= 0) {
    owner.var_bf76d1814a73cd34++;
  }
}

function dropbag_collision_watcher() {
  self waittill(#"collision", body0, body1, flag0, flag1, position, normal, impulse, ent);
  function_64fa143275559702(position, self.owner);
}

function function_ae129ad897a2887c(position) {
  function_64fa143275559702(position, self.owner);
}

function function_64fa143275559702(position, eattacker) {
  scr_drone = get_closest_redeploy_drone(position);

  if(isDefined(scr_drone) && distancesquared(position, scr_drone.origin) < squared(150)) {
    replace = 0;

    if(!scr_drone.var_c38f24869857eab4 && level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de) {
      level thread redeploy_drone_repopulation_watcher(scr_drone);
    } else if(!scr_drone.var_f392d786d4155431 && level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118) {
      replace = 1;
      level thread function_8dd2309a67900f1f(scr_drone);
    }

    scr_drone redeploy_drone_destroyed(eattacker, undefined, 1, replace);
  }
}

function function_200421d609523ac3() {}

function function_1903b4a3be0118f1(var_c38f24869857eab4, var_f392d786d4155431) {
  if(getdvarint(@ "hash_20d28f147758431b", 0) && level.mapname == "<dev string:xa4>") {
    return;
  }

  if(level.br_circle_disabled) {
    return;
  }

  level endon(#"game_ended");

  if(!(isDefined(self) && isDefined(self.origin))) {
    return;
  }

  timetilldangerforpoint = br_circle_util::gettimetilldangerforpoint(self.origin);

  if(timetilldangerforpoint > 0) {
    if(level utility::waittill_notify_or_timeout_return("br_circle_relocation", timetilldangerforpoint) == "timeout") {
      if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
        return;
      }
    } else {
      thread function_1903b4a3be0118f1(var_c38f24869857eab4, var_f392d786d4155431);
      return;
    }
  }

  thread redeploy_drone_relocate(undefined, undefined, var_c38f24869857eab4, undefined, undefined, var_f392d786d4155431);
}

function redeploy_drone_relocate(scr_override, b_immediate, var_c38f24869857eab4, var_805032909ed2a9d7, var_4f1f0425833996da, var_f392d786d4155431) {
  level endon(#"game_ended");

  if(!b_immediate) {
    while(exclusion_zones::function_1efc19de6199fff6((self.origin[0], self.origin[1], self.origin[2] - 2727)) != -1) {
      wait 1;
    }

    while(true) {
      var_54a52bdd3c03f3b5 = level.br_circle.circleindex ?? 0;
      i_wait = level.var_cbf6d7a94b0fdd62.var_282669dff723ff8 - level.var_cbf6d7a94b0fdd62.var_c91738a31073297d * var_54a52bdd3c03f3b5;

      if(i_wait < level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317) {
        i_wait = level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317;
      }

      wait i_wait;

      if(exclusion_zones::function_1efc19de6199fff6((self.origin[0], self.origin[1], self.origin[2] - 2727)) != -1) {
        while(exclusion_zones::function_1efc19de6199fff6((self.origin[0], self.origin[1], self.origin[2] - 2727)) != -1) {
          wait 1;
        }

        continue;
      }

      break;
    }
  }

  throttle::throttle_wait_in_queue(level.redeploy_drone_relocate_throttle, self);

  if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  target_scriptable = undefined;
  var_11f0ec46bf524de9 = undefined;

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    if(scriptable.b_occupied) {
      continue;
    }

    if(scriptable.script_noteworthy != "redeploy_drone_spawn" && scriptable.script_noteworthy != "redeploy_drone_relocate") {
      continue;
    }

    if(scriptable getscriptablepartstate("redeploy_drone") == "available" || scriptable getscriptablepartstate("redeploy_drone") == "deploy" || scriptable getscriptablepartstate("redeploy_drone") == "retract") {
      continue;
    }

    if(scriptable function_775def086b6a46c8()) {
      scriptable function_ea16207935a98bf0();

      continue;
    }

    if(scriptable function_e2169a00d5058341()) {
      scriptable function_40b374f871ce7b65();

      continue;
    }

    distance_sq = distance2dsquared(self.origin, scriptable.origin);

    if(!isDefined(var_11f0ec46bf524de9) || distance_sq < var_11f0ec46bf524de9) {
      var_11f0ec46bf524de9 = distance_sq;
      target_scriptable = scriptable;
    }
  }

  if(isDefined(scr_override)) {
    target_scriptable = scr_override;
  }

  if(!isDefined(target_scriptable) || !level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de) {
    thread function_8085580e5330a29e();
    return;
  }

  function_ea16207935a98bf0();
  var_c053aa99fadec150 = function_baa604d4fd5d4f8b(self.origin, self, target_scriptable, var_4f1f0425833996da, var_c38f24869857eab4, var_f392d786d4155431);

  if(!var_c053aa99fadec150) {
    return;
  }

  target_scriptable function_a3fd9eb43538a8fc();

  if(!var_805032909ed2a9d7) {
    target_scriptable thread function_1903b4a3be0118f1(var_c38f24869857eab4, var_f392d786d4155431);
  }
}

function function_baa604d4fd5d4f8b(spawn_position, departure_scriptable, target_scriptable, var_4f1f0425833996da, var_c38f24869857eab4, var_f392d786d4155431, var_9d7349f6823a8948 = function_4932b017680a36b1()) {
  target_scriptable.b_occupied = 1;
  target_scriptable.b_used = 1;
  drone = spawn("script_model", spawn_position);
  var_4f1f0425833996da = var_4f1f0425833996da ?? 0;
  model_name = function_950a8f041419ae80(var_4f1f0425833996da);
  drone setModel(model_name);

  if(isDefined(departure_scriptable)) {
    drone.angles = departure_scriptable.angles;
    drone.speed = 0;
    drone.health = departure_scriptable.health;
    drone.type = departure_scriptable.type;
  } else {
    drone.speed = var_9d7349f6823a8948.var_2aa2badb3451a78c;
    drone health_init();
  }

  drone setCanDamage(1);
  drone forcenetfieldhighlod(1);
  drone.var_c38f24869857eab4 = var_c38f24869857eab4;
  drone.var_f392d786d4155431 = var_f392d786d4155431;
  weapons::function_ef0cb557b1a93af9(drone);
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b[level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b.size] = drone;

  if(level.var_c7c34c7053a29846) {
    drone emp_debuff::set_apply_emp_callback(&function_655132aeb9577cc6);
    drone.var_5b3dbacfeda0fd01 = &function_655132aeb9577cc6;
  }

  drone thread function_db27aa1265406b53(target_scriptable, var_c38f24869857eab4, var_f392d786d4155431);

  if(isDefined(departure_scriptable)) {
    drone cable_retract();
  }

  if(!isalive(drone)) {
    if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
      debug::sphere(drone, 25, (1, 0, 0), undefined, "<dev string:x24>", "<dev string:x4c>");

      level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
    }

    return false;
  }

  drone setscriptablepartstate("redeploy_drone_cable_sfx", "retract_stop");
  drone thread function_f8019c12697fcf50(target_scriptable, var_9d7349f6823a8948);
  drone thread function_76cb6eb6a9700637(target_scriptable, var_9d7349f6823a8948);
  drone thread redeploy_drone_sfx_watcher(departure_scriptable, target_scriptable, var_9d7349f6823a8948);

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    if(drone.health <= 0) {
      if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
        level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
      }

      return false;
    }

    wait 0.05;
  }

  drone cable_deploy();

  if(!isalive(drone)) {
    if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
      level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
    }

    return false;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  target_scriptable.health = drone.health;
  weapons::function_d5eafafe8f6a97bf(drone);

  if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
    level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
  }

  drone delete();
  return true;
}

function function_8085580e5330a29e(var_4f1f0425833996da, i_wait, var_f1271ed49a5ef452) {
  level endon(#"game_ended");
  var_4f1f0425833996da = var_4f1f0425833996da ?? 0;

  if(!isDefined(i_wait)) {
    var_54a52bdd3c03f3b5 = level.br_circle.circleindex ?? 0;
    i_wait = level.var_cbf6d7a94b0fdd62.var_282669dff723ff8 - level.var_cbf6d7a94b0fdd62.var_c91738a31073297d * var_54a52bdd3c03f3b5;

    if(i_wait < level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317) {
      i_wait = level.var_cbf6d7a94b0fdd62.var_d0553b05b6a9d317;
    }
  }

  wait i_wait;
  function_5feb841850cc465d(var_4f1f0425833996da, var_f1271ed49a5ef452);
}

function function_5feb841850cc465d(var_4f1f0425833996da, var_f1271ed49a5ef452) {
  level endon(#"game_ended");

  if(self getscriptablepartstate("redeploy_drone") == "unavailable") {
    return;
  }

  s_despawn = spawnStruct();

  if(level.br_multi_circle_enabled) {
    var_edbf62b3aa438ff0 = level.br_level.br_circlecenters[level.br_circle.circleindex + 1];
  } else {
    var_edbf62b3aa438ff0 = br_circle::getsafecircleorigin();
  }

  s_despawn.origin = self.origin + vectorNormalize(self.origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], self.origin[2])) * 20000;
  s_despawn.angles = vectortoangles(self.origin - (var_edbf62b3aa438ff0[0], var_edbf62b3aa438ff0[1], self.origin[2]));
  function_ea16207935a98bf0();
  model_name = function_950a8f041419ae80(var_4f1f0425833996da);
  drone = spawn("script_model", self.origin);
  drone setModel(model_name);
  drone.angles = self.angles;
  drone.speed = 0;
  drone.health = self.health;
  drone.type = self.type;
  drone forcenetfieldhighlod(1);
  weapons::function_ef0cb557b1a93af9(drone);
  level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b[level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b.size] = drone;

  if(level.var_c7c34c7053a29846) {
    drone emp_debuff::set_apply_emp_callback(&function_655132aeb9577cc6);
    drone.var_5b3dbacfeda0fd01 = &function_655132aeb9577cc6;
  }

  target_scriptable = undefined;
  var_c38f24869857eab4 = 1;
  var_f392d786d4155431 = 1;
  drone thread function_db27aa1265406b53(target_scriptable, var_c38f24869857eab4, var_f392d786d4155431);

  if(!var_f1271ed49a5ef452) {
    drone cable_retract();
  }

  if(!isalive(drone)) {
    if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
      debug::sphere(drone, 25, (1, 0, 0), undefined, "<dev string:x24>", "<dev string:x4c>");

      level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
    }

    return;
  }

  var_9d7349f6823a8948 = function_4932b017680a36b1();
  drone thread function_f8019c12697fcf50(s_despawn, var_9d7349f6823a8948);
  drone thread function_76cb6eb6a9700637(s_despawn, var_9d7349f6823a8948);
  drone thread redeploy_drone_sfx_watcher(self, undefined, var_9d7349f6823a8948);

  while(!(isDefined(drone.var_7b8be66435327a52) && isDefined(drone.var_fe7274eb7e5153e7))) {
    if(drone.health <= 0) {
      if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
        level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
      }

      return;
    }

    wait 0.05;
  }

  drone notify(#"hash_ebecb86222bf3a1f");
  weapons::function_d5eafafe8f6a97bf(drone);

  if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone)) {
    level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, drone);
  }

  drone delete();
}

function function_3b976c4cc3dc25b1(target_scriptable) {
  self endon(#"entitydeleted");
  self endon(#"hash_ebecb86222bf3a1f");

  while(true) {
    if(!isDefined(target_scriptable)) {
      return;
    }

    if(target_scriptable function_775def086b6a46c8()) {
      redeploy_drone_freefall();
    }

    wait 0.5;
  }
}

function function_db27aa1265406b53(target_scriptable, var_c38f24869857eab4, var_f392d786d4155431) {
  self endon(#"entitydeleted");
  self endon(#"hash_ebecb86222bf3a1f");

  while(true) {
    self waittill(#"damage", idamage, eattacker, direction_vec, damagelocation, smeansofdeath, modelname, tagname, partname, dflags, objweapon);

    if(isPlayer(eattacker)) {
      eattacker damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1, "hitequip");
    } else if(isPlayer(eattacker.owner)) {
      eattacker.owner damagefeedback::updatehitmarker("standard", self.health == 0, 0, 1, "hitequip");
    }

    if(eattacker.model == "veh8_mil_air_lbravo_mp_flyable" || eattacker.model == "veh8_mil_air_lbravo_mp_flyable_mg" || eattacker.model == "veh9_mil_air_heli_medium_vehphys_mp") {
      level thread function_cbbeb2f71936b10e(eattacker, self.origin);
    }

    if(smeansofdeath == "MOD_EXPLOSIVE_BULLET" || smeansofdeath == "MOD_GRENADE" || smeansofdeath == "MOD_GRENADE_SPLASH" || smeansofdeath == "MOD_PROJECTILE" || smeansofdeath == "MOD_PROJECTILE_SPLASH" || smeansofdeath == "MOD_EXPLOSIVE") {
      idamage = int(idamage * level.var_cbf6d7a94b0fdd62.var_9e437065f024b3dd);
    }

    if(modelname == "ks_airstrike_target_br_ch3") {
      idamage = level.var_cbf6d7a94b0fdd62.var_4f3cd2a57aac6ea6;
    }

    self.health -= idamage;

    if(isDefined(objweapon) && objweapon.basename == "toma_proj_mp") {
      self.health = 0;
    }

    if(self.health <= 0) {
      if(arraycontains(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, self)) {
        level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b = arrayremove(level.var_cbf6d7a94b0fdd62.var_3e5e4ccfdbdb5f7b, self);
      }

      if(!var_c38f24869857eab4 && level.var_cbf6d7a94b0fdd62.var_b25c414b8d1434de) {
        level thread redeploy_drone_repopulation_watcher(self);
      } else if(!var_f392d786d4155431 && level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118 && isDefined(target_scriptable)) {
        target_scriptable.b_occupied = 0;
        level thread function_8dd2309a67900f1f(target_scriptable);
      }

      redeploy_drone_relocate_destroyed(eattacker, modelname);

      if(isDefined(target_scriptable)) {
        target_scriptable.b_occupied = 0;
      }

      return;
    }
  }
}

function redeploy_drone_relocate_destroyed(eattacker, modelname) {
  if(modelname == "ks_airstrike_target_br_ch3") {
    eattacker.var_bf76d1814a73cd34++;
  }

  self.owner = eattacker;
  redeploy_drone_freefall();
}

function function_e2169a00d5058341() {
  var_9702e571229a176 = sqrt(level.var_cbf6d7a94b0fdd62.var_10fed330f6746fa6);
  var_aae1135434cf8c0a = function_6a293b884c444a20(level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd, self.origin, var_9702e571229a176);

  foreach(scriptable in var_aae1135434cf8c0a) {
    if(scriptable == self) {
      continue;
    }

    if(scriptable.b_occupied) {
      return true;
    }
  }

  return false;
}

function function_f8019c12697fcf50(target_scriptable, var_9d7349f6823a8948) {
  level endon(#"game_ended");
  self endon(#"death", #"entitydeleted");

  if(!isDefined(var_9d7349f6823a8948)) {
    var_9d7349f6823a8948 = function_4932b017680a36b1();
  }

  self.var_e5a67720c08014f8 = target_scriptable;
  self.v_destination = target_scriptable.origin;
  self.drone_arrived = 0;

  utility::function_95db22f620602461(@ "scr_debug_redeploy_drones", &debug::line, [self, target_scriptable.origin, (1, 0, 0), undefined, "<dev string:x24>", "<dev string:xb4>"]);

  if(self.speed < var_9d7349f6823a8948.var_2aa2badb3451a78c) {
    while(self.speed < var_9d7349f6823a8948.var_2aa2badb3451a78c) {
      self.speed += 1;

      if(self.speed > var_9d7349f6823a8948.var_2aa2badb3451a78c) {
        self.speed = var_9d7349f6823a8948.var_2aa2badb3451a78c;
      }

      self moveTo(self.origin + self.speed * vectorNormalize(self.v_destination - self.origin), 0.05, 0, 0);
      wait 0.05;
    }
  } else {
    while(self.speed > var_9d7349f6823a8948.var_2aa2badb3451a78c) {
      self.speed -= 0.8;

      if(self.speed < var_9d7349f6823a8948.var_2aa2badb3451a78c) {
        self.speed = var_9d7349f6823a8948.var_2aa2badb3451a78c;
      }

      self moveTo(self.origin + self.speed * vectorNormalize(self.v_destination - self.origin), 0.05, 0, 0);
      wait 0.05;
    }
  }

  var_b4c54790db394059 = distance(self.origin, self.v_destination);
  var_c965d3f10448db7c = var_b4c54790db394059 - var_9d7349f6823a8948.var_551db378f3d8f9d9;

  if(var_c965d3f10448db7c > 0) {
    var_434787e69705f50d = self.origin + vectorNormalize(self.v_destination - self.origin) * var_c965d3f10448db7c;
    var_d69ee2e227bbb8ff = var_c965d3f10448db7c / self.speed / 10;
    self moveTo(var_434787e69705f50d, var_d69ee2e227bbb8ff, 0, 0);
    wait var_d69ee2e227bbb8ff;
  }

  self notify(#"hash_c7ed5fd77ecd0018");
  self.drone_arrived = 1;
  var_2bb98675a819d0a4 = distance(self.origin, self.v_destination);
  self.speed = var_2bb98675a819d0a4 * var_9d7349f6823a8948.var_97160ac0ed09c3bb;
  self.speed = min(self.speed, var_2bb98675a819d0a4);
  var_33b5afbd448ff196 = var_2bb98675a819d0a4 / self.speed;
  self moveTo(self.v_destination, var_33b5afbd448ff196, 0, 0);
  self waittill(#"movedone");
  self.speed = 0;
  self.v_destination = undefined;
  self.var_7b8be66435327a52 = 1;
}

function function_4932b017680a36b1() {
  movementparameters = spawnStruct();
  movementparameters.var_5276c775964358a6 = 0;
  movementparameters.var_2aa2badb3451a78c = level.var_cbf6d7a94b0fdd62.var_2aa2badb3451a78c;
  movementparameters.var_551db378f3d8f9d9 = 500;
  movementparameters.var_97160ac0ed09c3bb = 0.7;
  movementparameters.var_10ba80ea9aef8808 = 30;
  movementparameters.var_bdf1a2f11c76b413 = 0.025;
  movementparameters.var_f5123fffd5f1ad01 = 2;
  movementparameters.var_67e3e11c9dc95874 = !level.var_cbf6d7a94b0fdd62.var_b532046b2ae6c118;
  return movementparameters;
}

function function_d5375de1310d94cf(target_position, movementparameters) {
  if(movementparameters.var_fc5691fd2a2c4b00) {
    if(self.drone_arrived) {
      return;
    }

    self endon(#"hash_c7ed5fd77ecd0018");
  }

  level endon(#"game_ended");
  self endon(#"entitydeleted");

  if(!isDefined(movementparameters)) {
    movementparameters = function_4932b017680a36b1();
  }

  v_diff = vectorNormalize(target_position - self.origin);
  var_bc58159834f0bee6 = vectortoangles(v_diff)[1] - self.angles[1];

  if(var_bc58159834f0bee6 < -180) {
    var_bc58159834f0bee6 += 360;
  }

  if(var_bc58159834f0bee6 > 180) {
    var_bc58159834f0bee6 -= 360;
  }

  var_d90c62a13a1d87e6 = vectordot(v_diff, anglesToForward(self.angles));
  var_999d2f0daa335631 = vectordot(v_diff, anglestoright(self.angles));
  f_frames = abs(var_bc58159834f0bee6);
  var_8e605a9183d0adda = f_frames - 90;

  if(var_8e605a9183d0adda > 0) {
    var_cdd066867dc4ec27 = var_8e605a9183d0adda / f_frames;
    self rotateby((movementparameters.var_10ba80ea9aef8808 * var_d90c62a13a1d87e6 + movementparameters.var_10ba80ea9aef8808 / 2, var_bc58159834f0bee6 * var_cdd066867dc4ec27, movementparameters.var_10ba80ea9aef8808 * var_999d2f0daa335631), var_8e605a9183d0adda * movementparameters.var_bdf1a2f11c76b413, var_8e605a9183d0adda / 2 * movementparameters.var_bdf1a2f11c76b413, 0);
    wait var_8e605a9183d0adda * movementparameters.var_bdf1a2f11c76b413;
    var_9b14118f1a9651d5 = f_frames - var_8e605a9183d0adda;
    self rotateTo((movementparameters.var_10ba80ea9aef8808, vectortoangles(v_diff)[1], 0), var_9b14118f1a9651d5 * movementparameters.var_bdf1a2f11c76b413, 0, var_9b14118f1a9651d5 / 2 * movementparameters.var_bdf1a2f11c76b413);
    wait var_9b14118f1a9651d5 * movementparameters.var_bdf1a2f11c76b413;
    return;
  }

  f_halftime = f_frames / 2 * movementparameters.var_bdf1a2f11c76b413;

  if(f_halftime < 1) {
    f_halftime = 1;
  }

  self rotateby((movementparameters.var_10ba80ea9aef8808 / 2 * var_d90c62a13a1d87e6, var_bc58159834f0bee6 / 2, movementparameters.var_10ba80ea9aef8808 / 2 * var_999d2f0daa335631), f_halftime, f_halftime / 2, 0);
  wait f_halftime;
  self rotateTo((movementparameters.var_10ba80ea9aef8808, vectortoangles(v_diff)[1], 0), f_halftime, 0, f_halftime / 2);
  wait f_halftime;
}

function function_76cb6eb6a9700637(target_scriptable, movementparameters) {
  level endon(#"game_ended");
  self endon(#"entitydeleted");

  if(!isDefined(movementparameters)) {
    movementparameters = function_4932b017680a36b1();
  }

  function_d5375de1310d94cf(target_scriptable.origin, movementparameters);

  if(!self.drone_arrived) {
    self waittill(#"hash_c7ed5fd77ecd0018");
  }

  var_bc58159834f0bee6 = target_scriptable.angles[1] - self.angles[1];

  if(var_bc58159834f0bee6 < -180) {
    var_bc58159834f0bee6 += 360;
  }

  if(var_bc58159834f0bee6 > 180) {
    var_bc58159834f0bee6 -= 360;
  }

  var_d90c62a13a1d87e6 = vectordot(anglesToForward(self.angles), anglesToForward(target_scriptable.angles));
  var_999d2f0daa335631 = vectordot(anglestoright(self.angles), anglesToForward(target_scriptable.angles));
  f_halftime = movementparameters.var_f5123fffd5f1ad01 / 2;
  self rotateby((-1 * movementparameters.var_10ba80ea9aef8808 * var_d90c62a13a1d87e6 - movementparameters.var_10ba80ea9aef8808, var_bc58159834f0bee6 / 2, movementparameters.var_10ba80ea9aef8808 * var_999d2f0daa335631), f_halftime, f_halftime / 2, 0);
  wait f_halftime;
  self rotateTo((0, target_scriptable.angles[1], 0), f_halftime, 0, f_halftime / 2);
  wait f_halftime;
  self.var_fe7274eb7e5153e7 = 1;
}

function redeploy_drone_sfx_watcher(departure_scriptable, arrival_scriptable, var_9d7349f6823a8948) {
  self endon(#"entitydeleted");

  if(!isDefined(var_9d7349f6823a8948)) {
    var_9d7349f6823a8948 = function_4932b017680a36b1();
  }

  if(var_9d7349f6823a8948.var_67e3e11c9dc95874) {
    self setscriptablepartstate("redeploy_drone_relocation_objective", "active");
  } else {
    self setscriptablepartstate("redeploy_drone_relocation_objective", "inactive");
  }

  wait 1;
  self setscriptablepartstate("redeploy_drone_relocation_sfx", "relocation_loop");

  if(isDefined(departure_scriptable)) {
    departure_scriptable setscriptablepartstate("redeploy_drone_sfx", "disabled");
  }

  self waittill(#"hash_c7ed5fd77ecd0018");

  if(isDefined(arrival_scriptable)) {
    arrival_scriptable setscriptablepartstate("redeploy_drone_sfx", "relocation_sfx_end");
    wait 0.5;

    if(isDefined(arrival_scriptable)) {
      arrival_scriptable setscriptablepartstate("redeploy_drone_sfx", "engine_idle_sfx");
    }
  }

  self setscriptablepartstate("redeploy_drone_relocation_sfx", "relocation_end");
}

function function_950a8f041419ae80(var_4f1f0425833996da) {
  model_name = "veh9_mil_air_drone_redeploy_relocate";

  switch (var_4f1f0425833996da) {
    case 0:
      model_name = "veh9_mil_air_drone_redeploy_relocate";
      break;
    case 1:
      model_name = "veh9_mil_air_drone_redeploy_relocate_extended";
      break;
    case 2:
      model_name = "veh9_mil_air_drone_redeploy_relocate_short";
      break;
    case 3:
      model_name = "veh9_mil_air_drone_redeploy_relocate_very_short";
      break;
    default:
      assertmsg("<dev string:xca>");
      break;
  }

  return model_name;
}

function function_eea18adbdbb5777c() {}

function debug_init() {
  level waittill(#"player_spawned");
  level thread function_6c025e2cb9e2dd26();
  utility::function_95db22f620602461(@ "hash_20d28f147758431b", &function_44cc73900f4ab5c4);
  utility::function_95db22f620602461(@ "hash_1b823e69b7bcb477", &function_35e87715d9077624);
  utility::function_95db22f620602461(@ "hash_7206433d469d7d0a", &function_74861cf53dcd878b);
  utility::function_95db22f620602461(@ "hash_44c9b804cfee044b", &function_9ad0ac1dbf305540);
  utility::function_95db22f620602461(@ "hash_bf9414a8359d7c0", &function_ba60a7751992fee8);
}

function function_6c025e2cb9e2dd26() {
  devgui::function_9082edeb5db93280("<dev string:xe9>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xfc>", "<dev string:x102>", &function_f55fb32a09a9c23e);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x118>", "<dev string:x12e>", &function_23db4a1fa55837bc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x154>", "<dev string:x16f>", &function_e9f706dab8fb7f39);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x19a>", "<dev string:x1aa>", &function_f2bc4e0f4fdee368);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1ca>", "<dev string:x1d3>", &function_d91a3467badaac50);
  devgui::function_77df7fe7dd273e10();
}

function function_f55fb32a09a9c23e() {
  if(!getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    function_3ac4f9785cd1eae();
    return;
  }

  function_e0eee23b41f48d50();
}

function function_3ac4f9785cd1eae() {
  setDvar(@ "scr_debug_redeploy_drones", 1);
  iprintlnbold("<dev string:x1ec>");

  foreach(drone in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    drone function_24c539ca7be1d0ca();
  }
}

function function_e0eee23b41f48d50() {
  setDvar(@ "scr_debug_redeploy_drones", 0);
  iprintlnbold("<dev string:x216>");
  level notify(#"hash_373fb3ddb710adfe");
}

function function_23db4a1fa55837bc() {
  if(!getdvarint(@ "hash_1b823e69b7bcb477", 0)) {
    function_35e87715d9077624();
    return;
  }

  function_9591370c4b42ee9e();
}

function function_35e87715d9077624() {
  setDvar(@ "hash_1b823e69b7bcb477", 1);
  iprintlnbold("<dev string:x241>");
  level thread function_456dc53c4ccc3357();
}

function function_456dc53c4ccc3357(v_position, i_radius) {
  level endon(#"game_ended");
  level endon(#"hash_319d3c57e79e627c");
  var_4ef8ad119102a654 = getdvarint(@ "hash_9bd3724f70106775", 9000);

  while(true) {
    scr_closest = level.players[0] utility::function_4113d68e8e0a401f(level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd);

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      if(scriptable == scr_closest) {
        sphere(scriptable.origin, 200, (1, 1, 1), 0, 2);
        cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_4ef8ad119102a654, (0, 0, 1), 0, 2);
        continue;
      }

      cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_4ef8ad119102a654, (0.5, 0.5, 0.5), 0, 2);
    }

    waitframe();
  }
}

function function_9591370c4b42ee9e() {
  setDvar(@ "hash_1b823e69b7bcb477", 0);
  iprintlnbold("<dev string:x27b>");
  level notify(#"hash_319d3c57e79e627c");
}

function function_e9f706dab8fb7f39() {
  if(!getdvarint(@ "hash_7206433d469d7d0a", 0)) {
    function_74861cf53dcd878b();
    return;
  }

  function_1055ac56ead996af();
}

function function_74861cf53dcd878b() {
  setDvar(@ "hash_7206433d469d7d0a", 1);
  iprintlnbold("<dev string:x2b6>");
  level thread function_aefb6f1dcf5f9218();
}

function function_aefb6f1dcf5f9218(v_position, i_radius) {
  level endon(#"game_ended");
  level endon(#"hash_11cdd87366d33bf9");
  var_75d3c72461966741 = getdvarint(@ "hash_59c137234dad4ad6", 7000);

  while(true) {
    var_941acd95e00fe300 = -1;
    scr_closest = undefined;

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      v_player = anglesToForward(level.players[0] getplayerangles());
      v_scriptable = vectorNormalize(scriptable.origin - level.players[0] getEye());
      f_dot = vectordot(v_player, v_scriptable);

      if(f_dot >= var_941acd95e00fe300) {
        var_941acd95e00fe300 = f_dot;
        scr_closest = scriptable;
      }
    }

    foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
      if(scriptable == scr_closest) {
        sphere(scriptable.origin, 200, (1, 1, 1), 0, 2);
        cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_75d3c72461966741, (1, 1, 0), 0, 2);
        continue;
      }

      cylinder(scriptable.origin - (0, 0, 10), scriptable.origin + (0, 0, 10), var_75d3c72461966741, (0.5, 0.5, 0.5), 0, 2);
    }

    waitframe();
  }
}

function function_1055ac56ead996af() {
  setDvar(@ "hash_7206433d469d7d0a", 0);
  iprintlnbold("<dev string:x2f5>");
  level notify(#"hash_11cdd87366d33bf9");
}

function function_f2bc4e0f4fdee368() {
  if(!getdvarint(@ "hash_44c9b804cfee044b", 0)) {
    function_9ad0ac1dbf305540();
    return;
  }

  function_a962db6b7771f3da();
}

function function_9ad0ac1dbf305540() {
  setDvar(@ "hash_44c9b804cfee044b", 1);
  iprintlnbold("<dev string:x335>");

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable thread function_acb1eaea68b43a3e();
  }
}

function function_acb1eaea68b43a3e() {
  switch (self.str_surftype) {
    case #"hash_296fec58e16e327":
    case #"hash_1f2e430eca34d788":
    case #"hash_2dc2bd39328def65":
    case #"hash_2fa4167540164873":
    case #"hash_3990683480267242":
    case #"hash_588c5c47805606eb":
    case #"hash_5f33d5485b7f33ed":
    case #"hash_5ff12d0a2c109d2c":
    case #"hash_6dc36f3e31f59c8b":
    case #"hash_d4e7d6c49368be7f":
      debug::print3d(self.var_bd4fec0091dedb5c + (0, 0, 200), self.str_surftype, (1, 1, 1), undefined, "<dev string:x417>", undefined, undefined, 10);
      debug::sphere(self.var_bd4fec0091dedb5c, 2, (1, 1, 1), undefined, "<dev string:x417>");
      break;
    default:
      debug::print3d(self.var_bd4fec0091dedb5c + (0, 0, 200), self.str_surftype, (1, 1, 1), undefined, "<dev string:x417>", undefined, undefined, 10);
      debug::sphere(self.var_bd4fec0091dedb5c, 2, (1, 0, 0), undefined, "<dev string:x417>");
      break;
  }
}

function function_a962db6b7771f3da() {
  setDvar(@ "hash_44c9b804cfee044b", 0);
  iprintlnbold("<dev string:x449>");
  level notify(#"hash_ff6880a7db0a6828");
}

function function_895c94bd110abe98() {
  if(!getdvarint(@ "hash_a64dca6283ab8a08", 0)) {
    function_a4a0b9c8f13b0af0();
    return;
  }

  function_48a71aea85009f6a();
}

function function_a4a0b9c8f13b0af0() {
  setDvar(@ "hash_a64dca6283ab8a08", 1);
  iprintlnbold("<dev string:x47e>");
  level thread function_c510e9f28a65f8dd();
}

function function_c510e9f28a65f8dd() {
  level endon(#"game_ended");
  level endon(#"hash_9ff697a0ce97d258");

  while(true) {
    trace = level.players[0] trace::player_viewangles();
    iprintlnbold(trace["<dev string:x49f>"]);
    waitframe();
  }
}

function function_48a71aea85009f6a() {
  setDvar(@ "hash_a64dca6283ab8a08", 0);
  iprintlnbold("<dev string:x4ab>");
  level notify(#"hash_9ff697a0ce97d258");
}

function function_d91a3467badaac50() {
  if(!getdvarint(@ "hash_bf9414a8359d7c0", 0)) {
    function_ba60a7751992fee8();
    return;
  }

  function_756be4873e1fadc2();
}

function function_ba60a7751992fee8() {
  setDvar(@ "hash_bf9414a8359d7c0", 1);
  iprintlnbold("<dev string:x4cd>");

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable.health = 1;
    scriptable.maxhealth = 1;
  }
}

function function_756be4873e1fadc2() {
  setDvar(@ "hash_bf9414a8359d7c0", 0);
  iprintlnbold("<dev string:x4f2>");

  foreach(scriptable in level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd) {
    scriptable health_init();
  }
}

function function_44cc73900f4ab5c4() {
  if(level.mapname != "<dev string:xa4>") {
    return;
  }

  level notify(#"hash_a48f1e6117d0ea8d");
  level endon(#"hash_a48f1e6117d0ea8d");
  scr_static = spawnscriptable("<dev string:x518>", (0, 0, 2740));
  var_45bdde538ab6ef4e = spawnscriptable("<dev string:x518>", (0, 0, 0));
  var_45bddd538ab6ed1b = spawnscriptable("<dev string:x518>", (0, 0, 0));
  scr_static.var_1c57fa0c3418118a = 1;
  var_45bdde538ab6ef4e.var_1c57fa0c3418118a = 1;
  var_45bddd538ab6ed1b.var_1c57fa0c3418118a = 1;
  scr_static health_init();
  var_45bdde538ab6ef4e health_init();
  var_45bddd538ab6ed1b health_init();
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd[level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd.size] = scr_static;
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd[level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd.size] = var_45bdde538ab6ef4e;
  level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd[level.var_cbf6d7a94b0fdd62.var_dc2234786c8913dd.size] = var_45bddd538ab6ed1b;
  var_45bdde538ab6ef4e.i_random = randomint(360);
  var_45bdde538ab6ef4e.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bdde538ab6ef4e.i_random, 0));
  var_45bddd538ab6ed1b.i_random = var_45bdde538ab6ef4e.i_random + randomintrange(90, 270);

  if(var_45bddd538ab6ed1b.i_random >= 360) {
    var_45bddd538ab6ed1b.i_random -= 360;
  }

  var_45bddd538ab6ed1b.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bddd538ab6ed1b.i_random, 0));
  scr_static function_a3fd9eb43538a8fc();
  scr_static setscriptablepartstate("<dev string:x532>", "<dev string:x545>");
  scr_static setscriptablepartstate("<dev string:x555>", "<dev string:x568>");
  weapons::function_ef0cb557b1a93af9(scr_static);
  var_45bdde538ab6ef4e function_92558e2048ced142();
  var_45bddd538ab6ed1b function_a3fd9eb43538a8fc();
  var_45bddd538ab6ed1b setscriptablepartstate("<dev string:x532>", "<dev string:x545>");
  var_45bddd538ab6ed1b setscriptablepartstate("<dev string:x555>", "<dev string:x568>");
  weapons::function_ef0cb557b1a93af9(var_45bddd538ab6ed1b);

  while(true) {
    scr_static thread redeploy_drone_relocate();
    wait 6;
    var_45bddd538ab6ed1b redeploy_drone_relocate();
    wait 6;
    var_45bddd538ab6ed1b.i_random = var_45bdde538ab6ef4e.i_random + randomintrange(90, 270);

    if(var_45bddd538ab6ed1b.i_random >= 360) {
      var_45bddd538ab6ed1b.i_random -= 360;
    }

    var_45bddd538ab6ed1b.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bddd538ab6ed1b.i_random, 0));
    var_45bddd538ab6ed1b function_92558e2048ced142();
    var_45bddd538ab6ed1b setscriptablepartstate("<dev string:x532>", "<dev string:x570>");
    scr_static thread redeploy_drone_relocate();
    wait 6;
    var_45bdde538ab6ef4e redeploy_drone_relocate();
    wait 6;
    var_45bdde538ab6ef4e.i_random = var_45bddd538ab6ed1b.i_random + randomintrange(90, 270);

    if(var_45bdde538ab6ef4e.i_random >= 360) {
      var_45bdde538ab6ef4e.i_random -= 360;
    }

    var_45bdde538ab6ef4e.origin = scr_static.origin + 5500 * anglesToForward((0, var_45bdde538ab6ef4e.i_random, 0));
    var_45bdde538ab6ef4e function_92558e2048ced142();
    var_45bdde538ab6ef4e setscriptablepartstate("<dev string:x532>", "<dev string:x570>");
  }
}

function function_824ce39a43f46e7(instance, time) {
  wait time;
  instance redeploy_drone_destroyed();
}

function function_92558e2048ced142() {
  self setscriptablepartstate("<dev string:x579>", "<dev string:x588>");
  self setscriptablepartstate("<dev string:x594>", "<dev string:x570>");
  self setscriptablepartstate("<dev string:x5ad>", "<dev string:x570>");
  self.b_occupied = 0;
  weapons::function_d5eafafe8f6a97bf(self);
  function_a8470b55ba93350();
}

function function_65401ca948591d1e() {
  self.var_64eddca1e356cd88 = (0, 1, 0);
  function_24c539ca7be1d0ca();
}

function function_a8470b55ba93350() {
  self.var_64eddca1e356cd88 = (1, 1, 0);
  function_24c539ca7be1d0ca();
}

function function_7a2988a0d2d64f3b() {
  self.var_64eddca1e356cd88 = (0, 1, 1);
  function_24c539ca7be1d0ca();
}

function function_40b374f871ce7b65() {
  self.var_64eddca1e356cd88 = (0, 0, 1);
  function_24c539ca7be1d0ca();
}

function function_21f17ba620ead39e() {
  self.var_64eddca1e356cd88 = (1, 0, 0);
  function_24c539ca7be1d0ca();
}

function function_205ac32211ef7d20() {
  self.var_64eddca1e356cd88 = (1, 0.5, 0);
  function_24c539ca7be1d0ca();
}

function function_24c539ca7be1d0ca() {
  if(!getdvarint(@ "scr_debug_redeploy_drones", 0)) {
    return;
  }

  self notify(#"hash_abc48242bb8f578f");
  debug::sphere(self, 100, self.var_64eddca1e356cd88, undefined, "<dev string:x24>", "<dev string:x4c>");
  debug::line(self, self.origin - (0, 0, 2700), self.var_64eddca1e356cd88, undefined, "<dev string:x24>", "<dev string:x4c>");
}

# /