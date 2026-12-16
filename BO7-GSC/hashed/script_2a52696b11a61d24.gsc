/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2a52696b11a61d24.gsc
**********************************************/

#using script_16ea1b94f0f381b3;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_c5e667e06ff8ca9b;

function private autoexec __init__system__() {
  system::register(#"hash_201f5a4d1997a00c", undefined, &__init__, undefined);
}

function __init__() {
  level thread function_4bd6a0698faad8d4();
}

function function_4bd6a0698faad8d4() {
  utility::flag_wait("hand_cannon_initialized");
  weaponname = utility::function_d0cb6b33aff40a94(#"hand_cannon");
  namespace_9d8e359c3b1041e5::registerkillstreakdamagedealingweaponsharedfunc("hand_cannon", #"hand_cannon", #"low");
  level thread register_on_kill_medal();
}

function private register_on_kill_medal() {
  level utility::flag_wait("StartGameTypeCallbackFinished");

  if(utility::issharedfuncdefined(#"medal", #"register_on_kill_medal_callback", 0)) {
    weaponname = utility::function_d0cb6b33aff40a94(#"hand_cannon");

    if(isDefined(weaponname)) {
      utility::callsharedfunc(#"medal", #"register_on_kill_medal_callback", weaponname, &on_killed_medal);
    }
  }
}

function function_90c92dc1f6780a8d(origin, range, maxdamage, mindamage, attacker, meansofdeath, weapon) {}

function private on_killed_medal(victim, einflictor, smeansofdeath, sweapon) {
  if(utility::issharedfuncdefined(#"medal", #"track_rapid_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_rapid_kill", "hand_cannon", sweapon);
  }

  if(isDefined(self.rapidkill_data)) {
    if(isDefined(self.rapidkill_data["hand_cannon"]) && self.rapidkill_data["hand_cannon"].rapidkill_count === 10) {
      namespace_9d8e359c3b1041e5::doscoreeventsharedfunc(#"medal_annihilated");
    }
  }

  if(utility::issharedfuncdefined(#"medal", #"track_scorestreak_kill", 0)) {
    utility::callsharedfunc(#"medal", #"track_scorestreak_kill", "hand_cannon", victim);
  }
}