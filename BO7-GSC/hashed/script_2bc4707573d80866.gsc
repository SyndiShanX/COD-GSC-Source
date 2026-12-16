/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2bc4707573d80866.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_5f2ffd0c73dac928;

function private autoexec __init__system__() {
  system::register(#"hash_99dd92034227fc52", undefined, &function_ec110c2d01c53612, undefined);
}

function function_ec110c2d01c53612() {
  level thread function_1af5f7f9de2b70a3();
}

function function_1af5f7f9de2b70a3() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_8d76bac719900756", &function_d2b085a69cfb106b, &function_e4748e1a155b35e6);
}

function function_d2b085a69cfb106b() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_64cf0da6bfd62ef5");
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_e4748e1a155b35e6() {
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level utility::callsharedfunc(#"hash_e0a3f4f5c77a87ef", #"hash_b44767d370fe4d46");
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 0;
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x57>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;

  if(player && !ispointindoors(player.origin)) {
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