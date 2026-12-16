/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6899ae2fb6097674.gsc
**********************************************/

#using scripts\common\callbacks;
#using scripts\common\scene;
#using scripts\common\utility;
#using scripts\common\values;

#namespace ob_robot_charging;

function function_8e231efbddecc102() {
  robot = self;
  robot endon(#"death");
  var_3dbe897459abcb80 = robot function_75b61926fa3bffb7();
  var_407685630f91fa62 = robot function_ac4b773923541577();

  if(!var_3dbe897459abcb80 && !var_407685630f91fa62) {
    return false;
  }

  robot.var_24954f14e27b448d = 0;
  robot val::set("ob_robot_charging", "ignoreme", 1);
  robot val::set("ob_robot_charging", "ignoreall", 1);
  robot val::set("ob_robot_charging", "damage", 0);
  robot.script_pushable_by_ai = 0;
  robot.script_pushable = 0;
  robot.var_1b42fde5e2f63855 = 1;

  if(var_3dbe897459abcb80) {
    scene_root = spawnStruct();
    scene_root.origin = robot.origin;
    scene_root.angles = robot.angles;
    scene_root scene::init([robot], "idle", "sat_ai_guildbot_folded");
    scene_root thread scene::play([robot], "idle");
    robot.scene_root = scene_root;
    robot callback::add(#"asm_death_anim", &function_bd1d69cee5ad085d);
    robot val::set("ob_robot_charging", "allow_battlechatter_vo", 0);
  } else if(var_407685630f91fa62) {
    robot.mode = "inactive";
    robot.var_e88e025ae79c116e = 1;
    robot.turret val::set("ob_robot_charging", "damage", 0);
  }

  robot.var_c298f0ce5ac17f27 = 1;
  return true;
}

function function_a454b3e78fa369f4() {
  robot = self;

  if(!robot.var_c298f0ce5ac17f27) {
    assertmsg("<dev string:x24>");
    return false;
  }

  var_3dbe897459abcb80 = robot function_75b61926fa3bffb7();
  var_407685630f91fa62 = robot function_ac4b773923541577();

  if(!var_3dbe897459abcb80 && !var_407685630f91fa62) {
    return false;
  }

  robot.var_24954f14e27b448d = 1;
  robot val::set("ob_robot_charging", "ignoreme", 0);
  robot val::set("ob_robot_charging", "ignoreall", 0);
  robot val::set("ob_robot_charging", "damage", 1);
  robot.script_pushable_by_ai = 1;
  robot.script_pushable = 1;
  robot.var_1b42fde5e2f63855 = undefined;

  if(var_3dbe897459abcb80) {
    robot val::set("ob_robot_charging", "allow_battlechatter_vo", 1);

    if(robot.scene_root) {
      robot.scene_root scene::play([robot], utility::array_random(["exit_01", "exit_02", "exit_03", "exit_04"]));
      robot.scene_root = undefined;
    } else {
      assertmsg("<dev string:x4a>");
    }
  } else if(var_407685630f91fa62) {
    robot.turret val::set("ob_robot_charging", "damage", 1);
    robot.mode = "attack";
  }

  return true;
}

function private function_bd1d69cee5ad085d(params) {
  if(self.scene_root) {
    self.scene_root scene::stop();
    self.scene_root = undefined;
  }
}

function private function_75b61926fa3bffb7() {
  robot = self;

  if(!robot.agent_type) {
    return 0;
  }

  return issubstr(robot.agent_type, "guild_bot");
}

function private function_ac4b773923541577() {
  robot = self;

  if(!robot.subclass) {
    return false;
  }

  return robot.subclass == "dawg";
}