/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5fc1b76d5342bc8c.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_2399696a9d953451;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using scripts\mp\flags;

#namespace namespace_b451b5202140ccde;

function autoexec init() {
  thread function_7d730f4c289e66fd();
}

function private function_7d730f4c289e66fd() {
  level flags::function_2f3408423ccc9b2e("prematch_done");

  foreach(player in level.players) {
    thread function_53e0f8462eb23bf4(player);
  }
}

function private function_53e0f8462eb23bf4(player) {
  var_39520877e3384490 = player getclientomnvar("ui_mission_index");
  namespace_261e6593c1f614bf::function_63013f0b545be74e(-1, [player]);
  waitframe();
  namespace_261e6593c1f614bf::function_63013f0b545be74e(var_39520877e3384490, [player]);
}

function function_a33182f87738c4de(bundlename) {
  if(!isDefined(level.var_85ad931ab35bc52a)) {
    level.var_85ad931ab35bc52a = getscriptbundle(level.gametypebundle.missionstable);

    if(!isDefined(level.var_85ad931ab35bc52a)) {
      assertmsg("<dev string:x24>");
      return;
    }
  }

  if(!isDefined(level.var_b523943d4d2cba2b)) {
    level.var_b523943d4d2cba2b = [];
  }

  var_63218ba901b4b845 = isxhashasset(bundlename) ? bundlename : hashcat(%"hash_10953bfa19e5ded7", bundlename);

  if(isDefined(level.var_b523943d4d2cba2b[var_63218ba901b4b845])) {
    return level.var_b523943d4d2cba2b[var_63218ba901b4b845];
  }

  foreach(index, mission in level.var_85ad931ab35bc52a.missions) {
    if(mission.bundle == var_63218ba901b4b845) {
      bundle = getscriptbundlefieldvalues(mission.bundle, [#"hash_d4a1cc97ce5e839f", #"hash_1eddcb8dd7c05bc5"]);
      assert(isDefined(bundle.var_2d577ac3223e3dee), "<dev string:x65>" + getxhashsourcename(var_63218ba901b4b845) + "<dev string:x72>");
      level.var_b523943d4d2cba2b[var_63218ba901b4b845] = {
        #step: bundle.var_df27392240e8a77c ?? 0, #index: index
      };
      return level.var_b523943d4d2cba2b[var_63218ba901b4b845];
    }
  }
}

function function_724ff866fa7fb742(stringreference) {
  activityinstance = self;
  assert(activity_instance_common::isactivityinstance(activityinstance));
  activityinstance function_d3aa02fc5d62637d(stringreference, activityinstance.playerparticipants);
}

function function_d3aa02fc5d62637d(stringreference, players, state = 2) {
  var_acbaed5b6084ba8e = {
    #state: state
  };
  function_bb923ce693c606f9(stringreference, players, var_acbaed5b6084ba8e);
}

function function_16223345ffbb5859(var_9fbef9660c19a43c, players) {
  namespace_261e6593c1f614bf::function_be7a7a9facd486e7(players);
  namespace_261e6593c1f614bf::function_759924b87215156b(0, 0, players);
  function_d3aa02fc5d62637d(var_9fbef9660c19a43c, players);
}

function function_bb923ce693c606f9(var_9fbef9660c19a43c, players, var_acbaed5b6084ba8e) {
  var_3c9c65b200d3c068 = function_a33182f87738c4de(var_9fbef9660c19a43c);

  if(!isDefined(var_3c9c65b200d3c068)) {
    assertmsg("<dev string:x9a>" + var_9fbef9660c19a43c + "<dev string:xad>" + getxhashsourcename(level.gametypebundle.missionstable));
    return;
  }

  println("<dev string:xd2>", var_3c9c65b200d3c068.index, "<dev string:xe2>", var_3c9c65b200d3c068.step);

  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_index", var_3c9c65b200d3c068.index, -1);
    function_e2652264f8a4b37c(0, players);
    function_4a10c6b2bccfdecd(var_acbaed5b6084ba8e.state, players);
    setprogress(0, 0, players);
    function_33c02efd4a127b9e(var_3c9c65b200d3c068.step, players);
    return;
  }

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  if(!isDefined(var_acbaed5b6084ba8e.step)) {
    var_acbaed5b6084ba8e.step = var_3c9c65b200d3c068.step;
  }

  namespace_261e6593c1f614bf::initialize(var_3c9c65b200d3c068.index, players, var_acbaed5b6084ba8e);
}

function function_d9301d218459002e() {
  activityinstance = self;
  assert(activity_instance_common::isactivityinstance(activityinstance));
  activityinstance function_dac15947c2d451e9(activityinstance.playerparticipants);
}

function function_dac15947c2d451e9(players) {
  function_4a10c6b2bccfdecd(0, players);

  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_index", -1);
    return;
  }

  namespace_261e6593c1f614bf::function_63013f0b545be74e(-1, players);
}

