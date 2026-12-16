/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_31e6d53ed7976784.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_a89551cddd23d030;

function private autoexec __init__system__() {
  system::register(#"hash_a6f2be73a34ab13f", undefined, &function_6e7704efcbc125ff, undefined);
}

function function_6e7704efcbc125ff() {
  level thread function_581854c4d68d7572();
}

function function_581854c4d68d7572() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_a66bd90c6c346a5d", &function_fde4f4944a0bde18, &function_3f94e980d85bda0f);
}

function function_fde4f4944a0bde18() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;

  if(level.var_65cedb384457695e) {
    level.var_65cedb384457695e.var_aaff0301aebe08c7 = 1;
  }

  var_5f4dd12997d563e9 = utility::getStructArray("fire_trap_switch");

  foreach(var_701627f1f9c48fe in var_5f4dd12997d563e9) {
    var_701627f1f9c48fe.var_7aec9808165fa725.interact setscriptablepartstate(#"interactable", #"disabled");
  }

  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_3f94e980d85bda0f() {
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 0;
  var_d3bf5c32e7a64eb1 = getaiarray(zm_utility::function_bd2c15d9f0354e97());

  foreach(zombie in var_d3bf5c32e7a64eb1) {
    if(isalive(zombie)) {
      zombie namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
    }
  }

  if(isDefined(level.var_e8de7cb2797a5e62)) {
    level.var_a8bd4fde132565a1 = undefined;
  }

  if(level.var_65cedb384457695e) {
    level.var_65cedb384457695e.var_aaff0301aebe08c7 = undefined;
  }

  var_5f4dd12997d563e9 = utility::getStructArray("fire_trap_switch");

  foreach(var_701627f1f9c48fe in var_5f4dd12997d563e9) {
    var_701627f1f9c48fe.var_7aec9808165fa725.interact setscriptablepartstate(#"interactable", #"usable");
  }

  wait 1;

  iprintlnbold("<dev string:x5a>");
}

function private function_eb037271d5fb2c78(dmg_struct) {
  idamage = dmg_struct.idamage;

  if(dmg_struct.eattacker.targetname != "trap_attacker") {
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