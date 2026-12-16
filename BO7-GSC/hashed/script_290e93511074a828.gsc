/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_290e93511074a828.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\weapon;

#namespace namespace_3cefa031d068bed4;

function private autoexec __init__system__() {
  system::register(#"hash_5e165601d33d773d", undefined, &function_c01b43e71493967d, undefined);
}

function function_c01b43e71493967d() {
  level thread function_a97055454873ae0();
}

function function_a97055454873ae0() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"only_hipfire_kills", &function_e54570035d0c347a, &function_709c865db17e7dd9);
}

function function_e54570035d0c347a() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_709c865db17e7dd9() {
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 0;
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x56>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;
  weapon = dmg_struct.sweapon;

  if(!isPlayer(player) || player adsButtonPressed() && !weapon::isakimbo(dmg_struct.sweapon) || weapon::isweaponequipment(dmg_struct.sweapon) || function_3e64efb2097c61c6(dmg_struct.sweapon) || !weapon::isprimaryweapon(dmg_struct.sweapon) && !weapon::iskillstreakweapon(dmg_struct.sweapon) && dmg_struct.smeansofdeath != "MOD_MELEE" && dmg_struct.smeansofdeath != "MOD_MELEE_TAKEDOWN") {
    idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  } else {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }

  return idamage;
}

function private function_3e64efb2097c61c6(sweapon) {
  if(!weapon::iskillstreakweapon(sweapon)) {
    return false;
  }

  switch (sweapon.basenamehash) {
    case % "t10_la_mangler_cannon_mp":
    case % "sat_ks_warmachine":
    case % "sat_ks_handcannon":
    case % "sat_ks_deathmachine":
    case % "sat_ks_compound_mp":
    case % "sat_ks_mega_deathmachine_zm":
      return false;
  }

  return true;
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
}