function completed(players, var_72d91f1c0a3871af, var_653947f5949e9be3, var_acbaed5b6084ba8e, var_8c4d2e8ed953392) {
  println("<dev string:xf3>");
  function_4a10c6b2bccfdecd(3, players);
  delay = var_8c4d2e8ed953392 ?? getdvarfloat(@ "hash_9cc5d72383d6137f", 0.5);

  if(delay > 0) {
    wait delay;
  }

  if(var_72d91f1c0a3871af) {
    if(var_653947f5949e9be3 && var_acbaed5b6084ba8e) {
      var_acbaed5b6084ba8e.state = var_653947f5949e9be3;
    }

    function_bb923ce693c606f9(var_72d91f1c0a3871af, players, var_acbaed5b6084ba8e);
    return;
  }

  function_dac15947c2d451e9(players);
}

function failed(players, var_72d91f1c0a3871af, var_653947f5949e9be3) {
  println("<dev string:x105>");
  function_4a10c6b2bccfdecd(4, players);
  delay = getdvarfloat(@ "hash_6fa7e76c1c5bfddb", 0.5);

  if(delay > 0) {
    wait delay;
  }

  if(var_72d91f1c0a3871af) {
    function_d3aa02fc5d62637d(var_72d91f1c0a3871af, players, var_653947f5949e9be3);
    return;
  }

  function_dac15947c2d451e9(players);
}

function function_855fd697c30b090c(value) {
  activityinstance = self;
  assert(activity_instance_common::isactivityinstance(activityinstance));
  activityinstance function_fe5a48019d0d2e33(value, activityinstance.playerparticipants);
}

function function_fe5a48019d0d2e33(value, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_progress", value, 0);
    return;
  }

  namespace_261e6593c1f614bf::function_759924b87215156b(value, undefined, players);
}

function function_9025afff14ea9bee(value) {
  activityinstance = self;
  assert(activity_instance_common::isactivityinstance(activityinstance));
  activityinstance function_e5e3a5d667d0a9(value, activityinstance.playerparticipants);
}

function function_e5e3a5d667d0a9(value, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_progress_max", value, 0);
    return;
  }

  namespace_261e6593c1f614bf::function_759924b87215156b(undefined, value, players);
}

function setprogress(value, max, players) {
  if(!isDefined(max)) {
    function_fe5a48019d0d2e33(value, players);
    return;
  }

  function_fe5a48019d0d2e33(minint(value, max), players);
  function_e5e3a5d667d0a9(max, players);
}

function function_572260f3b30f1e52(objectiveindex, value, max, players) {
  if(!isDefined(objectiveindex) || objectiveindex < 1 || objectiveindex > 3) {
    throw ("Invalid objective index, only 1 to 3 are supported currently.");
    return;
  }

  println("<dev string:x114>", objectiveindex, "<dev string:x126>", value, isDefined(max) ? "<dev string:x133>" + max : "<dev string:x13b>");

  if(activity_instance_common::isactivityinstance(self)) {
    progressomnvar = "ui_mission_step_progress_" + objectiveindex;

    if(max) {
      var_1db26aa740f1180 = "ui_mission_step_progress_max_" + objectiveindex;
      namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, progressomnvar, minint(value, max), 0);
      namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, var_1db26aa740f1180, max, 0);
    } else {
      namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, progressomnvar, value, 0);
    }

    return;
  }

  namespace_261e6593c1f614bf::function_d84701041f6f95c2(objectiveindex, value, max, players);
}

