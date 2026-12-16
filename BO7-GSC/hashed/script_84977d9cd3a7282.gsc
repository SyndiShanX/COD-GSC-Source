/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_84977d9cd3a7282.gsc
*********************************************/

#using scripts\common\callbacks;
#using scripts\common\heartbeat;

#namespace heartbeat_cp_mp;

function main() {
  heartbeat::initcommonheartbeat(&playsoundfunc);
  callback::add(#"player_spawned", &function_c28a3bdcde55eed9);
}

function function_c28a3bdcde55eed9(params) {
  thread heartbeat::function_a9498ed6ab4895f0();
}

function playsoundfunc(firstpersonalias) {
  self playlocalsound(firstpersonalias, undefined, 1);
  self.heartbeatalias = firstpersonalias;
}