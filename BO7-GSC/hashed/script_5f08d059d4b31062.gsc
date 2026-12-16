/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5f08d059d4b31062.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\ai\aitypes\shared\zombie\zombie_damage.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_e227b6a192ff95c8;

function private autoexec __init__system__() {
  system::register(#"hash_819c987f501a0a47", undefined, &function_8e771d195d67bb07, undefined);
}

function function_8e771d195d67bb07() {
  level thread function_c3a8b4e3354b013c();
}

function function_c3a8b4e3354b013c() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_90b6522172a32e62", &function_832b879630f6c9b2, &function_9e8e254f41d24f1);
}

function function_832b879630f6c9b2() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_9e8e254f41d24f1() {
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

  iprintlnbold("<dev string:x5f>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;
  player = dmg_struct.eattacker;
  element = zombie_damage::get_element(dmg_struct.objweapon, player, dmg_struct.smeansofdeath);

  if(self.elementalweakness.size > 0 && !isDefined(self.elementalweakness[element])) {
    idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  } else if(!self.elementalweakness.size > 0) {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  } else {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }

  return idamage;
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
}