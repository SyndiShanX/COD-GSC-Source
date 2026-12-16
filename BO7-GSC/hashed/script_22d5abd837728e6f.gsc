/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_22d5abd837728e6f.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using scripts\common\system;

#namespace namespace_f91df86766a07d38;

function private autoexec __init__system__() {
  system::register(#"museum", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("museum", &function_36c1aac44e034591, &function_f13d1084c31b197d);
  namespace_e1711960173e16b5::registerchallenge("museum", "museum", &function_ab3f0dcc344d8ee8, &function_22ac8c21602a9a54, 1, &function_10aca8baf375b475);

  if(level.ztron.var_371903e5801e0e08) {
    namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("museum", 37, 4);
  }
}

function function_36c1aac44e034591() {
  level thread function_93a338e45c9b05e9();
}

function function_f13d1084c31b197d() {}

function function_93a338e45c9b05e9() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2) {
      if(level.ztron.var_371903e5801e0e08) {
        namespace_296243f309bcb5e7::function_b018ee630661e155("racing2");
        continue;
      }

      if(!level.ztron.var_95d8c7a469393957) {
        namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
      }
    }
  }
}

function function_ab3f0dcc344d8ee8() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("mimic");
}

function function_22ac8c21602a9a54() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_10aca8baf375b475() {
  chance = 5;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 2;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}