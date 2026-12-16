/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5625771a778786ff.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;

#namespace namespace_419023fc07c5fcd4;

function private autoexec __init__system__() {
  system::register(#"estate_courtyard", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("estate_courtyard", &function_622134939b7be7b1, &function_4ca89708be9e4b9d);
  namespace_e1711960173e16b5::registerchallenge("estate_courtyard", "estate_courtyard", &function_76343c20a0cee88, &function_b894fac8fe98cf74, 1, &function_397c735643fd24d5);
}

function function_622134939b7be7b1() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("estate_courtyard", "Snow", 5, "round_about_to_start", 12);
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("estate_courtyard", "Wetness", 5, "round_about_to_start", 12);
  level.ztron.var_845785fe1acb998a = &function_903ad0895928478e;
  level.ztron.var_19104e5e9d7f256a = &function_b8ca4a67e46eaaa6;
  level thread function_b9352020c0b31d89();
}

function function_b9352020c0b31d89() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
    }
  }
}

function private function_903ad0895928478e(mode) {
  switch (mode) {
    case 2:
      return 800;
    case 3:
      return 1000;
    default:
      return;
  }
}

function private function_b8ca4a67e46eaaa6(mode) {
  switch (mode) {
    case 2:
      return 1.8;
    case 3:
      return 2.25;
    default:
      return;
  }
}

function function_4ca89708be9e4b9d() {
  level.ztron.var_845785fe1acb998a = undefined;
  level.ztron.var_19104e5e9d7f256a = undefined;
}

function function_76343c20a0cee88() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("amalgam");
}

function function_b894fac8fe98cf74() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_397c735643fd24d5() {
  chance = 3;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 2;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}