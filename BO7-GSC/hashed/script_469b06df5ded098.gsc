/*********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_469b06df5ded098.gsc
*********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;

#namespace namespace_41ee40c3085c8dab;

function private autoexec __init__system__() {
  system::register(#"aethereal_jungle", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("aethereal_jungle", &function_23bf7819a282531c, &function_e5decf6416573758);
  namespace_e1711960173e16b5::registerchallenge("aethereal_jungle", "aethereal_jungle", &function_c27269dd97191f2f, &function_5c06c4f8feb991f9, 1, &function_d163932d5ec4dd34);
  arena = namespace_e8cf454f51a4286b::function_973956bb5a6e60f7("aethereal_jungle");

  if(isDefined(arena)) {
    if(level.ztron.var_371903e5801e0e08) {
      arena.var_50cd3f3dd72a4817 = getdvarint(@ "hash_61375ab5ed6e10d2", 4);
      return;
    }

    if(level.ztron.var_95d8c7a469393957) {
      arena.var_50cd3f3dd72a4817 = getdvarint(@ "hash_e8eb845415d72959", 7);
      return;
    }

    arena.var_50cd3f3dd72a4817 = getdvarint(@ "hash_940fcca278538a32", 5);
  }
}

function function_23bf7819a282531c() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("aethereal_jungle", "Wetness", 15, "round_about_to_start");
  level thread function_a057f8bf20428a0a();
}

function function_e5decf6416573758() {}

function function_a057f8bf20428a0a() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155(namespace_296243f309bcb5e7::function_cc95fac45228eccd());
    }
  }
}

function function_c27269dd97191f2f() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("abomination");
  level.ztron.var_37084fa69046d3b4 = 6;
  level.ztron.var_8c9b3f1f76d70867 = gettime() + 15000;
  level.ztron.var_cd3b78b45db638d8.var_e95772ef2aa376a0 = 1;
}

function function_5c06c4f8feb991f9() {
  level.ztron.var_cd3b78b45db638d8.var_e95772ef2aa376a0 = undefined;
  level.ztron.var_cd3b78b45db638d8 = undefined;
  level.ztron.var_37084fa69046d3b4 = undefined;
}

function function_d163932d5ec4dd34() {
  time = gettime();

  if(level.ztron.var_37084fa69046d3b4 > 0 && time > level.ztron.var_8c9b3f1f76d70867) {
    level.ztron.var_8c9b3f1f76d70867 = time + 20000;
    level.ztron.var_37084fa69046d3b4--;
    return level.ztron.var_cd3b78b45db638d8;
  }
}