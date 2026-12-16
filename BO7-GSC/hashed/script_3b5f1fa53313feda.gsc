/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b5f1fa53313feda.gsc
**********************************************/

#using script_208a12cbcccbfa63;
#using script_2bf5529af94c9a0;
#using scripts\mp\gametypes\frune_free_run_evo.gsc;
#using script_791d33f366fa4602;
#using scripts\common\callbacks;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_compass;
#using scripts\common\vehicle_damage;
#using scripts\common\vehicle_interact;
#using scripts\common\vehicle_tracking;
#using scripts\common\weapon;
#using scripts\mp\equipment;
#using scripts\mp\hud_message;
#using scripts\mp\parachute;

#namespace namespace_c41f357b2d127aee;

function init() {
  level endon(#"game_ended");
  utility::flag_wait("equipment_initialized");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_ead9a471818e10f8 = getdvarint(@ "hash_ce76be92437dc326", var_cc391870082dcf41.var_2fbbb592a4127a39.var_903e2b05d5c9ce3d ?? 1);
  parachute::initparachutedvars();
  function_af36cac9d0867dc5();
  function_7165fac663c3bbad();
  function_3afe7242ec69f93c();
  level callback::add(#"grenade_fire", &grenade_fire);

  var_579f0804528a0dd2 = "<dev string:x24>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x42>", "<dev string:x51>", &function_ee76c11f06780c35, var_579f0804528a0dd2, "<dev string:x55>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x5a>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x81>", "<dev string:x51>", &function_f2dc1a1a59e6ca5c, var_579f0804528a0dd2, "<dev string:x55>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x92>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xbc>", "<dev string:x51>", &function_20e56e4583dc6f39, var_579f0804528a0dd2, "<dev string:x55>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:xd2>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:xfd>", "<dev string:x51>", &function_79ce3097593244a9, var_579f0804528a0dd2, "<dev string:x55>", undefined);
  }

  var_579f0804528a0dd2 = "<dev string:x112>";
  var_32dbca3143d9c4a5 = level.sharedfuncs[#"hash_dc8d8b18febade9c"][#"hash_2a9f06e9d236cf89"];

  if(isDefined(var_32dbca3143d9c4a5)) {
    level[[var_32dbca3143d9c4a5]]("<dev string:x133>", "<dev string:x51>", &function_73c02a986e15c740, var_579f0804528a0dd2, "<dev string:x55>", undefined);
  }

  level notify(#"hash_f75c923c050b621d");
}

function private function_7165fac663c3bbad() {
  var_f8e00a304610b3b6 = getEntArray("pickup", "script_noteworthy");

  foreach(pickup in var_f8e00a304610b3b6) {
    var_ebe4e3659946d8df = pickup.script_label == "motorcycle";
    var_8cc66fec530acb5f = pickup.script_objective == "remove_motorcycle";
    var_b07f3a3d6c5ba158 = pickup.script_label == "wingsuit";
    isequipment = equipment_mp::isequipment(pickup.script_label);
    var_e99eaef8842a6200 = utility::getStruct(pickup.target, "targetname");
    groundresult = function_dd0db1ba44ccf570(var_e99eaef8842a6200.origin, var_e99eaef8842a6200.angles);
    scriptable = spawnscriptable("mp_sat_free_run_evo_pickup", groundresult.position, groundresult.angles);
    modelpart = function_18afec90da10540e(pickup.script_parameters);
    var_7c3b92b7428f4a0d = function_355da31eba541753(pickup.script_parameters);
    pickup.var_55309bec4b854c42 = {
      #itemname: pickup.script_label ?? "", #isequipment: isequipment, #var_b07f3a3d6c5ba158: var_b07f3a3d6c5ba158, #var_8cc66fec530acb5f: var_8cc66fec530acb5f, #var_ebe4e3659946d8df: var_ebe4e3659946d8df, #var_7c3b92b7428f4a0d: var_7c3b92b7428f4a0d, #modelpart: modelpart, #scriptable: scriptable, #var_6ab40aa8be0ed609: pickup
    };
    scriptable utility::function_32b24db3127bff40(modelpart, #"idle");
    function_39452db4a26a0b01(pickup.var_55309bec4b854c42);
    trigger::makeenterexittrigger(pickup, &function_b3f0339fb0a4c7ac, &function_fece5436aeb3b032);
  }
}

function private function_dd0db1ba44ccf570(position, angles) {
  startposition = position + (0, 0, 50);
  endposition = position + (0, 0, -50);
  contents = physics_createcontents(["physicscontents_aiclip", "physicscontents_glass", "physicscontents_vehicle", "physicscontents_water"]);
  result = trace::sphere_trace(startposition, endposition, 10, undefined, contents);

  if(result["hittype"] == "hittype_none") {
    groundposition = position;
    var_7c32f5900d7c88fd = angles;
  } else {
    groundposition = result["position"];
    var_7c32f5900d7c88fd = generateaxisanglesfromupvector(result["normal"], angles);
  }

  logprint("<dev string:x145>" + position + "<dev string:x150>" + groundposition + "<dev string:x161>");

  return {
    #angles: var_7c32f5900d7c88fd, #position: groundposition
  };
}

function private function_355da31eba541753(params) {
  if(!params) {
    return 1;
  }

  switch (params) {
    case #"hash_e0ab8121710cb5fe":
      return 0;
    default:
      return 1;
  }
}

function private function_18afec90da10540e(params) {
  if(!params) {
    return #"pistol";
  }

  switch (params) {
    case #"hash_e0ab8121710cb5fe":
      return #"motorcycle";
    case #"hash_8188d7d9ca79f635":
      return #"wingsuit";
    case #"hash_ae279455b66a158c":
      return #"wingsuit_nobase";
    case #"hash_16cd760e0326c848":
      return #"pistol";
    case #"hash_51a4f48532822a9c":
      return #"ar";
    case #"hash_cc0002dee5de3520":
      return #"smg";
    case #"hash_8a6b24761cfa1343":
      return #"smg_nobase";
    case #"hash_b487f80c4a23b46b":
      return #"shotgun";
    case #"hash_45367d77feb5acc7":
      return #"ballisticknife";
    case #"hash_8a4886e4eef091b6":
      return #"grapple";
    case #"hash_ee7e29433727e9d9":
      return #"grapple_nobase";
    case #"hash_5cb80d05093ce74f":
      return #"grenadelauncher";
    default:
      assertmsg("<dev string:x164>");
      return #"pistol";
  }
}

function private function_39452db4a26a0b01(var_55309bec4b854c42) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_f8e00a304610b3b6)) {
    var_cc391870082dcf41.var_f8e00a304610b3b6 = [];
  }

  var_cc391870082dcf41.var_f8e00a304610b3b6[var_cc391870082dcf41.var_f8e00a304610b3b6.size] = var_55309bec4b854c42;
}

