/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_a395b4641809e49.gsc
*********************************************/

#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_8d2528fb5a127065;

function private autoexec __init__system__() {
  system::register(#"hash_b06bc300e1f59380", #"zm_rb_startroom_sat", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  level utility::flag_set("disable_galileo_spawn");
}

function private post_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  utility::flag_wait("scriptables_ready");
  level utility::flag_set("power_on");
}