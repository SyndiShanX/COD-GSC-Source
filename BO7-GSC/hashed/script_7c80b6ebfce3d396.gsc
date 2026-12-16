/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c80b6ebfce3d396.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e183546ff2098909;

function private autoexec __init__system__() {
  system::register(#"hash_a7ca4fbab74a3b87", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_d62865d9c3f6e41f();
}

function function_d62865d9c3f6e41f() {
  utility::flag_wait("death_machine_gun_initialized");
  weaponname = utility::function_d0cb6b33aff40a94(#"death_machine_gun");

  if(!isDefined(weaponname)) {
    return;
  }

  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("death_machine_gun", weaponname, #"low");
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"death_machine_gun");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "death_machine", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["death_machine"]) && self.rapidkill_data["death_machine"].rapidkill_count === 15) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_shredded");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "death_machine", victim);
  }
}