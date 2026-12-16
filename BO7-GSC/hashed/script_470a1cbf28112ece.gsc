/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_470a1cbf28112ece.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_7831fd848651ac0d;

function private autoexec __init__system__() {
  system::register(#"fort_courtyard", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("fort_courtyard", &function_ce0cdd9cc2bab65e, &function_b7b3d8f68db8c866);
  namespace_e1711960173e16b5::registerchallenge("fort_courtyard", "fort_courtyard", &function_7b26db9ef1aa744d, &function_f4527722e65206ab, 1, &function_553cf551db29aa6, &function_f6460138c1d6567c);

  if(!level.ztron.var_371903e5801e0e08) {
    namespace_e8cf454f51a4286b::function_37c3ad87b4c84a3f("fort_courtyard", 46, 10);
  }
}

function function_ce0cdd9cc2bab65e() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("fort_courtyard", "Snow", 5, "round_about_to_start");
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("fort_courtyard", "Wetness", 10, "round_about_to_start", 10);
  level thread function_2dba1f7cef67d118();
}

function function_b7b3d8f68db8c866() {}

function function_2dba1f7cef67d118() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("rail_shooter");
    }
  }
}

function function_7b26db9ef1aa744d() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("vermin");
}

function function_f4527722e65206ab() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_553cf551db29aa6() {
  chance = 100;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 60;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_f6460138c1d6567c() {
  var_13e779d5bde58881 = utility::getStructArray("fort_courtyard_vermin_spawn", "targetname");
  assert(var_13e779d5bde58881.size > 0, "<dev string:x24>");
  var_631a5627981088b5 = var_13e779d5bde58881[randomintrange(0, var_13e779d5bde58881.size)];
  return var_631a5627981088b5;
}