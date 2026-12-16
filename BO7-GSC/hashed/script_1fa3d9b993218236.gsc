/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1fa3d9b993218236.gsc
**********************************************/

#using scripts\mp\zm\gametypes\zm_rb_battle.gsc;
#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_1033d6075bf051b4;

function private autoexec __init__system__() {
  system::register(#"hash_678cc588ef07c489", #"zm_rb_battle", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_battle::function_f1e239dcd2d059e8()) {
    return;
  }

  level utility::flag_set("disable_galileo_spawn");
}

function private post_main() {
  if(!zm_rb_battle::function_f1e239dcd2d059e8()) {
    return;
  }

  level thread zm_rb_startroom_sat::function_7ff4cf75757ec51();
  utility::flag_wait("scriptables_ready");
  level utility::flag_set("power_on");
}