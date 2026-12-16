/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_19c82990747977bd.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;

#namespace namespace_a36ce4b8d0ffd026;

function private autoexec __init__system__() {
  system::register(#"town_square", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("town_square", &function_f90be403f815d0bf, &function_530cbcd124561e87);
  namespace_e1711960173e16b5::registerchallenge("town_square", "town_square", &function_1c7295aa259455f2, &function_2b2421d77d3c9c0a, 1, &function_cf7c150eb8e8ee2b);
  namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("town_square", 36, 7);
}

function function_a3d03b6e7de433ea() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  if(level.players.size > 1) {
    return;
  }

  wait 180;
  level.ztron.var_184776ed83bf49a1 = 0;
}

function function_1c7295aa259455f2() {
  level thread function_a3d03b6e7de433ea();
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("heavy_armored_zombie");
  namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("town_square", 26, 7);
}

function function_2b2421d77d3c9c0a() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
  namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("town_square", 36, 7);
}

function function_39af7fe41fb09e52() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2) {
      if(level.ztron.var_371903e5801e0e08) {
        namespace_296243f309bcb5e7::function_b018ee630661e155("eggxit");
        continue;
      }

      if(!level.ztron.var_95d8c7a469393957) {
        namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
      }
    }
  }
}

function function_cf7c150eb8e8ee2b() {
  chance = 80;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 40;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_f90be403f815d0bf() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("town_square", "Snow", 5, "round_about_to_start", 12);
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("town_square", "Wetness", 5, "round_about_to_start", 12);
  namespace_652a29c8f9370278::function_c432c192a10985ad("mannequin");
  level thread function_39af7fe41fb09e52();
}

function function_530cbcd124561e87() {
  namespace_652a29c8f9370278::function_103f4348c83c32ce("mannequin");
}