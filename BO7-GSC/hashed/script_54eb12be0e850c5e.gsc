/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_54eb12be0e850c5e.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using scripts\common\system;

#namespace namespace_46ccfcd87fa37e15;

function private autoexec __init__system__() {
  system::register(#"firebase", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("firebase", &function_36abfa380b27175e, &function_27465886d26db966);
  namespace_e1711960173e16b5::registerchallenge("firebase", "firebase", &function_8f4665e60b98774d, &function_a0799fdf9dfb17ab, 1, &function_6d4265735593cba6);
}

function function_36abfa380b27175e() {
  level thread function_e41694d9aced8418();
}

function function_e41694d9aced8418() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("side_scroller2");
    }
  }
}

function function_27465886d26db966() {
  self notify(#"hash_a626d36dbe95f447");
}

function function_8f4665e60b98774d() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("barreler_zombie");
}

function function_a0799fdf9dfb17ab() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_6d4265735593cba6() {
  chance = 35;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 20;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}