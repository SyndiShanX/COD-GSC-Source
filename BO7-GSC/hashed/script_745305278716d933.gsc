/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_745305278716d933.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_d1d2e6cc747a4b80;

function private autoexec __init__system__() {
  system::register(#"hash_81c4e0b8380faa6b", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_c73003b6f3f09813();
}

function function_c73003b6f3f09813() {
  utility::flag_wait("smart_gun_initialized");
  weaponname = utility::function_d0cb6b33aff40a94(#"smart_gun");

  if(!isDefined(weaponname)) {
    return;
  }

  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("smart_gun", weaponname, #"low");
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"smart_gun");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "smart_gun", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["smart_gun"]) && self.rapidkill_data["smart_gun"].rapidkill_count === 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_314761e48236873c");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "smart_gun", victim);
  }
}