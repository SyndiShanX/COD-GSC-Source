/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_26bdd21dbb5b5fc8.gsc
**********************************************/

#using scripts\mp\weapons;

#namespace namespace_7bfb7f22014f83ed;

function function_40826e063563a661(var_d0a9d177707a4448, attacker, bundle) {
  assert(bundle.var_a0e0b1c7470493f, "<dev string:x24>");
  assert(bundle.var_9eb191c744a2051, "<dev string:x6d>");
  assert(bundle.var_a0e0b1c7470493f <= bundle.var_9eb191c744a2051, "<dev string:xb6>");
  assert(bundle.var_cf5a7c5927a46bef, "<dev string:x100>");
  assert(bundle.var_5ddcb34b88263285, "<dev string:x14c>");
  assert(bundle.var_cf5a7c5927a46bef <= bundle.var_5ddcb34b88263285, "<dev string:x198>");
  assert(bundle.var_25e40e7bc2651998, "<dev string:x1e8>");
  submunition_weapon = makeweapon(bundle.var_25e40e7bc2651998);

  for(i = 0; i < bundle.var_be7ca49acafe51c0; i++) {
    var_47881e236014e570 = function_f1ca4f9081f21ad2(var_d0a9d177707a4448, bundle, i);
    function_91d832c9e71088c0(submunition_weapon, var_47881e236014e570, attacker);
  }
}

function private function_91d832c9e71088c0(submunition_weapon, var_47881e236014e570, attacker) {
  submunition = magicgrenademanual(submunition_weapon, var_47881e236014e570.spawnorigin, var_47881e236014e570.velocity, var_47881e236014e570.fusetime, attacker);
  attacker weapons::grenadeinitialize(submunition, submunition_weapon);
  submunition setscriptablepartstate(#"visual", #"visible", 0);
  submunition setCanDamage(0);
  submunition thread function_bd2d58526614fa90(var_47881e236014e570.fusetime);
}

function private function_f1ca4f9081f21ad2(var_d0a9d177707a4448, bundle, index) {
  launch_force = randomfloatrange(bundle.var_cf5a7c5927a46bef, bundle.var_5ddcb34b88263285);
  launch_angle = randomfloatrange(25, 55);
  launch_direction = (cos(launch_angle), 0, sin(launch_angle));
  angle_progress = index / bundle.var_be7ca49acafe51c0;
  submunition_yaw = angle_progress * 6.28318 * 57.2958;
  launch_direction = rotatevector(launch_direction, (0, submunition_yaw, 0));
  return {
    #fusetime: randomfloatrange(bundle.var_a0e0b1c7470493f, bundle.var_9eb191c744a2051), #velocity: launch_direction * launch_force, #spawnorigin: var_d0a9d177707a4448 + launch_direction * 30
  };
}

function private function_bd2d58526614fa90(fuse_time) {
  self endon(#"explode", #"death");
  var_49b50f5eeb5b2df1 = 0.1 / fuse_time;
  var_caa17783fb8cc9f9 = 1 - var_49b50f5eeb5b2df1 * 5;
  var_3b6988ebe8298a9d = var_caa17783fb8cc9f9 / 5 + 0.1;
  var_79e5f4700457e149 = fuse_time * var_3b6988ebe8298a9d;

  for(var_4de30306971213a3 = 0; true; var_4de30306971213a3 = 1) {
    self setscriptablepartstate(#"ramp_up_fx", #"active", 0);
    wait 0.05;
    self setscriptablepartstate(#"ramp_up_fx", #"inactive", 0);
    wait 0.05;

    if(!var_4de30306971213a3) {
      var_86b219dcff523dd6 = var_79e5f4700457e149 - 0.1;

      if(var_86b219dcff523dd6 <= 0) {
        var_4de30306971213a3 = 1;
      } else {
        wait var_86b219dcff523dd6;
      }

      var_3b6988ebe8298a9d -= 0.05;

      if(var_3b6988ebe8298a9d < var_49b50f5eeb5b2df1) {
        var_3b6988ebe8298a9d = var_49b50f5eeb5b2df1;
        var_4de30306971213a3 = 1;
      }

      var_79e5f4700457e149 = fuse_time * var_3b6988ebe8298a9d;

      if(var_79e5f4700457e149 < 0.1) {
        var_79e5f4700457e149 = 0.1;
      }
    }
  }
}