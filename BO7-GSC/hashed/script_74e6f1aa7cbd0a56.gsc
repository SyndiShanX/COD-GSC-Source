/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_74e6f1aa7cbd0a56.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\omnvar_utility;
#using scripts\common\utility;

#namespace namespace_91370be5565ac2ee;

function updateprogress(currentprogress, activityinstance, maxprogress, var_acbaed5b6084ba8e) {
  namespace_9085ae059032a84f::updateprogress(currentprogress, activityinstance, maxprogress, var_acbaed5b6084ba8e);

  if(!isDefined(currentprogress) && !isDefined(maxprogress)) {
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateProgressForPlayers: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  var_acbaed5b6084ba8e.players = activityinstance.playerparticipants;

  if(isDefined(currentprogress)) {
    if(!isDefined(var_acbaed5b6084ba8e)) {
      var_acbaed5b6084ba8e = {};
    }

    var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
    function_1c90859b607a24a2("ui_operator_mission_progress", currentprogress, activityinstance, var_acbaed5b6084ba8e);
  }

  if(isDefined(maxprogress)) {
    if(!isDefined(var_acbaed5b6084ba8e)) {
      var_acbaed5b6084ba8e = {};
    }

    var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
    function_1c90859b607a24a2("ui_operator_mission_progress_max", maxprogress, activityinstance, var_acbaed5b6084ba8e);
  }

  thread function_c88c5f89fc9cc571(activityinstance);
}

function function_a0a94881bc380bbf(stepindex, activityinstance, var_acbaed5b6084ba8e) {
  namespace_9085ae059032a84f::function_a0a94881bc380bbf(stepindex, activityinstance, var_acbaed5b6084ba8e);

  if(!isDefined(stepindex)) {
    utility::production_map_assert(0, "updateStepIndex : stepIndex is invalid!");
    return;
  }

  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "updateStepIndex: no valid activity instance specified");
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  if(!isDefined(var_acbaed5b6084ba8e.players)) {
    var_acbaed5b6084ba8e.players = activityinstance.playerparticipants;
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = 0;
  function_1c90859b607a24a2("ui_operator_mission_step_index", stepindex ?? 0, activityinstance, var_acbaed5b6084ba8e);
  thread function_c88c5f89fc9cc571(activityinstance);
  return 1;
}

function function_f9de8532e304341e(activityinstance, var_acbaed5b6084ba8e) {
  activityvariantdefinition = activityinstance namespace_9085ae059032a84f::function_837a0c8626c9b419();
  var_f2d9e7c8174d06a3 = namespace_9085ae059032a84f::function_d32fa66f2924c90d(activityvariantdefinition);

  if(!isDefined(var_f2d9e7c8174d06a3)) {
    return;
  }

  activityindex = function_43b5ed5a14a56573(#"hash_4411c2664941d558", var_f2d9e7c8174d06a3);

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  if(!isDefined(var_acbaed5b6084ba8e.players)) {
    var_acbaed5b6084ba8e.players = activityinstance.playerparticipants;
  }

  function_1c90859b607a24a2("ui_operator_mission_index", activityindex, activityinstance, var_acbaed5b6084ba8e);
}

function function_3b2c7f51f615befd(activityinstance, var_acbaed5b6084ba8e = {}) {
  if(!isDefined(var_acbaed5b6084ba8e.players)) {
    var_acbaed5b6084ba8e.players = activityinstance.playerparticipants;
  }

  var_acbaed5b6084ba8e.var_70ceaa17995f7807 = -1;
  function_1c90859b607a24a2("ui_operator_mission_index", -1, activityinstance, var_acbaed5b6084ba8e);
}

function private function_c88c5f89fc9cc571(activityinstance) {
  if(!activityinstance) {
    return;
  }

  activityinstance endon(#"activity_ended");
  activityinstance endon(#"instance_destroyed");

  if(activityinstance.var_a66e1b8908960d07) {
    return;
  }

  var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance);
  var_f550ec217dc0f60 = getdvarfloat(@ "hash_ffdd4c21dc544074", var_332f929de1894b2b.focusoverride ?? 5);
  activityinstance.var_a66e1b8908960d07 = 1;
  wait var_f550ec217dc0f60;
  activityinstance.var_a66e1b8908960d07 = undefined;
}

function private function_1c90859b607a24a2(omnvar, value, activityinstance, var_acbaed5b6084ba8e) {
  if(!activity_instance_common::isactivityinstance(activityinstance)) {
    utility::production_map_assert(0, "setOmnvarForPlayers: no valid activity instance specified");
    return;
  }

  players = var_acbaed5b6084ba8e.players;

  if(!isDefined(players)) {
    players = activityinstance.playerparticipants;
  }

  foreach(player in players) {
    player omnvar_utility::setcachedclientomnvar(omnvar, value);
  }
}