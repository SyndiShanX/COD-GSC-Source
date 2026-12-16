/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_759613ac79fdd727.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5680d27edbdbef04;

function private autoexec __init__system__() {
  system::register(#"hash_792c2e4d3928e61f", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_10e3bcf8960fdf47();
}

function function_10e3bcf8960fdf47() {
  utility::flag_wait("war_machine_launcher_initialized");
  weaponname = utility::function_d0cb6b33aff40a94(#"war_machine_launcher");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("war_machine_launcher", "t10_ks_warmachine", #"low");
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"war_machine_launcher");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "war_machine_launcher", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["war_machine_launcher"]) && self.rapidkill_data["war_machine_launcher"].rapidkill_count === 15) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_bouncehouse");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "war_machine_launcher", victim);
  }
}