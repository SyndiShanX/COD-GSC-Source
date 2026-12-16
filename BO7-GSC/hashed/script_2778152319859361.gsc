/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2778152319859361.gsc
**********************************************/

#using scripts\common\vehicle_ai;

#namespace namespace_65ff2ea856c3d498;

function init() {
  level.Capricorn.var_5b3e8e1acce5010 = getscriptbundle(%"hash_507504286cbeef87");
}

function spawn_drone(struct) {
  drone = spawnVehicle("veh_sat_mil_air_drone_launcher_quad_capricorn", "script_vehicle", level.Capricorn.var_5b3e8e1acce5010.var_18f6603527072ff1, struct.origin, struct.angles ?? (0, 0, 0));
  drone forcenetfieldhighlod(1);
  drone setscriptablepartstate(#"breacher_setup", #"on");
  drone setscriptablepartstate(#"capricorn_idle", #"on");
  drone thread function_c9ae207b56b3968(struct);
  return drone;
}

function function_5825abbba29a9295() {
  drone = self;
  drone vehicle_ai::function_c439ae025b2bf434();
  drone addcomponent("path");
  drone function_eb88c4e66edbc855("p2p", "checkStuck", 1);
  drone function_eb88c4e66edbc855("p2p", "stuckDistanceThreshold", 10);
  drone function_eb88c4e66edbc855("p2p", "automaticFast", 0);
  drone function_eb88c4e66edbc855("p2p", "goalThreshold", 4);
  drone function_eb88c4e66edbc855("p2p", "goalThresholdMin", 2);
  drone function_eb88c4e66edbc855("p2p", "throttleSpeedThreshold", 2);
  drone function_eb88c4e66edbc855("p2p", "automaticFastTopspeedFraction", 1);
  drone function_eb88c4e66edbc855("p2p", "steeringMultiplier", 1);
  drone function_eb88c4e66edbc855("p2p", "throttleSpeedFarBelow", 1);
  drone function_eb88c4e66edbc855("p2p", "throttleSpeedFarAbove", 4);
  drone function_eb88c4e66edbc855("p2p", "throttleSpeedClose", 2);
  drone function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentEnable", 1);
  drone function_eb88c4e66edbc855("p2p", "vtol3DGoalAngleAlignmentInfluenceRange", 40);
  drone function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputEnable", 1);
  drone function_eb88c4e66edbc855("p2p", "vtol3DStrafeInputSlowDownDistance", 2);
  drone function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightEnable", 1);
  drone function_eb88c4e66edbc855("p2p", "vtol3DReachGoalHeightThreshold", 2);
  drone function_eb88c4e66edbc855("path", "advanceOnStart", 1);
  drone function_eb88c4e66edbc855("path", "radiusToStep", 125);
  drone function_eb88c4e66edbc855("path", "warpOnStart", 0);
  drone function_eb88c4e66edbc855("path", "useManualSpeed", 1);
  drone function_eb88c4e66edbc855("path", "navSplineUseDroneStepMethod", 1);
  drone function_eb88c4e66edbc855("path", "stepSpeedFactor", 0);
  drone function_eb88c4e66edbc855("path", "stepProximityFactor", 0);
}

function function_c9ae207b56b3968(struct) {
  self endon(#"hash_20dfb5b6ad2f7412");
  self endon(#"death");
  drone = self;
  drone function_5825abbba29a9295();
  drone thread function_7a7fa4f5b2a2cd38();

  while(isDefined(drone)) {
    self function_eb88c4e66edbc855("p2p", "goalPoint", struct.origin);
    self waittill(#"near_goal");
  }
}

function function_f8f3b3e5a09e898() {
  self notify(#"hash_20dfb5b6ad2f7412");
  self endon(#"death");
  drone = self;
  truck = level.Capricorn.truck;
  drone thread function_625a1771a213d302();
  var_25374e63f70159ee = vectornormalize2(anglesToForward(truck.angles));
  predictedpos = getclosestpointonnavmesh(truck.origin + var_25374e63f70159ee * 350) + (0, 0, 60);
  self function_eb88c4e66edbc855("p2p", "goalPoint", predictedpos);
  var_a913e8eccf3f51ea = spawnStruct();
  var_a913e8eccf3f51ea.origin = predictedpos;
  drone waittill(#"near_goal");
  drone thread explode();
}

function function_7a7fa4f5b2a2cd38() {
  self endon(#"death");
  level.Capricorn.truck endon(#"death");
  drone = self;

  while(isDefined(drone)) {
    dist = distance(level.Capricorn.truck.origin, drone.origin);

    if(dist < 2000) {
      drone thread function_f8f3b3e5a09e898();
      return;
    }

    waitframe();
  }
}

function function_625a1771a213d302() {
  self endon(#"death");
  drone = self;

  while(isDefined(drone)) {
    dist = distance(level.Capricorn.truck.origin, self.origin);

    if(dist < 300) {
      drone thread explode();
      return;
    }

    waitframe();
  }
}

function explode() {
  self notify(#"death");
  drone = self;
  drone radiusdamage(drone.origin, 350, 100, 100, undefined, "MOD_EXPLOSIVE");
  drone setscriptablepartstate(#"explode", #"on");
  wait 0.1;

  if(isDefined(drone)) {
    drone delete();
  }
}