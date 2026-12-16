/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4a2cf99ccd00aaad.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_efa25a363a79b393;

function private autoexec __init__system__() {
  system::register(#"hash_25da1a169a138fae", undefined, &function_ecfebb08e8c7baee, undefined);
}

function function_ecfebb08e8c7baee() {
  level thread function_8453d273a8a8ac31();
}

function function_8453d273a8a8ac31() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_1fc989f713f86b4c", &function_5c4f58e512f389ad, &function_cac18c906d09ea0);
}

function function_5c4f58e512f389ad() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_cac18c906d09ea0() {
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

  iprintlnbold("<dev string:x5b>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(dmg_struct.smeansofdeath != "MOD_MELEE" && (dmg_struct.sweapon.basename != "sat_ww_locust_fireball" || dmg_struct.sweapon.basename != "sat_ww_locust_zm" || dmg_struct.sweapon.basename != "sat_ww_locust")) {
    idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  } else {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }

  return idamage;
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
}