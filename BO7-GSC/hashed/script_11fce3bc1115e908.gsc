/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_11fce3bc1115e908.gsc
**********************************************/

#using script_2ed27b7aecded97e;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;

#namespace pluto_spawn;

function private autoexec __init__system__() {
  system::register(#"pluto", undefined, undefined, &post_main);
}

function post_main() {
  if(!namespace_9154afce9aa785d8::function_bdd68e56b5bb1269()) {
    return;
  }

  level endon(#"game_ended");
  level utility::flag_wait("vehicle_init_done");
  spawn_struct = utility::getStruct("pluto_start_spawn", "targetname");
  assert(spawn_struct, "<dev string:x24>");
  vehicle::spawn(%"hash_62a07b56f29782f5", spawn_struct);
}