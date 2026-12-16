/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_249fe7008537ba59.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace zm_radiation_blast;

function private autoexec __init__system__() {
  system::register(#"zm_radiation_blast", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_28f2f1482ffff039();
}

function function_28f2f1482ffff039() {
  utility::flag_wait("radiation_blast_initialized");
  weaponname = level.sentrysettings["radiation_blast"].weaponinfo;

  if(!isDefined(weaponname)) {
    return;
  }

  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("radiation_blast", weaponname, #"low");
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = level.sentrysettings["radiation_blast"].weaponinfo;

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "radiation_blast", sweapon);
  }

  if(self.rapidkill_data["radiation_blast"].rapidkill_count === 5) {
    namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_irradiated");
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "radiation_blast", victim);
  }
}