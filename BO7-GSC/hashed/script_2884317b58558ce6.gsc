/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2884317b58558ce6.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_380ce71bf263d28b;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_6d87e612fb874e64;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_aeb1fc3a1fbad0a1;

function private autoexec __init__system__() {
  system::register(#"graveyard", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("graveyard", &function_c02770f5bbaa2caa, &function_3782e16821dfbc32);
  namespace_e1711960173e16b5::registerchallenge("graveyard", "graveyard", &function_c717ace489f03d61, &function_bfbc3b4f7a1b1487, 1, &function_2f9b4f78cc8c492a);

  if(level.ztron.var_371903e5801e0e08) {
    namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("graveyard", 40, 4);
  }
}

function function_c717ace489f03d61() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("ravager");
}

function function_bfbc3b4f7a1b1487() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_2f9b4f78cc8c492a() {
  chance = 15;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 7;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_c02770f5bbaa2caa() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("graveyard", "Wetness", 10, "round_about_to_start");
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("graveyard", "Snow", 15, "round_about_to_start");
  level thread function_d75bb4cb2d9aeb0c();
  level thread function_de2bd5cb01e66839();
}

function function_3782e16821dfbc32() {
  level.ztron.var_d5a46a191654f0dd = undefined;

  if(level.ztron.var_371903e5801e0e08) {
    level.ztron.var_bdbf6cf2011e0b2d = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("ritual").id;
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 0;
  }
}

function function_d75bb4cb2d9aeb0c() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");
    level.ztron.var_d5a46a191654f0dd = ["top", "right", "bottom"];

    if(level.ztron.var_655747f80ba601d9 == 2) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("shadow_vault");
      level.ztron.var_d5a46a191654f0dd = ["left"];
    }
  }
}

function function_bb30483e4f1d47fe() {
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

function function_de2bd5cb01e66839() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  if(level.ztron.var_95d8c7a469393957) {
    level.ztron.var_d0972e445894306d = 1200;
    return;
  }

  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");
  note = level utility::waittill_any_return("teleporter_being_opened");
  level thread function_bb30483e4f1d47fe();
  level thread namespace_ddd5a5669abed3a6::function_1485aa63334f37b0("prototype", "graveyard");
  level waittill(#"slayer_intro_done");

  if(level.ztron.var_f771214e277c6775 && getdvarint(@ "hash_9681219e9d760ed8", 1) == 1) {
    thread namespace_609fd939f61b7ae1::endgame("tie", game["end_reason"]["round_limit_reached"]);
  }
}