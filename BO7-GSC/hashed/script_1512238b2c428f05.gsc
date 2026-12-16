/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1512238b2c428f05.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_6d87e612fb874e64;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_89c00cd6aa4374d6;

function private autoexec __init__system__() {
  system::register(#"melting", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("melting", &function_7c8d99096f0746bb, &function_ce4e66b84cef2013);
  namespace_e1711960173e16b5::registerchallenge("melting", "melting", &function_725a1b6e60907e46, &function_9e61ec460c9e09d6, 1, &function_cbfbb3eccfd8051f);
}

function function_7c8d99096f0746bb() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("melting", "Snow", 5, "round_about_to_start");
  level thread function_ead1de682050617f();
  level thread function_d635346ff928f948();
}

function function_8d8e2b4553427315() {
  level endon(#"ztron_game_is_over");
  level utility::flag_set("arena_hold_teleporter");

  if(!level.ztron.var_95d8c7a469393957) {
    level.ztron.var_3678ff7453f3c5cf = "slayer_arena_activated";
    level waittill(#"hash_824e1ffce3b44832");
    level notify(#"hash_de7231834b51fa26");
  } else {
    level.ztron.var_3678ff7453f3c5cf = "slayer_intro_done";
    level waittill(#"slayer_intro_done");
    level.ztron.var_3678ff7453f3c5cf = undefined;
  }

  level utility::flag_clear("arena_hold_teleporter");
}

function function_d635346ff928f948() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  if(level.ztron.var_95d8c7a469393957) {
    level.ztron.var_d0972e445894306d = 1200;
    return;
  }

  level endon(#"ztron_game_is_over");
  note = level utility::waittill_any_return("teleporter_being_opened");
  level thread function_8d8e2b4553427315();
  level thread namespace_ddd5a5669abed3a6::function_1485aa63334f37b0("gamma", "melting");
  level waittill(#"slayer_intro_done");
}

function function_ead1de682050617f() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");
    waittillframeend();
    level.ztron.var_d5a46a191654f0dd = ["top", "right", "left"];

    if(level.ztron.var_655747f80ba601d9 == 2) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("fall_100");
      level.ztron.var_d5a46a191654f0dd = ["bottom"];
    }
  }
}

function function_ce4e66b84cef2013() {}

function function_725a1b6e60907e46() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("elder_disciple");
  level.ztron.var_37084fa69046d3b4 = 4;
  level.ztron.var_8c9b3f1f76d70867 = gettime() + 10000;
  level.ztron.var_cd3b78b45db638d8.var_e95772ef2aa376a0 = 1;
}

function function_9e61ec460c9e09d6() {
  level.ztron.var_cd3b78b45db638d8.var_e95772ef2aa376a0 = undefined;
  level.ztron.var_cd3b78b45db638d8 = undefined;
  level.ztron.var_37084fa69046d3b4 = undefined;
}

function function_cbfbb3eccfd8051f() {
  time = gettime();

  if(level.ztron.var_37084fa69046d3b4 > 0 && time > level.ztron.var_8c9b3f1f76d70867) {
    level.ztron.var_8c9b3f1f76d70867 = time + 15000;
    level.ztron.var_37084fa69046d3b4--;
    return level.ztron.var_cd3b78b45db638d8;
  }
}