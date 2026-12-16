/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7f9a2a14fa3c835b.gsc
**********************************************/

#using script_49e4a4c208f44b76;
#using scripts\mp\zm\gametypes\zm_rb_survival.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_pap_quest.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_63817fb8df215346;

function private autoexec __init__system__() {
  system::register(#"hash_95c0b36847663c25", undefined, &function_408dbe4a2e047034, &function_ca005139d3dfffeb);
}

function private function_408dbe4a2e047034() {
  if(!function_7e9cfb87ca512500()) {
    return;
  }

  level utility::registersharedfunc(#"zm_rb_survival", #"hash_f3e9e6a0409b1c3e", &function_4e52ae52457e35e6);
  level utility::registersharedfunc(#"firefly_pap_quest", #"hash_c87b411e7826157c", &function_3d96150e6cef029f);
}

function private function_ca005139d3dfffeb() {
  if(function_7e9cfb87ca512500()) {
    level.vending_machines_powered_on_at_start = 0;
  }
}

function private function_7e9cfb87ca512500() {
  if(!game_utility::function_21211f3255f8ea58()) {
    return false;
  }

  poiname = zm_rb_survival::function_64c3a9143299dacb();

  if(poiname != "zone_farm") {
    return false;
  }

  return true;
}

function private function_4e52ae52457e35e6() {}

function private function_3d96150e6cef029f() {
  level thread namespace_9d47e1ec96f27741::function_f538355bb1ac751a();
}