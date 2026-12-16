/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b0d1df8d206fe2c.gsc
**********************************************/

#using scripts\mp\zm\gametypes\zm_rb_battle.gsc;
#using scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_ltm_startroom.gsc;
#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\system;

#namespace namespace_25e4990fc8693881;

function private autoexec __init__system__() {
  system::register(#"hash_f6175a175c7192fe", #"zm_rb_battle", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_battle::function_f1e239dcd2d059e8()) {
    return;
  }
}

function private post_main() {
  if(!zm_rb_battle::function_f1e239dcd2d059e8()) {
    return;
  }

  level thread namespace_dbe75b885b2bb3be::function_5c127c737c11cec8();
  level thread zm_rb_startroom_sat::function_7ff4cf75757ec51();
}