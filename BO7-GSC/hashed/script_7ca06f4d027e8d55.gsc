/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7ca06f4d027e8d55.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_46a67238111daff0;
#using script_6137b1347e4f3445;
#using script_6d87e612fb874e64;
#using script_764cab28b23ab290;
#using script_cc7edad3d14d7bf;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_3dc9354901a51d66;

function private autoexec __init__system__() {
  system::register(#"homestead", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("homestead", &function_de430507ffc0624f, &function_5782d0f9116b1d77);
  namespace_e1711960173e16b5::registerchallenge("homestead", "homestead", &function_4f931382af5e4ac2, &function_2663fc1404e347a, 1, &function_ff7484a0ad49755b);

  if(!level.ztron.var_371903e5801e0e08) {
    namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("homestead", 46, 8);
  }
}

function function_de430507ffc0624f() {
  level.ztron.var_19104e5e9d7f256a = &function_b8ca4a67e46eaaa6;
  namespace_52aba2f352ef9408::function_3303f688310cf755();
  thread function_628716a0c5593d43();
  namespace_652a29c8f9370278::function_35cd7cda9fbadf39("pole_zombie", "ztron_difficulty_new_ai_pole_hauler");
  level thread function_aebf609075d8061b();

  if(level.ztron.var_371903e5801e0e08) {
    level thread function_56eac2e5991e92e4();
  }
}

function function_5782d0f9116b1d77() {
  namespace_52aba2f352ef9408::function_cec54a2ec89448fa();

  if(isDefined(level.ztron.weather.currentfx)) {
    level.ztron.weather.currentfx = namespace_b477ed59276103f8::stopfx(level.ztron.weather.currentfx);
  }
}

function function_aebf609075d8061b() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");
    waittillframeend();
    level.ztron.var_d5a46a191654f0dd = ["top", "bottom", "left"];

    if(level.ztron.var_655747f80ba601d9 == 2) {
      if(level.ztron.var_371903e5801e0e08) {
        namespace_296243f309bcb5e7::function_b018ee630661e155("fall_100");
        level.ztron.var_d5a46a191654f0dd = ["right"];
        continue;
      }

      if(!level.ztron.var_95d8c7a469393957) {
        namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
      }
    }
  }
}

function function_628716a0c5593d43() {
  self notify(#"hash_e78a030a9f46fef1");
  self endon(#"hash_e78a030a9f46fef1");
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");
  var_aa0cce5602cde086 = level.ztron.weather.var_aa0cce5602cde086["Snow"];

  while(true) {
    level waittill(#"round_about_to_start");

    if(randomint(100) < 40) {
      level.ztron.weather.currentfx = namespace_b477ed59276103f8::function_574a3236c59da7d8("ztron_weather_" + var_aa0cce5602cde086.type, level.ztron.var_9b6f9b0f3846ad94.center.origin);
    }

    namespace_52aba2f352ef9408::function_1d3594e656e292e5();
    level waittill(#"hash_b1af07bb0f13ae04");

    if(isDefined(level.ztron.weather.currentfx)) {
      level.ztron.weather.currentfx = namespace_b477ed59276103f8::stopfx(level.ztron.weather.currentfx);
    }

    namespace_52aba2f352ef9408::function_cec54a2ec89448fa();
  }
}

function function_4f931382af5e4ac2() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("pole_zombie");
}

function function_2663fc1404e347a() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_ff7484a0ad49755b() {
  if(namespace_350e41717c58f4d1::function_52058b3337155884() >= 40) {
    return;
  }

  chance = 10;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 5;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_702545b3c5f5a0b1() {
  level endon(#"ztron_game_is_over");
  level utility::flag_set("arena_hold_teleporter");
  level waittill(#"hash_824e1ffce3b44832");
  level notify(#"hash_de7231834b51fa26");
  level utility::flag_clear("arena_hold_teleporter");
}

function function_56eac2e5991e92e4() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  level endon(#"ztron_game_is_over");
  note = level utility::waittill_any_return("teleporter_being_opened");
  level.ztron.var_3678ff7453f3c5cf = "slayer_arena_activated";
  level thread function_702545b3c5f5a0b1();
  level thread namespace_ddd5a5669abed3a6::function_1485aa63334f37b0("gamma", "homestead");
  level waittill(#"slayer_intro_done");
}

function private function_b8ca4a67e46eaaa6(mode) {
  switch (mode) {
    case 1:
      return 0.8;
    case 2:
      return 1.1;
    case 3:
      return 1.7;
    default:
      return;
  }
}