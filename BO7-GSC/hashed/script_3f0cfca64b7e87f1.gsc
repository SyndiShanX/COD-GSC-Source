/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3f0cfca64b7e87f1.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\mp\zm\zm_utility.gsc;
#using scripts\mp\health_overcharge.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_32fa55a70abdc623;

function private autoexec __init__system__() {
  system::register(#"hash_65ace228dac8a054", undefined, &function_427caa1bab65a914, undefined);
}

function function_427caa1bab65a914() {
  level thread function_1a57b315f4a22a7f();
}

function function_1a57b315f4a22a7f() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_efd75b235dceeae2", &function_b5a56420ba4cdf1f, &function_c4ea744dbd795ada);
}

function function_b5a56420ba4cdf1f() {
  level utility::registersharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2", &function_eb037271d5fb2c78);
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 1;
  level.var_65cedb384457695e.var_64dc1eed3f044120 = 1;
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_c4ea744dbd795ada() {
  level utility::clearsharedfunc(#"zombie", #"hash_9390d4bfb2b44ab2");
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  level.var_cdca5e730e05bc39 = 0;
  level.var_65cedb384457695e.var_64dc1eed3f044120 = undefined;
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

  if(isDefined(dmg_struct.eattacker) && dmg_struct.eattacker namespace_3b8461e49e1c492b::function_1c546d630583f860()) {
    namespace_280f87ba3e1aae8a::function_908a1b8613e50514();
  } else {
    idamage *= 0;
    namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
  }

  return idamage;
}

function private on_zombie_ai_spawned(params) {
  namespace_280f87ba3e1aae8a::function_be4a49fcbc695364();
}