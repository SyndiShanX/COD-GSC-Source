/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_2399696a9d953451.gsc
**********************************************/

#namespace namespace_261e6593c1f614bf;

function initialize(var_39520877e3384490, players, var_acbaed5b6084ba8e) {
  clear(players);
  function_63013f0b545be74e(var_39520877e3384490, players);

  if(!isDefined(var_acbaed5b6084ba8e)) {
    var_acbaed5b6084ba8e = {};
  }

  state = var_acbaed5b6084ba8e.state ?? 1;
  function_6065da0279993033(state, players);
  step = var_acbaed5b6084ba8e.step ?? 0;
  function_a706272b19d49be5(step, players);

  if(isDefined(var_acbaed5b6084ba8e.timeremaining)) {
    function_1ee77ed07dcad9b7(var_acbaed5b6084ba8e.timeremaining, players);
  }

  if(isDefined(var_acbaed5b6084ba8e.maxprogress)) {
    function_759924b87215156b(0, var_acbaed5b6084ba8e.maxprogress, players);
  }

  if(isDefined(var_acbaed5b6084ba8e.difficulty)) {
    function_8d86622f598743d5(var_acbaed5b6084ba8e.difficulty, players);
  }

  if(isDefined(var_acbaed5b6084ba8e.rewardamount)) {
    function_64ea545e2a6e3023(var_acbaed5b6084ba8e.rewardamount, players);
  }
}

function private clear(players) {
  function_63013f0b545be74e(-1, players);
  function_6065da0279993033(0, players);
  function_1ee77ed07dcad9b7(0, players);
  function_a706272b19d49be5(0, players);
  function_8d86622f598743d5(0, players);
  function_64ea545e2a6e3023(0, players);
}

function function_a706272b19d49be5(stepindex, players) {
  function_be7a7a9facd486e7(players);
  function_759924b87215156b(0, 0, players);
  function_1c90859b607a24a2("ui_mission_step_index", stepindex, players);
}

function function_be7a7a9facd486e7(players) {
  for(i = 1; i <= 3; i++) {
    function_d84701041f6f95c2(i, 0, 0, players);
  }
}

function function_8d86622f598743d5(difficulty, players) {
  if(!isDefined(difficulty)) {
    return;
  }

  function_1c90859b607a24a2("ui_mission_difficulty", difficulty, players);
}

function function_1ee77ed07dcad9b7(timeremaining, players) {
  if(!isDefined(timeremaining)) {
    return;
  }

  var_8aed4c80d7354bc2 = 0;

  if(timeremaining != 0) {
    var_8aed4c80d7354bc2 = gettime() + timeremaining * 1000;
  }

  function_1c90859b607a24a2("ui_mission_end_time", var_8aed4c80d7354bc2, players);
}

function function_2b2cdf8a2b3a224c(freeze, players) {
  if(!isDefined(freeze)) {
    return;
  }

  function_1c90859b607a24a2("ui_mission_end_time_frozen", freeze, players);
}

function function_c2f4da8976865f8d(messagetext, players) {
  if(!isDefined(messagetext)) {
    return;
  }

  function_1c90859b607a24a2("ui_mission_message_text_loc_index", getlocstringindex(messagetext), players);
}

function function_759924b87215156b(currentprogress, maxprogress, players) {
  if(!isDefined(currentprogress) && !isDefined(maxprogress)) {
    return;
  }

  if(isDefined(currentprogress)) {
    function_1c90859b607a24a2("ui_mission_progress", currentprogress, players);
  }

  if(isDefined(maxprogress)) {
    function_1c90859b607a24a2("ui_mission_progress_max", maxprogress, players);
  }
}

function function_6065da0279993033(state, players) {
  if(!isDefined(state)) {
    return;
  }

  switch (state) {
    case 0:
      break;
    case 1:
      break;
    case 2:
      break;
    case 3:
      break;
    case 4:
      break;
    default:
      assertmsg("<dev string:x24>");
      return;
  }

  function_1c90859b607a24a2("ui_mission_state", state, players);
}

function function_64ea545e2a6e3023(rewardamount, players) {
  if(!isDefined(rewardamount)) {
    return;
  }

  function_1c90859b607a24a2("ui_mission_reward_amount", rewardamount, players);
}

function function_d84701041f6f95c2(var_1711bae6656762aa, var_29047ddb8e61612d, maxprogress, players) {
  if(!isDefined(var_29047ddb8e61612d) || !isDefined(var_1711bae6656762aa)) {
    return;
  }

  if(var_1711bae6656762aa < 1 || var_1711bae6656762aa > 3) {
    return;
  }

  progressomnvar = "ui_mission_step_progress_" + var_1711bae6656762aa;
  var_3f74564d55de8f0d = maxprogress ? minint(var_29047ddb8e61612d, maxprogress) : var_29047ddb8e61612d;
  function_1c90859b607a24a2(progressomnvar, var_3f74564d55de8f0d, players);

  if(maxprogress) {
    var_1db26aa740f1180 = "ui_mission_step_progress_max_" + var_1711bae6656762aa;
    function_1c90859b607a24a2(var_1db26aa740f1180, maxprogress, players);
  }
}

function function_63013f0b545be74e(index, players) {
  if(!isDefined(index)) {
    return;
  }

  function_1c90859b607a24a2("ui_mission_index", index, players);
}

function private function_1c90859b607a24a2(omnvar, value, players) {
  if(!players.size) {
    players = level.players;
  }

  foreach(player in players) {
    player setclientomnvar(omnvar, value);
  }
}