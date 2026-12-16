/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cc961d44fcf1432.gsc
*********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\loot\common_item;

#namespace namespace_5e21a9f1ef3acbda;

function private autoexec __init__system__() {
  system::register(#"hash_5681c0663cd1d177", undefined, &function_8c8ae64e052e49b7, undefined);
}

function function_8c8ae64e052e49b7() {
  level thread function_ac657e02d0c904e();
}

function function_ac657e02d0c904e() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"only_explosive_kills", &function_1d7778f48afb6370, &function_4ad33dcdf760e847);
}

function function_1d7778f48afb6370() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_killed", &on_zombie_ai_killed);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_4ad33dcdf760e847() {
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level callback::remove("on_zombie_ai_killed", &on_zombie_ai_killed);
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 0;
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
    }
  }

  wait 1;

  iprintlnbold("<dev string:x59>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(dmg_struct.smeansofdeath != "MOD_EXPLOSIVE" && dmg_struct.smeansofdeath != "MOD_PROJECTILE" && dmg_struct.smeansofdeath != "MOD_GRENADE" && dmg_struct.smeansofdeath != "MOD_GRENADE_SPLASH" && dmg_struct.smeansofdeath != "MOD_PROJECTILE_SPLASH" && dmg_struct.smeansofdeath != "MOD_IMPACT" || dmg_struct.objweapon.basename == "sat_combataxe_zm") {
    idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  } else {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  }

  return idamage;
}

function private on_zombie_ai_killed(params) {
  if(utility::percent_chance(25)) {
    spawnoptions = common_item::function_b5f9898fe07a29f9(self);
    item = common_item::function_38cde6a6acb68ea6(%"itemspawnlist:zm_sat_items_equipment", 1, spawnoptions);
  }
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
}