/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_45bca488f938fa88.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_174c227aa74ec92b;

function private autoexec __init__system__() {
  system::register(#"hash_c4caca0f887d98be", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_7bbf797421d54486();
}

function function_7bbf797421d54486() {
  utility::flag_wait("combat_bow_initialized");
  weaponname = utility::function_d0cb6b33aff40a94(#"combat_bow");

  if(!isDefined(weaponname)) {
    return;
  }

  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("combat_bow", weaponname, #"low");
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"combat_bow");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "combat_bow", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["combat_bow"]) && self.rapidkill_data["combat_bow"].rapidkill_count === 15) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"hash_f75b067ee63c8025");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "combat_bow", victim);
  }
}