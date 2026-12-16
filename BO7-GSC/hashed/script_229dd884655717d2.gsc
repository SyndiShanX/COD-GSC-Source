/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_229dd884655717d2.gsc
**********************************************/

#using scripts\mp\zm\systems\relics\zm_relic_challenges.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_b38dc55d1a733de8;

function private autoexec __init__system__() {
  system::register(#"hash_443dfbbb767fb017", undefined, &function_8211e95b3a5b81d7, undefined);
}

function function_8211e95b3a5b81d7() {
  level thread function_cd9cf5699ea10c8c();
}

function function_cd9cf5699ea10c8c() {
  namespace_280f87ba3e1aae8a::function_118f0068f03dc97f(#"hash_861041d3386c8479", &function_56a495fe14a87daa, &function_20b8a11be4efc5e9);
}

function function_56a495fe14a87daa() {
  level callback::add("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  wait 1;

  iprintlnbold("<dev string:x24>");
}

function function_20b8a11be4efc5e9() {
  level callback::remove("on_zombie_ai_spawned", &on_zombie_ai_spawned);
  wait 1;

  iprintlnbold("<dev string:x59>");
}

function private on_zombie_ai_spawned(params) {
  wait 1;

  if(self && isalive(self)) {
    utility::callsharedfunc(#"zombie_utils", #"setmovespeed", "super_sprint", "relic_challenge", 9);
  }
}