function private function_3afe7242ec69f93c() {
  var_83e2b0ac466a281e = getEntArray("temp_clear_loadout", "script_noteworthy");

  foreach(trigger in var_83e2b0ac466a281e) {
    trigger thread function_6ddc7b5b564fd80c();
  }
}

function private function_47f57f55a7b21d59(var_8aed0568bba4554a) {
  targetplayer = namespace_ded8111a82138b68::function_689377905ae386ba(var_8aed0568bba4554a);

  if(!targetplayer && isalive(var_8aed0568bba4554a) && isPlayer(var_8aed0568bba4554a)) {
    targetplayer = var_8aed0568bba4554a;
  }

  return targetplayer;
}

function private function_6ddc7b5b564fd80c() {
  level endon(#"game_ended");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    self waittill(#"trigger", var_8aed0568bba4554a);
    targetplayer = function_47f57f55a7b21d59(var_8aed0568bba4554a);

    if(!targetplayer) {
      continue;
    }

    function_b90bc384cbf8537a(targetplayer, var_cc391870082dcf41.emptyloadout);
  }
}

function function_1801310b8744ec73(zoneindex, var_9edcb06427e136cc) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_d0140de3a3dd8bc0[zoneindex][var_9edcb06427e136cc]) {
    return var_cc391870082dcf41.var_d0140de3a3dd8bc0[zoneindex][var_9edcb06427e136cc];
  }

  assertmsg("<dev string:x186>" + zoneindex + "<dev string:x1aa>" + var_9edcb06427e136cc);
  return var_cc391870082dcf41.emptyloadout;
}

function private function_364f0b9c79dbcd7d(zoneindex, var_9edcb06427e136cc, loadout) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_d0140de3a3dd8bc0[zoneindex])) {
    var_cc391870082dcf41.var_d0140de3a3dd8bc0[zoneindex] = [];
  }

  var_cc391870082dcf41.var_d0140de3a3dd8bc0[zoneindex][var_9edcb06427e136cc] = loadout;
}

function function_b90bc384cbf8537a(player, currentloadout) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_23a26c9f664b6db2) {
    return;
  }

  if(currentloadout.equipment.motorcycle) {
    function_8e86fdaac3c0ddf6(player);
  } else {
    function_a250bbf53925ba8f(player);
  }

  if(currentloadout.equipment.Wingsuit) {
    function_fab6ca1b33c459a1(player);
  } else {
    function_12d19bf2de37e954(player);
  }

  if(currentloadout.equipment.lethal) {
    function_a0893f97810aa85b(player, currentloadout.equipment.lethal);
  } else {
    function_fdded9a4f276c824(player);
  }

  if(currentloadout.equipment.tactical) {
    function_a0893f97810aa85b(player, currentloadout.equipment.tactical);
  } else {
    function_ebc318f881f86d1b(player);
  }

  if(currentloadout.weapons.weaponprimary) {
    giveweaponpickup(player, currentloadout.weapons.weaponprimary);
  } else {
    function_4041d647f84d8284(player);
  }

  if(currentloadout.weapons.weaponprimary && player getcurrentweapon() != currentloadout.weapons.weaponprimary) {
    player switchtoweaponimmediate(currentloadout.weapons.weaponprimary);
  }
}

function function_b51d5e13aaac51cf(player) {
  function_453dc4fee393c18c(player);
  function_90f530e92794426c(player);
  function_a3ee9703ea9da3ee(player);
}

function private function_c9696336ee100d71(player, weaponname) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!isDefined(var_cc391870082dcf41.var_22a981e92c5964b)) {
    var_cc391870082dcf41.var_22a981e92c5964b = [];
  }

  if(!isDefined(var_cc391870082dcf41.var_22a981e92c5964b[weaponname])) {
    var_cc391870082dcf41.var_22a981e92c5964b[weaponname] = weapon::buildweapon(weaponname);
  }

  giveweaponpickup(player, var_cc391870082dcf41.var_22a981e92c5964b[weaponname]);
}

