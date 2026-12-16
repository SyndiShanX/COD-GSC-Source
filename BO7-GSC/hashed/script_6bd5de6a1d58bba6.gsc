/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6bd5de6a1d58bba6.gsc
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

#namespace namespace_82e2c142fd3488e9;

function private autoexec __init__system__() {
  system::register(#"nuketown", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("nuketown", &function_a55e8d05b6597676, &function_3bbca8378f0696fe);
  namespace_e1711960173e16b5::registerchallenge("nuketown", "nuketown", &function_68d7384c5e8f3385, &function_20dcb59d4c1a8813, 1, &function_e7f38b624777440e);

  if(!level.ztron.var_371903e5801e0e08) {
    namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("nuketown", 46, 8);
  }
}

function function_a55e8d05b6597676() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("nuketown", "Snow", 15, "round_about_to_start");
  namespace_652a29c8f9370278::function_35cd7cda9fbadf39("mannequin", "ztron_difficulty_new_ai_mannequin");
  level.ztron.var_19104e5e9d7f256a = &function_b8ca4a67e46eaaa6;
  level thread function_5ab63d2a4b383f90();

  if(level.ztron.var_371903e5801e0e08) {
    level thread function_dcfc5fcfae20d0ad();
  }

  level waittill(#"round_about_to_start");
  var_a320a5e1b2b0ec6c = level.ztron.var_655747f80ba601d9 == 4;

  if(var_a320a5e1b2b0ec6c) {
    level.ztron.var_49108b7aaeef7d7f = 1;
    level.ztron.var_3e4860b8fe3e171 = 0;
    var_d33127d36fecf768 = utility::getStructArray("nuketown_inplace_spot", "targetname");

    if(var_d33127d36fecf768.size > 0) {
      var_71c2b26838e90f44 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("mannequin");

      foreach(var_631a5627981088b5 in var_d33127d36fecf768) {
        namespace_652a29c8f9370278::function_77e1bf43b991b4a(var_71c2b26838e90f44, 1, var_631a5627981088b5.origin, 0, undefined, level.players[0], undefined, level.ztron.var_9b6f9b0f3846ad94, undefined, -1, 1, 1);

        if(level.ztron.var_371903e5801e0e08) {
          level.ztron.var_3e4860b8fe3e171++;
        }
      }
    }
  }

  level.ztron.var_49108b7aaeef7d7f = 0;
}

function function_3bbca8378f0696fe() {
  if(level.ztron.var_371903e5801e0e08) {
    level.ztron.var_bdbf6cf2011e0b2d = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("ritual").id;
    level.ztron.var_a58d52a0faa75a57[level.ztron.var_a58d52a0faa75a57.size] = 0;
  }
}

function function_5ab63d2a4b383f90() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("nuke_vault");
    }
  }
}

function function_108896ccc7f72b32() {
  level endon(#"ztron_game_is_over");
  level utility::flag_set("arena_hold_teleporter");
  level waittill(#"hash_824e1ffce3b44832");
  level notify(#"hash_de7231834b51fa26");
  level utility::flag_clear("arena_hold_teleporter");
}

function function_dcfc5fcfae20d0ad() {
  if(level.ztron.var_821569a51a0437ae) {
    return;
  }

  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");
  note = level utility::waittill_any_return("teleporter_being_opened");
  level.ztron.var_3678ff7453f3c5cf = "slayer_arena_activated";
  level thread function_108896ccc7f72b32();
  level thread namespace_ddd5a5669abed3a6::function_1485aa63334f37b0("prototype", "nuketown");
  level waittill(#"slayer_intro_done");

  if(level.ztron.var_f771214e277c6775 && getdvarint(@ "hash_9681219e9d760ed8", 1) == 1) {
    thread namespace_609fd939f61b7ae1::endgame("tie", game["end_reason"]["round_limit_reached"]);
  }
}

function function_68d7384c5e8f3385() {
  level endon(#"arena_completed", #"ztron_game_is_over");
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("mannequin");

  if(level.ztron.var_371903e5801e0e08 && level.ztron.var_3e4860b8fe3e171) {
    level.ztron.var_91517987ca332e2a += level.ztron.var_3e4860b8fe3e171;
  }

  level.ztron.var_3e4860b8fe3e171 = undefined;
}

function private function_b8ca4a67e46eaaa6(mode) {
  switch (mode) {
    case 1:
      return 0.65;
    case 2:
      return 1.2;
    default:
      return;
  }
}

function function_20dcb59d4c1a8813() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_e7f38b624777440e() {
  chance = 20;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 6;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}