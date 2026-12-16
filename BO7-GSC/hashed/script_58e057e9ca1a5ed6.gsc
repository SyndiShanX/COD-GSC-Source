/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_58e057e9ca1a5ed6.gsc
**********************************************/

#using scripts\mp\zm\gametypes\zm_rb_battle.gsc;
#using scripts\mp\zm\maps\zm_sat_mantis\zm_sat_mantis_ltm_startroom.gsc;
#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\system;

#namespace namespace_73953a7a3ad89418;

function private autoexec __init__system__() {
  system::register(#"hash_b7cbaecaf6ff801", #"zm_rb_battle", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_battle::function_f1e239dcd2d059e8()) {
    return;
  }

  level thread namespace_b84a6a8830189749::function_19eea64bfb0db8cf();
}

function private post_main() {
  if(!zm_rb_battle::function_f1e239dcd2d059e8()) {
    return;
  }

  level thread zm_rb_startroom_sat::function_7ff4cf75757ec51();
  level thread namespace_b84a6a8830189749::function_14c0b60fa27632f3();
}