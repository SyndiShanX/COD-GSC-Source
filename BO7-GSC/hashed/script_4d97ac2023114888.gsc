/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4d97ac2023114888.gsc
**********************************************/

#using scripts\mp\common\weapons\weap_jetgun.gsc;
#using scripts\mp\ammo_cache.gsc;
#using scripts\common\system;

#namespace zm_weap_jetgun;

function private autoexec __init__system__() {
  system::register(#"zm_weap_jetgun", undefined, &init, undefined);
}

function init() {
  weap_jetgun::init();
  level ammo_cache::function_a3aebb9fda9f2bef(level.var_2f170715966704a9);
}