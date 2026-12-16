/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_cb94a9c7d3f687a.gsc
*********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\doorbuy.gsc;
#using script_734dce84c468439b;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_124c25d888d6c990;

function private autoexec __init__system__() {
  system::register(#"hash_320ab2e589c25bcf", undefined, &function_f24933d02844680f, undefined);
}

function function_f24933d02844680f() {
  level thread function_b8c07f006f27f354();
}

function function_b8c07f006f27f354() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_2a36a2caa123e195", &function_bf50a54b1d3e643e, &function_aa336443ba2194dd);
}

function function_bf50a54b1d3e643e() {
  a_doors = getEntArray("zm_sat_hornet_doorbuy_instance_4", #target);

  foreach(door in a_doors) {
    door thread doorbuy::doorbuy_used(undefined, undefined, 1);
  }

  a_doors = getEntArray("zm_sat_hornet_doorbuy_instance_2", #target);

  foreach(door in a_doors) {
    door thread doorbuy::doorbuy_used(undefined, undefined, 1);
  }

  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_aa336443ba2194dd() {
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
  weapongroup = weapon::getweapongroup(dmg_struct.objweapon);

  if(weapongroup != "weapon_sniper") {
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