function function_34a17ebd3b1e6de(var_a926a95db1acc6a9, var_f48f7700cd33a318) {
  activityinstance = self;
  assert(activity_instance_common::isactivityinstance(activityinstance));
  activityinstance function_b2ec62ad9ca3bf79(var_a926a95db1acc6a9, var_f48f7700cd33a318, activityinstance.playerparticipants);
}

function function_b2ec62ad9ca3bf79(var_a926a95db1acc6a9, var_f48f7700cd33a318, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    if(isDefined(var_f48f7700cd33a318)) {
      namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_br_objective_progress_bar_threshold", var_f48f7700cd33a318, 0);
    }

    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_br_objective_progress_bar", var_a926a95db1acc6a9, -1);
    return;
  }

  namespace_261e6593c1f614bf::function_759924b87215156b(var_a926a95db1acc6a9, undefined, players);

  if(isDefined(var_f48f7700cd33a318)) {
    foreach(player in players) {
      player setclientomnvar("ui_br_objective_progress_bar_threshold", var_f48f7700cd33a318);
    }
  }
}

function function_2ee97780d0898a9b(timeinseconds) {
  activityinstance = self;
  assert(activity_instance_common::isactivityinstance(activityinstance));
  activityinstance function_e2652264f8a4b37c(timeinseconds, activityinstance.playerparticipants);
}

function function_e2652264f8a4b37c(timeinseconds, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    var_8aed4c80d7354bc2 = 0;

    if(timeinseconds != 0) {
      var_8aed4c80d7354bc2 = gettime() + int(timeinseconds) * 1000;
    }

    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_end_time", var_8aed4c80d7354bc2, 0);
    return;
  }

  namespace_261e6593c1f614bf::function_1ee77ed07dcad9b7(timeinseconds, players);
}

function function_3134f518dc4eba30(var_bddd1f17a9f2e6a5) {
  assert(activity_instance_common::isactivityinstance(self));
  namespace_e55955ff7520be97::function_674cca638cafcae3(self.playerparticipants, self, "ui_br_timer_modification", 0);
  waitframe();
  namespace_e55955ff7520be97::function_674cca638cafcae3(self.playerparticipants, self, "ui_br_timer_modification", var_bddd1f17a9f2e6a5);
}

function setdifficulty(difficulty, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_difficulty", difficulty, 0);
    return;
  }

  namespace_261e6593c1f614bf::function_8d86622f598743d5(difficulty, players);
}

function function_1a032bc5281ce895(messagetext, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_message_text_loc_index", getlocstringindex(messagetext));
    return;
  }

  namespace_261e6593c1f614bf::function_c2f4da8976865f8d(messagetext, players);
}

function function_4a10c6b2bccfdecd(state, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_state", state, 0);
    return;
  }

  namespace_261e6593c1f614bf::function_6065da0279993033(state, players);
}

function function_3b7d5e996ba0c975(var_f28442c236e330f2, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_reward_amount", var_f28442c236e330f2, 0);
    return;
  }

  namespace_261e6593c1f614bf::function_64ea545e2a6e3023(var_f28442c236e330f2, players);
}

function function_33c02efd4a127b9e(stepindex, players) {
  if(activity_instance_common::isactivityinstance(self)) {
    namespace_e55955ff7520be97::function_674cca638cafcae3(players, self, "ui_mission_step_index", stepindex, 0);
    return;
  }

  namespace_261e6593c1f614bf::function_a706272b19d49be5(stepindex, players);
}