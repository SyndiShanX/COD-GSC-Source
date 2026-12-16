/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6fec215853279416.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using script_400030cfadc03f31;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_fb9b95abd8e777f9;

function private autoexec __init__system__() {
  system::register(#"hash_c053deeb57ee6ed6", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_2f9a55c6304637ae();
}

function function_2f9a55c6304637ae() {
  utility::flag_wait("ground_drone_unit_initialized");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("ground_drone_unit", "veh_sat_mil_drone_gdu_zm", #"large");
  utility::registersharedfunc(#"hash_d4df5618faa82e09", #"hash_51aef2ecf067a7ba", &function_2f22fa7b3a9a9ccf);
  utility::registersharedfunc(#"hash_d4df5618faa82e09", #"hash_17a34b6647f8d0c", &function_ba95199b3c98e99d);
  utility::registersharedfunc(#"hash_d4df5618faa82e09", #"hash_639342328e0ad856", &function_b8ec834e0b1c0875);
  utility::registersharedfunc(#"hash_d4df5618faa82e09", #"hash_bd7316aff22a0e6d", &function_b1608b5d0ce35d96);
  level._effect["portal_spawn"] = loadfxasset("vfx_t10_gameplay_zm_trials_machine_spawn");
  level thread register_on_kill_medal();
}

function function_ba95199b3c98e99d(data) {
  if(isPlayer(data.inflictor)) {
    if(level.teambased && self.team == data.inflictor.team) {
      data.damage = 0;
      return 1;
    }
  }
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = "ground_drone_unit";

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "ground_drone_unit", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["ground_drone_unit"]) && self.rapidkill_data["ground_drone_unit"].rapidkill_count === 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_swarm");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "ground_drone_unit", victim);
  }
}

function function_2f22fa7b3a9a9ccf(droneowner, targetlocation, spawnlocation, bundle, streakinfo, plane) {
  spawnlocation = (spawnlocation[0], spawnlocation[1], airdrop::getscriptedhelidropheight(undefined, droneowner));
  var_94fabe6677ad003 = spawnscriptable("sat_zm_spawn_portal", spawnlocation + (0, 0, 20));
  var_94fabe6677ad003 setscriptablepartstate("portal", "on");
  playFX(level._effect["portal_spawn"], spawnlocation);
  wait 2;
  thread function_3c3a8aaa848506c0(var_94fabe6677ad003);
  return spawnlocation;
}

function function_3c3a8aaa848506c0(var_94fabe6677ad003) {
  wait 10;
  var_94fabe6677ad003 setscriptablepartstate("portal", "sound_off");
  waitframe();
  var_94fabe6677ad003 freescriptable();
}

function private function_b8ec834e0b1c0875(pos) {
  zone_struct = zone_manager::function_90e5c3e2272b0130(pos);
  return function_e8ef9022f2a09143(zone_struct);
}

function private function_e8ef9022f2a09143(zone_struct) {
  if(level.var_cc4f3ae072c8b107 && zone_struct.zone_name && arraycontains(level.var_cc4f3ae072c8b107, zone_struct.zone_name)) {
    return false;
  }

  return zone_struct && zone_struct.is_enabled;
}

function private function_b1608b5d0ce35d96() {
  if(isvector(self.origin)) {
    do {
      offset = (randomintrange(-1200, 1200), randomintrange(-1200, 1200), 0);
      pos = getclosestpointonnavmesh(self.origin + offset);
      zone_struct = zone_manager::function_90e5c3e2272b0130(pos);

      if(function_e8ef9022f2a09143(zone_struct)) {
        return {
          #origin: pos
        };
      }

      count = (count ?? 0) + 1;
    }
    while(count < 5);
  }
}