/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_15501a5730b81d52.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;

#namespace namespace_fdb340f1c4c37c79;

function private autoexec __init__system__() {
  system::register(#"motel", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("motel", &function_16a3a9b0bc1b62, &function_52ab23bbf1fc52ca);
  namespace_e1711960173e16b5::registerchallenge("motel", "motel", &function_ed44c67ef0842559, &function_828ff22d78f6300f, 1, &function_da6bf194b11235f2);
}

function function_ed44c67ef0842559() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("mangler");
}

function function_828ff22d78f6300f() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_da6bf194b11235f2() {
  chance = 2;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 1;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_d903036663042b44() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("side_scroller3");
    }
  }
}

function function_16a3a9b0bc1b62() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("motel", "Snow", 5, "round_about_to_start", 12);
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("motel", "Wetness", 5, "round_about_to_start", 12);
  level thread function_d903036663042b44();
}

function function_52ab23bbf1fc52ca() {}