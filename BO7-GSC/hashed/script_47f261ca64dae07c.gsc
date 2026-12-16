/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47f261ca64dae07c.gsc
**********************************************/

#using scripts\mp\zm\gametypes\zm_rb_r_mod.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_4c827640809f31c8;

function private autoexec __init__system__() {
  system::register(#"hash_713b0a039301f3df", undefined, undefined, &init);
}

function init() {
  level thread post_init();
}

function post_init() {
  level waittill(#"firefly_boss_fight_complete");
  level.var_d55f004bd25138f1 = utility::getStruct("r_t_unlock", "targetname");
  level.var_9881b011f1094b24 = #"r_mod_unlock";
  level.var_23850f4ef56baf27 = "r_mod_unlocked";
  zm_rb_r_mod::function_2d620be90b9d8657();
}