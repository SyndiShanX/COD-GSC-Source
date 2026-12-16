/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\vehicles\vehicle_mines_mp.gsc
****************************************************/

#using scripts\common\utility;

#namespace vehicle_mines_mp;

function vehicle_mines_mp_init() {
  utility::registersharedfunc(#"vehicle_mines", #"trigger", &vehicle_mines_mp_minetrigger);
}

function vehicle_mines_mp_minetrigger(vehicle, mine) {}