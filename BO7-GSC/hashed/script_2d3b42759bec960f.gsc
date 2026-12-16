/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2d3b42759bec960f.gsc
**********************************************/

#using script_1f0925d68f1e342a;
#using script_208a12cbcccbfa63;
#using script_37595553428ca6e2;
#using script_3a4155a2b33b5e7e;
#using script_5205ec81f69edc94;
#using scripts\common\utility;
#using scripts\mp\compass;
#using scripts\mp\load;

#namespace mp_sat_freerun;

function main() {
  namespace_3c226c908736fc02::main();
  namespace_b3373e0cfd087cab::main();
  namespace_458d9a5ba04e28a1::main();
  load::main();
  level.outofboundstriggers = getEntArray("OutOfBounds", "targetname");
  compass::setupminimap("compass_map_mp_sat_freerun");
  game["attackers"] = "allies";
  game["defenders"] = "axis";
  game["allies_outfit"] = "urban";
  game["axis_outfit"] = "woodland";
  level thread namespace_7f4016b1e5df5533::function_297c978f34e89546();
}

function function_e12451b01ca72269() {
  wait 5;
  var_7a4eb683645a5cc = getEntArray("moving_platform", "script_noteworthy");

  foreach(var_6fc4896145e591cd in var_7a4eb683645a5cc) {
    if(isDefined(var_6fc4896145e591cd.target)) {
      utility::function_68d5b3e37629956a(var_6fc4896145e591cd);
      var_6fc4896145e591cd setmovingplatformdef("movingplatform_noairtrack");
      var_6fc4896145e591cd.destination = utility::getStruct(var_6fc4896145e591cd.target, "targetname");
      level thread function_2db46bf6fc01f39b(var_6fc4896145e591cd);
    }
  }

  var_3ba80855e6482009 = getEntArray("moving_platform_rotator", "script_noteworthy");

  foreach(var_6fc4896145e591cd in var_3ba80855e6482009) {
    utility::function_68d5b3e37629956a(var_6fc4896145e591cd);
    var_6fc4896145e591cd setmovingplatformdef("movingplatform_noairtrack");
    level thread function_c2032e060bc9f141(var_6fc4896145e591cd);
  }

  var_8dffa1456d97786a = getEntArray("animObj", "targetname");

  foreach(var_6fc4896145e591cd in var_8dffa1456d97786a) {
    utility::function_68d5b3e37629956a(var_6fc4896145e591cd);
    var_6fc4896145e591cd setmovingplatformdef("movingplatform_noairtrack");
  }

  var_5e7a865f0f9671de = getEntArray("moving_platform_trigger", "script_noteworthy");

  foreach(var_798a67322de652cb in var_5e7a865f0f9671de) {
    level trigger::makeenterexittrigger(var_798a67322de652cb, &moving_platform_trigger);
  }
}

function function_2db46bf6fc01f39b(var_6fc4896145e591cd) {
  level endon(#"game_ended");
  var_d86b9e940bba3042 = var_6fc4896145e591cd.script_delay;

  if(!isDefined(var_d86b9e940bba3042)) {
    var_d86b9e940bba3042 = 0;
  }

  var_f0cefe141a83bd0e = var_6fc4896145e591cd.script_wait;

  if(!isDefined(var_f0cefe141a83bd0e)) {
    var_f0cefe141a83bd0e = 0;
  }

  var_e661c6e9ff6f1059 = var_6fc4896145e591cd.script_speed;

  if(!isDefined(var_e661c6e9ff6f1059)) {
    var_e661c6e9ff6f1059 = 0;
  }

  var_283b6edd23a960d9 = var_6fc4896145e591cd.script_timeout;

  if(!isDefined(var_283b6edd23a960d9)) {
    var_283b6edd23a960d9 = 0;
  }

  var_4e1fa452e5a0c383 = 0;
  var_5240014eea17ad70 = 0;
  wait var_d86b9e940bba3042;

  while(true) {
    var_55d6f7109a4c262b = var_283b6edd23a960d9;

    if(var_55d6f7109a4c262b == 0) {
      var_55d6f7109a4c262b = abs(distance(var_6fc4896145e591cd.origin, var_6fc4896145e591cd.destination.origin)) / var_e661c6e9ff6f1059;
    }

    if(var_55d6f7109a4c262b != 0) {
      var_6fc4896145e591cd moveTo(var_6fc4896145e591cd.destination.origin, var_55d6f7109a4c262b, var_4e1fa452e5a0c383, var_5240014eea17ad70);

      if(var_6fc4896145e591cd.destination.script_noteworthy == "rotate") {
        var_6fc4896145e591cd rotateTo(vectortoangles(var_6fc4896145e591cd.destination.origin - var_6fc4896145e591cd.origin), var_55d6f7109a4c262b / 10);
      }

      wait var_55d6f7109a4c262b + var_f0cefe141a83bd0e;

      if(var_6fc4896145e591cd.destination.script_noteworthy == "teleport") {
        var_6fc4896145e591cd.destination = utility::getStruct(var_6fc4896145e591cd.destination.target, "targetname");
        var_6fc4896145e591cd.origin = var_6fc4896145e591cd.destination.origin;
      }
    }

    var_6fc4896145e591cd.destination = utility::getStruct(var_6fc4896145e591cd.destination.target, "targetname");
  }
}

function function_c2032e060bc9f141(var_6fc4896145e591cd) {
  level endon(#"game_ended");
  var_4ac5227b58bdf660 = var_6fc4896145e591cd.script_rotation_amount;

  if(!isDefined(var_4ac5227b58bdf660)) {
    var_4ac5227b58bdf660 = (0, 360, 0);
  }

  var_c888bf9cc42af65a = var_6fc4896145e591cd.script_speed;

  if(!isDefined(var_c888bf9cc42af65a)) {
    var_c888bf9cc42af65a = 0;
  }

  while(true) {
    var_6fc4896145e591cd rotateby(var_4ac5227b58bdf660, var_c888bf9cc42af65a);
    wait var_c888bf9cc42af65a;
  }
}

function private moving_platform_trigger(var_fd3a9f9e9a2a06c2, trigger) {
  if(isPlayer(var_fd3a9f9e9a2a06c2) && isalive(var_fd3a9f9e9a2a06c2)) {
    var_731647e2320d5afe = getEntArray(trigger.target, "targetname");

    foreach(var_6fc4896145e591cd in var_731647e2320d5afe) {
      var_c1b4eb2e077f1e2a = utility::getStruct(var_6fc4896145e591cd.target, "targetname");
      var_d86b9e940bba3042 = var_6fc4896145e591cd.script_delay;

      if(!isDefined(var_d86b9e940bba3042)) {
        var_d86b9e940bba3042 = 0;
      }

      var_e661c6e9ff6f1059 = var_6fc4896145e591cd.script_speed;

      if(!isDefined(var_e661c6e9ff6f1059)) {
        var_e661c6e9ff6f1059 = 0;
      }

      wait var_d86b9e940bba3042;
      var_55d6f7109a4c262b = abs(distance(var_6fc4896145e591cd.origin, var_c1b4eb2e077f1e2a.origin)) / var_e661c6e9ff6f1059;
      var_6fc4896145e591cd moveTo(var_c1b4eb2e077f1e2a.origin, var_55d6f7109a4c262b, 0, 0);
    }
  }
}