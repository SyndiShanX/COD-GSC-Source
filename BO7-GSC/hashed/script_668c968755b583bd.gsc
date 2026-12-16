/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_668c968755b583bd.gsc
**********************************************/

#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6d21cd8fcfa0bd2b;

function private autoexec __init__system__() {
  system::register(#"hash_9b1416741ee00586", undefined, undefined, &init);
}

function init() {
  level thread post_init();
}

function post_init() {
  level utility::flag_wait("ruby_boss_fight_complete");
  level.var_9881b011f1094b24 = #"r_mod_unlock_ruby";
  level.var_23850f4ef56baf27 = "r_mod_unlocked_ruby";
}