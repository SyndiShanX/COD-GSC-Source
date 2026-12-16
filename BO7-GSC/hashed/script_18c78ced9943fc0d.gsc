/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_18c78ced9943fc0d.gsc
**********************************************/

#using script_13e6c475d9c90085;
#using script_318bf1750f5608d0;
#using script_456cc4da5869140b;
#using script_5151aa1c43d055dc;
#using script_6137b1347e4f3445;
#using script_7390fc30ef0c4bdc;
#using scripts\common\system;
#using scripts\common\utility;

#namespace namespace_6c2e83d73a1586be;

function private autoexec __init__system__() {
  system::register(#"aethereal_swamp", undefined, &function_fdd285aee4c855ac, undefined);
}

function function_fdd285aee4c855ac() {
  thread function_fe275d782acb1a4c();
}

function function_fe275d782acb1a4c() {
  waittillframeend();
  namespace_e8cf454f51a4286b::function_c61881897b87656d("aethereal_swamp", &function_acd0cc1516a8e00b, &function_e1caf869a6ee7bc3);
  namespace_e1711960173e16b5::registerchallenge("aethereal_swamp", "aethereal_swamp", &function_350fda1f81f7ae56, &function_4be3ebb7e563b986, 1, &function_d0c4c5c6a700398f);
}

function function_acd0cc1516a8e00b() {
  namespace_fc6a66b92e03bbb8::function_c66678f1a8379c69("aethereal_swamp", "Wetness", 15, "round_about_to_start");
  level.ztron.var_cbfc78346d18c0a0 = &function_c7a6d7c23caa5f8f;
  self.var_220593ca19df8dd6 = utility::getStructArray("aethereal_swamp_rise_spot", "targetname");
  level thread function_ca0830f9482a226f();
}

function function_e1caf869a6ee7bc3() {
  var_2ec04a3a0a77f002 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("riser_zombie");

  if(isDefined(var_2ec04a3a0a77f002) && isDefined(self.var_e06edc6a881a62fd)) {
    var_2ec04a3a0a77f002.var_56fd5a2eeb6cab96 = self.var_e06edc6a881a62fd;
    var_2ec04a3a0a77f002.var_d135f928b19777ae = self.var_e06edc6a881a62fd;
  }

  level.ztron.var_cbfc78346d18c0a0 = undefined;
}

function function_350fda1f81f7ae56() {
  level.ztron.var_cd3b78b45db638d8 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("toxic");
}

function function_ca0830f9482a226f() {
  level endon(#"ztron_game_is_over", #"arena_deactivated", #"arena_completed");

  while(true) {
    level waittill(#"round_about_to_start");

    if(level.ztron.var_655747f80ba601d9 == 3) {
      var_2ec04a3a0a77f002 = namespace_652a29c8f9370278::function_96eea0d09d5640d1("riser_zombie");

      if(isDefined(var_2ec04a3a0a77f002)) {
        level.ztron.var_9b6f9b0f3846ad94.var_e06edc6a881a62fd = var_2ec04a3a0a77f002.var_56fd5a2eeb6cab96;
        var_2ec04a3a0a77f002.var_56fd5a2eeb6cab96 = 50;
      }
    }

    if(level.ztron.var_655747f80ba601d9 == 2 && !level.ztron.var_95d8c7a469393957) {
      namespace_296243f309bcb5e7::function_b018ee630661e155("eggxit");
    }
  }
}

function function_4be3ebb7e563b986() {
  level.ztron.var_cd3b78b45db638d8 = undefined;
}

function function_d0c4c5c6a700398f() {
  chance = 100;

  if(level.ztron.var_371903e5801e0e08) {
    chance = 50;
  }

  if(randomint(100) < chance) {
    return level.ztron.var_cd3b78b45db638d8;
  }
}

function function_c7a6d7c23caa5f8f() {
  if(!isDefined(level.ztron.var_9b6f9b0f3846ad94.var_220593ca19df8dd6) || level.ztron.var_9b6f9b0f3846ad94.var_220593ca19df8dd6.size <= 0) {
    return;
  }

  var_e34770e6dd25f083 = namespace_5dacfe5e65973b06::function_55e798aacb02a82f(self.origin);

  if(isDefined(var_e34770e6dd25f083)) {
    var_2a0840232a60c3cd = [];

    foreach(spot in level.ztron.var_9b6f9b0f3846ad94.var_220593ca19df8dd6) {
      dist = distance(spot.origin, var_e34770e6dd25f083.origin);

      if(dist >= 128 && dist <= 256) {
        var_2a0840232a60c3cd[var_2a0840232a60c3cd.size] = spot;
      }
    }

    if(var_2a0840232a60c3cd.size > 0) {
      spawnloc = utility::array_random(var_2a0840232a60c3cd);
      return spawnloc;
    }
  }

  spawnloc = utility::array_random(level.ztron.var_9b6f9b0f3846ad94.var_220593ca19df8dd6);
  return spawnloc;
}