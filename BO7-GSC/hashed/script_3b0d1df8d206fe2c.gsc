/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3b0d1df8d206fe2c.gsc
**********************************************/

#using script_3c3d55308e3ac31b;
#using script_6c2364babe02dae3;
#using script_6c949ab597646715;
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