/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_53f4dcd5e596be79.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_8a47ca27ad231692;

function private autoexec __init__system__() {
  system::register(#"hash_7f4696802cec0729", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_8acb89c56b24b1b1();
}

function function_8acb89c56b24b1b1() {
  utility::flag_wait("m202_launcher_initialized");
  weaponname = utility::function_d0cb6b33aff40a94(#"m202_launcher");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("m202_launcher", weaponname, #"low");
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"m202_launcher");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "m202_launcher", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["m202_launcher"]) && self.rapidkill_data["m202_launcher"].rapidkill_count === 15) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_soulharvest");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "m202_launcher", victim);
  }
}