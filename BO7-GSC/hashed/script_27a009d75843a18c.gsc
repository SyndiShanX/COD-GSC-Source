/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_27a009d75843a18c.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;

#namespace namespace_6fa1944b719d6337;

function private autoexec __init__system__() {
  system::register(#"church", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("church", &function_96de54bf47f328ac, &function_ef5b9ed7a37c9ec8);
  namespace_e1711960173e16b5::registerchallenge("church", "church", &function_8d205eb1b0f42dbf, &function_19a8e7f237a2729, 1, &function_a43dd22fda18aca4);
}

function function_96de54bf47f328ac() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("church", "Snow", 3, "round_about_to_start");
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("church", "Wetness", 10, "round_about_to_start");
  level thread function_2a71a9f3e42ed2ba();
}

function function_ef5b9ed7a37c9ec8() {}

function function_2a71a9f3e42ed2ba() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2) {
      if(level.ztron.var_371903e5801e0e08) {
        namespace_296243f309bcb5e7::function_b018ee630661e155("rail_shooter");
        continue;
      }

      if(!level.ztron.var_95d8c7a469393957) {
        namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
      }
    }
  }
}

function function_8d205eb1b0f42dbf() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("disciple");
}

function function_19a8e7f237a2729() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_a43dd22fda18aca4() {
  chance = 6;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 3;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}