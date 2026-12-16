/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1a4db12dfc860d0b.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_2eeba035eb07bf0b;

function private autoexec __init__system__() {
  system::register(#"hash_f3a5b4158bf52656", undefined, &function_f6343a7b8aca7996, undefined);
}

function function_f6343a7b8aca7996() {
  level thread function_adeb61104723ead7();
}

function function_adeb61104723ead7() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_214f88bf31741438", &function_52b44a6386230cd3, &function_7c8e88a57999f4ee);
}

function function_52b44a6386230cd3() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_7c8e88a57999f4ee() {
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

  iprintlnbold("<dev string:x60>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;

  if(dmg_struct.smeansofdeath != "MOD_ELEMENTAL_ELEC" && player utility::callsharedfunc(#"zombie", #"get_ammo_mod_name", dmg_struct.sweapon) != "deadwire") {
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