/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_64a9de370adcb0fe.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace zm_remote_turret;

function private autoexec __init__system__() {
  system::register(#"zm_remote_turret", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_5bfdf30f0e3893fe();
}

function function_5bfdf30f0e3893fe() {
  utility::flag_wait("remote_turret_initialized");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("remote_turret", "sat_remote_turret_zm", #"low");
  weaponname = utility::function_d0cb6b33aff40a94("remote_turret") ?? "sat_remote_turret_zm";
  weapon::registerkillstreakweaponmap("remote_turret", weaponname);
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94("remote_turret") ?? "sat_remote_turret_zm";

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "remote_turret", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["remote_turret"]) && self.rapidkill_data["remote_turret"].rapidkill_count === 5) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_remote_crackdown");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "remote_turret", victim);
  }
}