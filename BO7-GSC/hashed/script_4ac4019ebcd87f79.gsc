/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4ac4019ebcd87f79.gsc
**********************************************/

#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_94f1a592430dfb31;

function private autoexec __init__system__() {
  system::register(#"hash_7b4632c0005170ef", #"zm_rb_startroom_sat", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x24>");

  function_9f18488839dc1d9b();
}

function private post_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  iprintlnbold("<dev string:x45>");

  level thread function_61a42d08ba520dff();
}

function function_9f18488839dc1d9b() {
  setDvar(@ "hash_cbef0ddae90ff2fd", 1);
  setDvar(@ "hash_a3d8279ebfa85341", 0);
}

function function_61a42d08ba520dff() {
  level utility::flag_set("power_on");
}