function private giveweaponpickup(player, weapon) {
  if(player.current_weapon && player.current_weapon != weapon) {
    player takeweapon(player.current_weapon);
  }

  if(!player hasweapon(weapon)) {
    player utility::function_32b24db3127bff40(#"frune_equipment_pickup_weapon", #"on");
    player giveweapon(weapon);
    player inventory_utility::_switchtoweaponimmediate(weapon);
    player.current_weapon = weapon;
    player thread function_f519d0f7cbdce61b();
  }
}

function private function_4041d647f84d8284(player) {
  if(!player.current_weapon) {
    return;
  }

  player takeweapon(player.current_weapon);
  var_aee4a26061377908 = weapon::buildweapon("t10_me_fists");
  player inventory_utility::_switchtoweaponimmediate(var_aee4a26061377908);
  player.current_weapon = undefined;
}

function private function_a0893f97810aa85b(player, equipmentname) {
  if(!player) {
    return;
  }

  var_15d6b1f0804a8a02 = player equipment_mp::hasequipment(equipmentname);

  if(var_15d6b1f0804a8a02) {
    return;
  }

  if(equipmentname == "equip_grappling_hook") {
    player hud_message::showsplash("free_run_grappling_hook_acquired", undefined, undefined, undefined, undefined, undefined, 1);
    player thread function_24012f7ecccc24fa();
  }

  player utility::function_32b24db3127bff40(#"frune_equipment_pickup_grapple", #"on");
  equipmentslot = level.equipment.table[equipmentname].defaultslot;
  player equipment_mp::giveequipment(equipmentname, equipmentslot);
  player thread function_f519d0f7cbdce61b();
}

function private function_fdded9a4f276c824(player) {
  player equipment_mp::takeequipment("primary");
}

function private function_ebc318f881f86d1b(player) {
  player equipment_mp::takeequipment("secondary");
}

function private function_26ebb630b1b2ed88(params) {
  if(isPlayer(self)) {
    self.operatorcustomization.suit = "sat_wingsuit_mp_frune";
  }
}

function function_1c6d21480ed20b1f(player) {
  level endon(#"game_ended");
  player callback::add(#"hash_1c82c96d0d334fcc", &function_26ebb630b1b2ed88);

  while(player) {
    player waittill(#"skydive_deployparachute");

    if(!player) {
      return;
    }

    if(player.suit == "sat_wingsuit_mp_frune") {
      player attach(%"c_sat_gear_wingsuit_flaps_01");
      player thread parachute::infilparachutevfx(1, 0);
    }

    var_7fc83b11ade25e3f = ["skydive_end", "last_stand_enter", "death_or_disconnect"];

    if(getdvarint(@ "hash_511a0b121e17b192", 1) == 1) {
      var_7fc83b11ade25e3f[var_7fc83b11ade25e3f.size] = "skydive_touch";
    }

    player utility::waittill_any_in_array(var_7fc83b11ade25e3f);

    if(!player) {
      return;
    }

    if(player.suit == "sat_wingsuit_mp_frune") {
      player detach(%"c_sat_gear_wingsuit_flaps_01");
      player setshowcontrail(0);
    }

    if(player.inlaststand) {
      player skydive_interrupt();
    }
  }
}

function private function_8e86fdaac3c0ddf6(player) {
  if(player.var_1ae950ea7671389d.var_c2ea31f6a8695e8e) {
    return;
  }

  player.var_1ae950ea7671389d.var_c2ea31f6a8695e8e = 1;
  player utility::function_32b24db3127bff40(#"frune_equipment_pickup_motorcycle", #"on");
  spawndata = {
    #vehicletype: "veh_sat_derived_port_civ_lnd_dirt_bike", #script_vehicleref: "veh_sat_civ_lnd_dirt_bike_mp", #script_vehiclebundle: % "hash_d82d59c77d9522c", #modelname: "xcomp_veh_sat_civ_triumph_motorcycle_tf250x_mpx_vehphys", #angles: player.angles, #origin: player.origin
  };
  player.spawnedvehicle = vehicle::default_spawn(spawndata.script_vehiclebundle, spawndata, undefined);
  player.spawnedvehicle.owningplayer = player;
  player usevehicle(player.spawnedvehicle, 0, 0);
}

function private function_a250bbf53925ba8f(player) {
  player.var_1ae950ea7671389d.var_c2ea31f6a8695e8e = 0;

  if(!player.spawnedvehicle) {
    return;
  }

  player.spawnedvehicle vehicle_damage::set_can_damage(0);
  player leavevehicle(1);
  player.spawnedvehicle vehicle_damage::clear_visuals(undefined, undefined, 1);
  player.spawnedvehicle setscriptablepartstate("visibility", "hide", 0);
  player.spawnedvehicle stopsounds();
  vehicle_compass::vehicle_hide(player.spawnedvehicle);
  vehicle_damage::deregister_instance(player.spawnedvehicle);
  vehicle_interact::deregister_instance(player.spawnedvehicle);
  vehicle_tracking::deregister_instance(player.spawnedvehicle);
  player.spawnedvehicle delete();
}

function private function_fab6ca1b33c459a1(player) {
  if(player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5) {
    return;
  }

  player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 = 1;
  player.redeployenabled = 1;
  player function_197ef48187159d23();
  player skydive_setdeploymentstatus(1);
  player skydive_setbasejumpingstatus(1);
  player utility::function_32b24db3127bff40(#"frune_equipment_pickup_wingsuit", #"on");
  player.suit = "sat_wingsuit_mp_frune";
  player.operatorcustomization.suit = "sat_wingsuit_mp_frune";
}

function private function_12d19bf2de37e954(player) {
  player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5 = 0;
  player.redeployenabled = 0;

  if(game[#"hash_afc5977efa9bd5cf"].var_ead9a471818e10f8) {
    player skydive_end();
  }

  player function_197ef48187159d23();
  player skydive_setdeploymentstatus(0);
  player skydive_setbasejumpingstatus(0);
}

function private grenade_fire(grenadedata) {
  grenade = grenadedata.grenade;

  if(!function_defe58d54b682791(grenade.weapon_object)) {
    return;
  }

  grenade thread function_81a9f9ccf5d3d62e(grenade, grenade.owner, grenade.owner.var_1ae950ea7671389d.var_2da2754256feb51b);
}

function private function_defe58d54b682791(weaponobj) {
  if(weaponobj.basenamehash == game[#"hash_afc5977efa9bd5cf"].var_82c3f40c0ed6f25f.weapons.weaponprimary.basenamehash || weaponobj.basenamehash == game[#"hash_afc5977efa9bd5cf"].var_eb5dc2a843311e64.weapons.weaponprimary.basenamehash) {
    return true;
  }

  return false;
}

function private function_81a9f9ccf5d3d62e(grenade, player, var_8b9f5a3a6252169f) {
  level endon(#"game_ended");
  level endon(#"death");
  grenade utility::waittill_any("death", "explode");

  if(!player || !grenade) {
    return;
  }

  targets = getscriptablearrayinradius("scriptable_mp_sat_freerun_shootable_target_01", #classname, grenade.origin, 275);

  foreach(var_cce31447a65d6340 in targets) {
    var_cce31447a65d6340 dodamage(100, grenade.origin, player, grenade, "MOD_PROJECTILE");
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(var_cc391870082dcf41.var_8fceacfe2db23d8) {
    if(!isDefined(var_cc391870082dcf41.var_7ff75fa6d306a5f7)) {
      var_cc391870082dcf41.var_7ff75fa6d306a5f7 = {
        #var_66cd14fb5e14376d: [], #var_54e41a2e54804f00: 0
      };
    }

    var_a392af05157b4998 = var_cc391870082dcf41.var_7ff75fa6d306a5f7;
    var_a392af05157b4998.var_54e41a2e54804f00 = (var_a392af05157b4998.var_54e41a2e54804f00 + 1) % 5;
    var_a392af05157b4998.var_66cd14fb5e14376d[var_a392af05157b4998.var_54e41a2e54804f00] = grenade.origin;
  }

  if(!var_8b9f5a3a6252169f) {
    return;
  }

  var_36424711de9aaaa5 = player.origin - grenade.origin;
  distancetoplayer = length(var_36424711de9aaaa5);
  var_f0b7174bef3b9406 = 1 - distancetoplayer / 300;

  if(var_f0b7174bef3b9406 > 0) {
    player function_a4a572d8d09b0f46();
    player setOrigin(player.origin + (0, 0, 20));
    var_c9c6eb28130f5089 = 500 + var_f0b7174bef3b9406 * 600;
    var_48986a47daa8a612 = vectorNormalize(var_36424711de9aaaa5);
    player knockback(var_48986a47daa8a612, var_c9c6eb28130f5089, 1);
  }
}

function private function_348163df00acd739(trigger, ent) {
  if(!isDefined(trigger.var_e59ed3bd8a6a3176)) {
    trigger.var_e59ed3bd8a6a3176 = [];
  }

  entnum = utility::get_entity_number(ent);

  if(!isDefined(entnum)) {
    return;
  }

  if(!arraycontains(trigger.var_e59ed3bd8a6a3176, entnum)) {
    trigger.var_e59ed3bd8a6a3176[trigger.var_e59ed3bd8a6a3176.size] = entnum;
  }
}

function private function_34cd62ca09e001bc(trigger, ent) {
  if(!isDefined(trigger.var_e59ed3bd8a6a3176)) {
    trigger.var_e59ed3bd8a6a3176 = [];
  }

  entnum = utility::get_entity_number(ent);

  if(!isDefined(entnum)) {
    return;
  }

  trigger.var_e59ed3bd8a6a3176 = arrayremove(trigger.var_e59ed3bd8a6a3176, entnum);
}

function private function_49786ced3997725f(trigger) {
  return trigger.var_e59ed3bd8a6a3176.size ?? 0;
}

function private function_ab337e4c7f76e817(trigger, ent) {
  switch (trigger.var_55309bec4b854c42.var_7c3b92b7428f4a0d) {
    case 0:
      if(trigger.var_55309bec4b854c42.var_7c3b92b7428f4a0d == 0) {
        function_348163df00acd739(trigger, ent);
      }

      trigger.var_55309bec4b854c42.scriptable utility::function_32b24db3127bff40(trigger.var_55309bec4b854c42.modelpart, #"active_hold");
      break;
    case 1:
    default:
      trigger.var_55309bec4b854c42.scriptable utility::function_32b24db3127bff40(trigger.var_55309bec4b854c42.modelpart, #"active");
      break;
  }
}

function private function_296b86e4d5bab9ad(trigger, ent) {
  switch (trigger.var_55309bec4b854c42.var_7c3b92b7428f4a0d) {
    case 0:
      function_34cd62ca09e001bc(trigger, ent);
      var_10de89af071e02f6 = function_49786ced3997725f(trigger);

      if(var_10de89af071e02f6 == 0) {
        trigger.var_55309bec4b854c42.scriptable utility::function_32b24db3127bff40(trigger.var_55309bec4b854c42.modelpart, #"idle");
      }

      break;
    case 1:
    default:
      break;
  }
}

function private function_b3f0339fb0a4c7ac(var_b37d5221d1f6697a, trigger) {
  if(!trigger.var_55309bec4b854c42) {
    assertmsg("<dev string:x1b8>");
    return;
  }

  function_ab337e4c7f76e817(trigger, var_b37d5221d1f6697a);
  targetplayer = function_47f57f55a7b21d59(var_b37d5221d1f6697a);

  if(!targetplayer) {
    return;
  }

  if(trigger.var_55309bec4b854c42.var_ebe4e3659946d8df) {
    function_8e86fdaac3c0ddf6(targetplayer);
  }

  if(trigger.var_55309bec4b854c42.var_8cc66fec530acb5f) {
    function_a250bbf53925ba8f(targetplayer);
  }

  if(trigger.var_55309bec4b854c42.var_b07f3a3d6c5ba158) {
    targetplayer notify(#"hash_2d24f0b2e15c3f12");
    function_fab6ca1b33c459a1(targetplayer);
    return;
  }

  if(trigger.var_55309bec4b854c42.isequipment) {
    function_a0893f97810aa85b(targetplayer, trigger.var_55309bec4b854c42.itemname);
    return;
  }

  customweapon = function_e3eeb7d2c1528535(trigger.var_55309bec4b854c42.itemname);

  if(customweapon) {
    giveweaponpickup(targetplayer, customweapon);
    return;
  }

  function_c9696336ee100d71(targetplayer, trigger.var_55309bec4b854c42.itemname);
}

function private function_fece5436aeb3b032(var_b37d5221d1f6697a, trigger) {
  if(!trigger.var_55309bec4b854c42) {
    assertmsg("<dev string:x1b8>");
    return;
  }

  function_296b86e4d5bab9ad(trigger, var_b37d5221d1f6697a);
}

function private function_e3eeb7d2c1528535(param) {
  switch (param) {
    case #"hash_900cb96c552c5e8e":
      weapon = game[#"hash_afc5977efa9bd5cf"].var_c658a318d920d8ed.weapons.weaponprimary;
      return weapon;
    case #"hash_fa18d2f6bd57925a":
      weapon = game[#"hash_afc5977efa9bd5cf"].var_9ecf1539feaf04ec.weapons.weaponprimary;
      return weapon;
    case #"hash_23209741b93850b5":
      weapon = game[#"hash_afc5977efa9bd5cf"].var_9b95e6efd8e1335c.weapons.weaponprimary;
      return weapon;
    case #"hash_719417cb1de832b6":
      weapon = game[#"hash_afc5977efa9bd5cf"].var_895fb66c4943c90b.weapons.weaponprimary;
      return weapon;
    case #"hash_8bee78c0cf0771d9":
      weapon = game[#"hash_afc5977efa9bd5cf"].var_82c3f40c0ed6f25f.weapons.weaponprimary;
      return weapon;
    default:
      return;
  }
}

function private function_24012f7ecccc24fa() {
  self notify(#"hash_3f3a6c5f56984c3c");
  self endon(#"hash_3f3a6c5f56984c3c");
  level endon(#"game_ended");
  self endon(#"disconnect");
  result = utility::waittill_any_timeout(3, "frun_killzone_death");

  if(result == "frun_killzone_death") {
    hud_message::function_c7ef9b0007b5092d();
    hud_message::function_cb764616620ad77();
  }
}

function private function_f519d0f7cbdce61b() {
  level endon(#"game_ended");
  self setclientomnvar("ui_free_run_show_item_equip", 1);
  wait 1;

  if(!self) {
    return;
  }

  self setclientomnvar("ui_free_run_show_item_equip", 0);
}

function function_3abb5b856fc03d10() {
  level endon(#"game_ended");
  self endon(#"disconnect");

  while(self) {
    primaryweapons = self getweaponslistprimaries();

    foreach(weapon in primaryweapons) {
      self givemaxammo(weapon);
      self setweaponammostock(weapon, weaponmaxammo(weapon));
    }

    var_21af518b3014328a = self getweaponslistitems();

    foreach(weapon in var_21af518b3014328a) {
      self setweaponammoclip(weapon, weapon.clipsize);
      self cancelreload();
    }

    wait 1;
  }
}

function private function_a3ee9703ea9da3ee(player) {
  if(!player) {
    return;
  }

  if(!player.current_weapon) {
    return;
  }

  player setweaponammoclip(player.current_weapon, player.current_weapon.clipsize);
  player cancelreload();
}

function function_453dc4fee393c18c(player) {
  if(!player) {
    return;
  }

  equipmentname = player.var_1ae950ea7671389d.var_caed4acc269c7041.equipment.tactical;

  if(!equipmentname) {
    return;
  }

  equipmentslot = level.equipment.table[equipmentname].defaultslot;
  player equipment_mp::takeequipment(equipmentslot);
  player equipment_mp::giveequipment(equipmentname, equipmentslot);
  player thread function_f519d0f7cbdce61b();
}

function private function_90f530e92794426c(player) {
  if(!player) {
    return;
  }

  tactical = player.var_1ae950ea7671389d.var_caed4acc269c7041.equipment.tactical;

  if(!tactical) {
    return;
  }

  hasequipment = player equipment_mp::hasequipment(tactical);

  if(!hasequipment) {
    return;
  }

  player notify("halt_ammo_increment_" + tactical);
  player.var_1ae950ea7671389d.var_7a42da03265f33d8 = 0;
  equipmentslot = level.equipment.table[tactical].defaultslot;
  weaponobj = player equipment_mp::function_65267b7e18646851(equipmentslot);
  stockmax = weaponmaxammo(weaponobj);
  player equipment_mp::setequipmentammo(tactical, stockmax);
}

function function_35a441a1867a3b39(player) {
  self notify(#"hash_f195044fb29e4207");
  self endon(#"hash_f195044fb29e4207");
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  if(!var_cc391870082dcf41.var_aa4094dbfbb439f1) {
    return;
  }

  level endon(#"game_ended");
  player endon(#"disconnect");

  if(!isDefined(player.var_1ae950ea7671389d.var_7a42da03265f33d8)) {
    player.var_1ae950ea7671389d.var_7a42da03265f33d8 = 0;
  }

  while(player) {
    var_df13804dd2917a58 = equipment_mp::function_65267b7e18646851("secondary");

    if(var_df13804dd2917a58) {
      var_3bee1189f2defb9c = equipment_mp::function_fdc4a655fbde0dec(var_df13804dd2917a58.basenamehash);
      stockmax = weaponmaxammo(var_df13804dd2917a58);
      ammo = player getammocount(var_df13804dd2917a58);
      var_2abdee1d030e1d32 = ammo + player.var_1ae950ea7671389d.var_7a42da03265f33d8;

      if(var_2abdee1d030e1d32 < stockmax) {
        player.var_1ae950ea7671389d.var_7a42da03265f33d8 += 1;
        player thread function_5c63162780da56c5(player, var_3bee1189f2defb9c, var_cc391870082dcf41.var_cdcc4702644fb40d, var_cc391870082dcf41.var_b6baa88473a824e1);
      }
    }

    wait 0.1;
  }
}

function private function_5c63162780da56c5(player, equipmentref, delayseconds, incrementamount) {
  player endon("halt_ammo_increment_" + equipmentref);
  wait delayseconds;

  if(!player.var_1ae950ea7671389d.var_7a42da03265f33d8) {
    return;
  }

  player.var_1ae950ea7671389d.var_7a42da03265f33d8 -= 1;

  if(!player equipment_mp::hasequipment(equipmentref)) {
    return;
  }

  currammo = equipment_mp::getequipmentammo(equipmentref);
  player equipment_mp::setequipmentammo(equipmentref, currammo + incrementamount);
}

function private function_af36cac9d0867dc5() {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_d0140de3a3dd8bc0 = [];

  if(!isDefined(var_cc391870082dcf41.var_42d571237e382000)) {
    var_cc391870082dcf41.var_42d571237e382000 = [];
  }

  var_b058c14dcdd7c9ce = weapon::buildweapon("sat_pi_alcor_mp");
  var_6667c234859a81d5 = [function_2e5ecdd8ac47f308(var_b058c14dcdd7c9ce, "scope")[3], function_2e5ecdd8ac47f308(var_b058c14dcdd7c9ce, "muzzle")[3]];
  var_b058c14dcdd7c9ce = var_b058c14dcdd7c9ce withattachments(var_6667c234859a81d5);
  var_c0ebc28939e578d = weapon::buildweapon("sat_sh_shepherd_mp");
  var_3eeda5bffd1c68da = [function_2e5ecdd8ac47f308(var_c0ebc28939e578d, "scope")[3], function_2e5ecdd8ac47f308(var_c0ebc28939e578d, "frontpiece")[2], function_2e5ecdd8ac47f308(var_c0ebc28939e578d, "magazine")[2], function_2e5ecdd8ac47f308(var_c0ebc28939e578d, "reargrip")[3], function_2e5ecdd8ac47f308(var_c0ebc28939e578d, "backpiece")[3]];
  var_c0ebc28939e578d = var_c0ebc28939e578d withattachments(var_3eeda5bffd1c68da);
  var_2fc221b953f49fa0 = weapon::buildweapon("sat_sm_gecko_mp");
  var_300c8e6b260b097b = [function_2e5ecdd8ac47f308(var_2fc221b953f49fa0, "scope")[3], function_2e5ecdd8ac47f308(var_2fc221b953f49fa0, "magazine")[3], function_2e5ecdd8ac47f308(var_2fc221b953f49fa0, "reargrip")[1], function_2e5ecdd8ac47f308(var_2fc221b953f49fa0, "underbarrel")[4], function_2e5ecdd8ac47f308(var_2fc221b953f49fa0, "muzzle")[2], function_2e5ecdd8ac47f308(var_2fc221b953f49fa0, "dynamic")[3]];
  var_2fc221b953f49fa0 = var_2fc221b953f49fa0 withattachments(var_300c8e6b260b097b);
  var_5c5d3505f7a5f49d = weapon::buildweapon("sat_ar_macaw_mp");
  var_3bd190ad4811346 = [function_2e5ecdd8ac47f308(var_5c5d3505f7a5f49d, "scope")[2], function_2e5ecdd8ac47f308(var_5c5d3505f7a5f49d, "magazine")[1], function_2e5ecdd8ac47f308(var_5c5d3505f7a5f49d, "frontpiece")[2], function_2e5ecdd8ac47f308(var_5c5d3505f7a5f49d, "reargrip")[4], function_2e5ecdd8ac47f308(var_5c5d3505f7a5f49d, "backpiece")[1], function_2e5ecdd8ac47f308(var_5c5d3505f7a5f49d, "conversionkit")[2]];
  var_5c5d3505f7a5f49d = var_5c5d3505f7a5f49d withattachments(var_3bd190ad4811346);
  var_c2a3c27a7fa24c1a = weapon::buildweapon("sat_ks_warmachine");
  var_ab5195cdb98e80fd = weapon::buildweapon("sat_sl_nembus");
  var_bd93f0b3b343852 = "equip_grappling_hook";
  weaponnone = {
    #weaponprimary: 0
  };
  var_6b760172e38ad2d = {
    #weaponprimary: var_b058c14dcdd7c9ce
  };
  var_28ac538bcdaaf674 = {
    #weaponprimary: var_c0ebc28939e578d
  };
  var_fd79ecb2cedda93b = {
    #weaponprimary: var_2fc221b953f49fa0
  };
  var_9cb3bb6c9f533f78 = {
    #weaponprimary: var_5c5d3505f7a5f49d
  };
  var_b383665c73a24c08 = {
    #weaponprimary: var_ab5195cdb98e80fd
  };
  var_93f0ca9186640ad9 = {
    #weaponprimary: var_c2a3c27a7fa24c1a
  };
  equipmentnone = {
    #motorcycle: 0, #Wingsuit: 0, #lethal: 0, #tactical: 0
  };
  var_aab823b170bab38d = {
    #motorcycle: 0, #Wingsuit: 0, #lethal: 0, #tactical: var_bd93f0b3b343852
  };
  var_5a996c68e798e924 = {
    #motorcycle: 0, #Wingsuit: 1, #lethal: 0, #tactical: 0
  };
  var_eb689d920e939a93 = {
    #motorcycle: 1, #Wingsuit: 0, #lethal: 0, #tactical: 0
  };
  empty = {
    #equipment: equipmentnone, #weapons: weaponnone, #debugname: #"empty"};
  var_cc391870082dcf41.var_895fb66c4943c90b = {
    #equipment: equipmentnone, #weapons: var_6b760172e38ad2d, #debugname: #"pistol"};
  var_cc391870082dcf41.var_9b95e6efd8e1335c = {
    #equipment: equipmentnone, #weapons: var_28ac538bcdaaf674, #debugname: #"shotgun"};
  var_cc391870082dcf41.var_c658a318d920d8ed = {
    #equipment: equipmentnone, #weapons: var_fd79ecb2cedda93b, #debugname: #"smg"};
  var_cc391870082dcf41.var_9ecf1539feaf04ec = {
    #equipment: equipmentnone, #weapons: var_9cb3bb6c9f533f78, #debugname: #"rifle"};
  var_cc391870082dcf41.var_82c3f40c0ed6f25f = {
    #equipment: equipmentnone, #weapons: var_93f0ca9186640ad9, #debugname: #"warmachine"};
  var_cc391870082dcf41.var_eb5dc2a843311e64 = {
    #equipment: equipmentnone, #weapons: var_b383665c73a24c08, #debugname: #"grenadelauncher"};
  var_a2aef078edf84600 = {
    #equipment: var_aab823b170bab38d, #weapons: var_9cb3bb6c9f533f78, #debugname: #"hash_7197cf2b04e0785d"};
  var_9f1ab975ae8146 = {
    #equipment: var_aab823b170bab38d, #weapons: var_fd79ecb2cedda93b, #debugname: #"hash_429e1df7b5cc1f09"};
  grapple = {
    #equipment: var_aab823b170bab38d, #weapons: weaponnone, #debugname: #"grapple"};
  Wingsuit = {
    #equipment: var_5a996c68e798e924, #weapons: weaponnone, #debugname: #"wingsuit"};
  motorcycle = {
    #equipment: var_eb689d920e939a93, #weapons: weaponnone, #debugname: #"motorcycle"};
  var_cc391870082dcf41.emptyloadout = empty;
  function_364f0b9c79dbcd7d(1, 1, empty);
  function_364f0b9c79dbcd7d(1, 2, empty);
  function_364f0b9c79dbcd7d(1, 3, empty);
  function_364f0b9c79dbcd7d(1, 4, empty);
  function_364f0b9c79dbcd7d(1, 5, empty);
  function_364f0b9c79dbcd7d(1, 6, empty);
  function_364f0b9c79dbcd7d(1, 7, empty);
  function_364f0b9c79dbcd7d(1, 8, empty);
  function_364f0b9c79dbcd7d(1, 9, empty);
  function_364f0b9c79dbcd7d(1, 10, empty);
  function_364f0b9c79dbcd7d(1, 11, empty);
  function_364f0b9c79dbcd7d(1, 12, empty);
  function_364f0b9c79dbcd7d(1, 13, empty);
  function_364f0b9c79dbcd7d(1, 14, empty);
  function_364f0b9c79dbcd7d(1, 15, empty);
  function_364f0b9c79dbcd7d(1, 16, empty);
  function_364f0b9c79dbcd7d(1, 17, Wingsuit);
  function_364f0b9c79dbcd7d(1, 18, Wingsuit);
  function_364f0b9c79dbcd7d(1, 19, empty);
  function_364f0b9c79dbcd7d(2, 1, empty);
  function_364f0b9c79dbcd7d(2, 2, empty);
  function_364f0b9c79dbcd7d(2, 3, empty);
  function_364f0b9c79dbcd7d(2, 4, empty);
  function_364f0b9c79dbcd7d(2, 5, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 6, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 7, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 8, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 9, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 10, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 11, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 12, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 13, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 14, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 15, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 16, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 17, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 18, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 19, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 20, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(2, 21, Wingsuit);
  function_364f0b9c79dbcd7d(2, 22, Wingsuit);
  function_364f0b9c79dbcd7d(2, 23, Wingsuit);
  function_364f0b9c79dbcd7d(2, 24, empty);
  function_364f0b9c79dbcd7d(3, 1, empty);
  function_364f0b9c79dbcd7d(3, 2, grapple);
  function_364f0b9c79dbcd7d(3, 3, grapple);
  function_364f0b9c79dbcd7d(3, 4, grapple);
  function_364f0b9c79dbcd7d(3, 5, grapple);
  function_364f0b9c79dbcd7d(3, 6, grapple);
  function_364f0b9c79dbcd7d(3, 7, grapple);
  function_364f0b9c79dbcd7d(3, 8, grapple);
  function_364f0b9c79dbcd7d(3, 9, grapple);
  function_364f0b9c79dbcd7d(3, 10, grapple);
  function_364f0b9c79dbcd7d(3, 11, grapple);
  function_364f0b9c79dbcd7d(3, 12, grapple);
  function_364f0b9c79dbcd7d(3, 13, grapple);
  function_364f0b9c79dbcd7d(3, 14, grapple);
  function_364f0b9c79dbcd7d(3, 15, grapple);
  function_364f0b9c79dbcd7d(3, 16, Wingsuit);
  function_364f0b9c79dbcd7d(3, 17, Wingsuit);
  function_364f0b9c79dbcd7d(3, 18, Wingsuit);
  function_364f0b9c79dbcd7d(3, 19, empty);
  function_364f0b9c79dbcd7d(4, 1, empty);
  function_364f0b9c79dbcd7d(4, 2, empty);
  function_364f0b9c79dbcd7d(4, 3, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 4, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 5, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 6, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 7, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 8, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 9, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 10, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 11, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 12, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 13, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 14, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 15, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 16, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(4, 17, empty);
  function_364f0b9c79dbcd7d(4, 18, Wingsuit);
  function_364f0b9c79dbcd7d(4, 19, Wingsuit);
  function_364f0b9c79dbcd7d(4, 20, Wingsuit);
  function_364f0b9c79dbcd7d(4, 21, empty);
  function_364f0b9c79dbcd7d(5, 1, empty);
  function_364f0b9c79dbcd7d(5, 2, empty);
  function_364f0b9c79dbcd7d(5, 3, empty);
  function_364f0b9c79dbcd7d(5, 4, empty);
  function_364f0b9c79dbcd7d(5, 5, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(5, 6, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(5, 7, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(5, 8, var_9f1ab975ae8146);
  function_364f0b9c79dbcd7d(5, 9, var_9f1ab975ae8146);
  function_364f0b9c79dbcd7d(5, 10, var_9f1ab975ae8146);
  function_364f0b9c79dbcd7d(5, 11, var_9f1ab975ae8146);
  function_364f0b9c79dbcd7d(5, 12, var_9f1ab975ae8146);
  function_364f0b9c79dbcd7d(5, 13, var_9f1ab975ae8146);
  function_364f0b9c79dbcd7d(5, 14, var_9f1ab975ae8146);
  function_364f0b9c79dbcd7d(5, 15, Wingsuit);
  function_364f0b9c79dbcd7d(5, 16, Wingsuit);
  function_364f0b9c79dbcd7d(5, 17, Wingsuit);
  function_364f0b9c79dbcd7d(5, 18, Wingsuit);
  function_364f0b9c79dbcd7d(5, 19, empty);
  function_364f0b9c79dbcd7d(6, 1, empty);
  function_364f0b9c79dbcd7d(6, 2, empty);
  function_364f0b9c79dbcd7d(6, 3, empty);
  function_364f0b9c79dbcd7d(6, 4, var_cc391870082dcf41.var_9b95e6efd8e1335c);
  function_364f0b9c79dbcd7d(6, 5, var_cc391870082dcf41.var_9b95e6efd8e1335c);
  function_364f0b9c79dbcd7d(6, 6, var_cc391870082dcf41.var_9b95e6efd8e1335c);
  function_364f0b9c79dbcd7d(6, 7, var_cc391870082dcf41.var_9b95e6efd8e1335c);
  function_364f0b9c79dbcd7d(6, 8, var_cc391870082dcf41.var_9b95e6efd8e1335c);
  function_364f0b9c79dbcd7d(6, 9, empty);
  function_364f0b9c79dbcd7d(6, 10, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(6, 11, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(6, 12, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(6, 13, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(6, 14, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(6, 15, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(6, 16, var_cc391870082dcf41.var_82c3f40c0ed6f25f);
  function_364f0b9c79dbcd7d(6, 17, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(6, 18, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(6, 19, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(6, 20, var_cc391870082dcf41.var_c658a318d920d8ed);
  function_364f0b9c79dbcd7d(6, 21, empty);
  function_364f0b9c79dbcd7d(7, 1, empty);
}

function private function_ee76c11f06780c35(host, args) {
  player = frune_free_run_evo::function_d660450ac1c6adde(host) ?? host;

  if(!isDefined(player)) {
    return;
  }

  player function_8e86fdaac3c0ddf6(player);
}

function private function_f2dc1a1a59e6ca5c(host, args) {
  player = frune_free_run_evo::function_d660450ac1c6adde(host) ?? host;

  if(!isDefined(player)) {
    return;
  }

  player function_a250bbf53925ba8f(player);
}

function private function_20e56e4583dc6f39(host, args) {
  player = frune_free_run_evo::function_d660450ac1c6adde(host) ?? host;

  if(!isDefined(player)) {
    return;
  }

  player.var_1ae950ea7671389d.var_2da2754256feb51b = !player.var_1ae950ea7671389d.var_2da2754256feb51b;
  iprintlnbold("<dev string:x1f2>" + (player.var_1ae950ea7671389d.var_2da2754256feb51b ? "<dev string:x200>" : "<dev string:x208>"));
}

function private function_79ce3097593244a9(host, args) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_8fceacfe2db23d8 = !var_cc391870082dcf41.var_8fceacfe2db23d8;
  level thread function_ce514dc9203b7043(var_cc391870082dcf41.var_8fceacfe2db23d8);
}

function private function_ce514dc9203b7043(enabled) {
  self notify(#"hash_6d272a28d3172316");
  self endon(#"hash_6d272a28d3172316");

  if(!enabled) {
    return;
  }

  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];

  while(true) {
    foreach(spot in var_cc391870082dcf41.var_7ff75fa6d306a5f7.var_66cd14fb5e14376d) {
      sphere(spot, 275, (1, 0.5, 0), 0, 1);
    }

    waitframe();
  }
}

function private function_73c02a986e15c740(host, args) {
  var_cc391870082dcf41 = game[#"hash_afc5977efa9bd5cf"];
  var_cc391870082dcf41.var_bac503e24d8f8844 = !var_cc391870082dcf41.var_bac503e24d8f8844;
  level thread function_a9c02626fff980a4(var_cc391870082dcf41.var_bac503e24d8f8844);
}

function private function_a9c02626fff980a4(enabled) {
  self notify(#"hash_875b6d9afc8bea7");
  self endon(#"hash_875b6d9afc8bea7");

  if(!enabled) {
    return;
  }

  while(true) {
    player = level.players[0];

    if(!player) {
      waitframe();
      continue;
    }

    function_2921875b18149d44(player);
    waitframe();
  }
}

function private function_2921875b18149d44(player) {
  loadout = player.var_1ae950ea7671389d.var_caed4acc269c7041;

  if(!loadout) {
    printtoscreen2d(75, 400, "<dev string:x211>", (0.75, 0.75, 0.75), 2);
    return;
  }

  heightoffset = 400;
  printtoscreen2d(75, heightoffset, "<dev string:x220>" + getxhashsourcename(loadout.debugname), (1, 1, 0), 2);
  primaryweaponname = player.current_weapon ? weapon::getweaponname(player.current_weapon) : "<dev string:x22b>";
  var_b61b926b00be17db = (0.75, 0.75, 0.75);

  if(player.current_weapon) {
    var_b61b926b00be17db = player.current_weapon === loadout.weapons.weaponprimary ? (0, 1, 0) : (1, 0.5, 0);
  }

  heightoffset += 40;
  printtoscreen2d(75, heightoffset, "<dev string:x230>" + primaryweaponname, var_b61b926b00be17db, 2);
  var_4d99f2ea735cf6ae = player.var_1ae950ea7671389d.var_bbe93c9fcd9344a5;
  var_4025520d893cc4cf = (0.75, 0.75, 0.75);

  if(var_4d99f2ea735cf6ae != loadout.equipment.Wingsuit) {
    var_4025520d893cc4cf = (1, 0.5, 0);
  } else if(var_4d99f2ea735cf6ae) {
    var_4025520d893cc4cf = (0, 1, 0);
  }

  heightoffset += 40;
  printtoscreen2d(75, heightoffset, "<dev string:x23a>" + (var_4d99f2ea735cf6ae ? "<dev string:x245>" : "<dev string:x24a>"), var_4025520d893cc4cf, 2);
  var_c6dfa9b5726d7f01 = player equipment_mp::getcurrentequipment("<dev string:x250>");
  tacticalname = var_c6dfa9b5726d7f01 ? var_c6dfa9b5726d7f01 : "<dev string:x22b>";
  var_2c939d412618ed62 = (0.75, 0.75, 0.75);

  if(var_c6dfa9b5726d7f01) {
    var_2c939d412618ed62 = var_c6dfa9b5726d7f01 === loadout.equipment.tactical ? (0, 1, 0) : (1, 0.5, 0);
  }

  heightoffset += 40;
  printtoscreen2d(75, heightoffset, "<dev string:x25a>" + tacticalname, var_2c939d412618ed62, 2);
  var_bc4f63940145771e = player equipment_mp::getcurrentequipment("<dev string:x265>");
  lethalname = var_bc4f63940145771e ? var_bc4f63940145771e : "<dev string:x22b>";
  var_a331da8ed49cf07f = (0.75, 0.75, 0.75);

  if(var_bc4f63940145771e) {
    var_a331da8ed49cf07f = var_bc4f63940145771e === loadout.equipment.lethal ? (0, 1, 0) : (1, 0.5, 0);
  }

  heightoffset += 40;
  printtoscreen2d(75, heightoffset, "<dev string:x26d>" + lethalname, var_a331da8ed49cf07f, 2);
  var_85eb0ca1138b0c1 = player.var_1ae950ea7671389d.var_c2ea31f6a8695e8e;
  var_404826799686de22 = (0.75, 0.75, 0.75);

  if(var_85eb0ca1138b0c1 != loadout.equipment.motorcycle) {
    var_404826799686de22 = (1, 0.5, 0);
  } else if(var_85eb0ca1138b0c1) {
    var_404826799686de22 = (0, 1, 0);
  }

  heightoffset += 40;
  printtoscreen2d(75, heightoffset, "<dev string:x276>" + (var_85eb0ca1138b0c1 ? "<dev string:x245>" : "<dev string:x24a>"), var_404826799686de22, 2);
}

# /