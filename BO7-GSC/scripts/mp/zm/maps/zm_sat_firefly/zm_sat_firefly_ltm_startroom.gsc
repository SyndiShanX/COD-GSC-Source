/******************************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\maps\zm_sat_firefly\zm_sat_firefly_ltm_startroom.gsc
******************************************************************************/

#using scripts\mp\magicbox.gsc;
#using scripts\mp\zm\gametypes\zm_rb_startroom_sat.gsc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_dbe75b885b2bb3be;

function private autoexec __init__system__() {
  system::register(#"hash_fa851c411fead8cb", #"zm_rb_startroom_sat", &pre_main, &post_main);
}

function private pre_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }
}

function private post_main() {
  if(!zm_rb_startroom_sat::function_ff7e104d858c9c3c()) {
    return;
  }

  level thread function_5c127c737c11cec8();
}

function function_5c127c737c11cec8() {
  level thread function_57dc121b22df6e28();
  level magicbox::function_2e49cd8681e36211(0);
}

function private function_57dc121b22df6e28() {
  level endon(#"game_ended");

  while(!isDefined(level.wonder_veh.var_e1230b4b12571ca0)) {
    wait 0.1;
  }

  wait 0.3;
  level utility::flag_set("upgraded_pluto_to_stage_" + 83);
  level.wonder_veh.var_e1230b4b12571ca0 = 83;
}