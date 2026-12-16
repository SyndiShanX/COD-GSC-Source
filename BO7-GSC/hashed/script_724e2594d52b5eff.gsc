/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_724e2594d52b5eff.gsc
**********************************************/

#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\hud_message;

#namespace namespace_303ec23c8e402127;

function private autoexec __init__system__() {
  system::register(#"hash_aa3afeaad9e4cb46", undefined, undefined, &post_main);
}

function private post_main() {
  thread function_c94db9ee9c3a3060();
}

function private function_c94db9ee9c3a3060() {
  while(true) {
    ret = level utility::waittill_any_return_params("ConnectionPuzzleCompleted", "ConnectionPuzzleFailed");
    splash_ref = "sat_ob_connection_puzzle_fail";

    if(ret["message"] == "ConnectionPuzzleCompleted") {
      splash_ref = "sat_ob_connection_puzzle_success";
    }

    foreach(player in ret[0].players) {
      player thread hud_message::showsplash(splash_ref, undefined, player);
    }
  }
}