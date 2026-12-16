/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_439e47e82f40e7db.gsc
**********************************************/

#using scripts\mp\common\equipment\monkey_bomb.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;

#namespace namespace_54ad37dad569309e;

function private autoexec __init__system__() {
  system::register(#"monkey_bomb", undefined, undefined, &init);
}

function init() {
  if(!level.var_cc3b9b1c8c9f3a68) {
    return;
  }

  monkey_bomb::monkey_bomb_init();
  level callback::add(#"grenade_fire", &ongrenadeused);
  level.var_54d8aed57d6404ed = 1;
}

function ongrenadeused(params) {
  if(params.grenade.equipmentref == "equip_monkey_bomb") {
    thread monkey_bomb::monkey_bomb_used(params.grenade);
  }
}