/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_689f8728d45cb7e6.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_player_common.gsc;
#using scripts\ob\systems\region_difficulty_manager.gsc;
#using script_77873e194e406c6d;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\conditional_container;
#using scripts\common\player_broadcasting;
#using scripts\common\utility;
#using scripts\mp\utility\teams;
#using scripts\ob\activities\ob_activity_definition_utils;

#namespace namespace_e1c8f2179967550d;

function function_28efaa36817be8e7(relevantparameters) {
  assert(isarray(relevantparameters) && relevantparameters.size == 1 && isPlayer(relevantparameters[0]), "<dev string:x24>");
  var_4949085b18f0d529 = relevantparameters[0];
  squad = teams::getsquadmates(var_4949085b18f0d529.team, var_4949085b18f0d529.sessionsquadid, 0);
  var_3dfe43044e41aeea = activity_participation::function_e8eabd79cc49540e(var_4949085b18f0d529);

  foreach(activityinfostruct in var_3dfe43044e41aeea) {
    activityinstance = level.activities.instances[activityinfostruct.instanceid];

    if(activityinstance.category == "Contract") {
      activity_participation::function_61aa2b2879f2c0a2(activityinstance, var_4949085b18f0d529, 1);
    }
  }

  if(squad.size >= 2) {
    var_5e05b63a19f5ae26 = squad[0];

    if(var_5e05b63a19f5ae26 == var_4949085b18f0d529) {
      var_5e05b63a19f5ae26 = squad[1];
    }

    var_670b784a3e3985b = activity_participation::function_e8eabd79cc49540e(var_5e05b63a19f5ae26);

    foreach(activityinfostruct in var_670b784a3e3985b) {
      activityinstance = level.activities.instances[activityinfostruct.instanceid];

      if(namespace_9085ae059032a84f::function_f35ffc5fdda1d8eb(activityinstance)) {
        if(!activity_participation::function_e7fc1202ac164928(activityinstance, var_4949085b18f0d529)) {
          activity_participation::function_bc67362dace4370c(activityinstance, var_4949085b18f0d529, "PlayerJoinedSquad");
        }
      }
    }
  }
}

function function_639c1a40c3369424(activityinstance, params) {
  assert(params.size == 1 && isDefined(params[0]), "<dev string:xc6>");
  player = params[0];
  var_210f95677c3dce5f = region_difficulty_manager::function_f9fbb630598afdc7(player.origin);
  activityorigin = activity_instance_common::function_776ee11e7acc64a5(activityinstance);
  var_e84f1e412814518f = region_difficulty_manager::function_f9fbb630598afdc7(activityorigin);
  return var_210f95677c3dce5f.index == var_e84f1e412814518f.index;
}

function function_a185cc42dd8b626c(player, params) {
  var_2414d468a1bc3d36 = namespace_e55955ff7520be97::function_ea1e42420617891c(player, "REV_OB_EXFIL");
  return !var_2414d468a1bc3d36;
}

function function_cfd7cf741d27af35(player, params) {
  return !level.var_bb86f77304f193c4.var_3d6368d667a0a3df || level.var_99540244ff335aea || player.var_4a59d674db96c66a && !player.var_8b4dd1978732538;
}

function function_40cd7a0b02ad86f7(player, params) {
  assert(isarray(params) && params.size == 2, "<dev string:xef>");
  broadcastinstance = params[0];
  activityinstance = params[1];
  broadcasttype = broadcastinstance player_broadcasting::getbroadcasttype();

  if(broadcasttype == "Overlord") {
    if(isDefined(level.var_50bffd5c74875fc0)) {
      if([[level.var_50bffd5c74875fc0]]()) {
        return false;
      }
    }
  }

  return true;
}

function function_17b1aba9c6f1eb57(relevantparameters) {
  assert(isarray(relevantparameters) && relevantparameters.size == 3, "<dev string:x130>");
  activityinstance = relevantparameters[0];
  player = relevantparameters[1];
  playerinzone = relevantparameters[2];
  assert(activity_instance_common::isactivityinstance(activityinstance), "<dev string:x1a9>");
  assert(isPlayer(player), "<dev string:x1ef>");

  if(playerinzone) {
    if(ob_activity_definition_utils::function_3b4776b96de74fb9(activityinstance)) {
      activityinstance thread function_802a9fdb4705d274(player);
    } else {
      activity_participation::function_bc67362dace4370c(activityinstance, player, "PlayerJoinedProximity");
    }

    return;
  }

  player notify(#"leave_proximity_join_zone");
}

function private function_802a9fdb4705d274(player) {
  var_502a5f74699d2293 = namespace_e55955ff7520be97::function_ef912bdece1bc4ef(player);

  if(var_502a5f74699d2293.var_ec35f87299d3788) {
    return;
  }

  var_e44515e5d93fde4d = conditional_container::function_fc04dbbd557e99c1(self.participationconditions, player);

  if(var_e44515e5d93fde4d.var_2060d7fd72693be3) {
    var_502a5f74699d2293.var_ec35f87299d3788 = 1;

    if(function_a775a2e9ee41b871(player)) {
      activity_participation::function_bc67362dace4370c(self, player, "PlayerJoinedProximity");
    }

    var_502a5f74699d2293.var_ec35f87299d3788 = 0;
    return;
  }

  if(namespace_634561435cfb3169::function_a940a26e08d4ac7e(@ "hash_39bc09a8c55a7875")) {
    namespace_634561435cfb3169::activitynexuslog("<dev string:x228>" + var_e44515e5d93fde4d.var_59e679186bcfdb0f, @ "hash_39bc09a8c55a7875", self, [player]);
  }
}

function private function_a775a2e9ee41b871(player) {
  result = 0;
  player setclientomnvar("ui_activity_acknowledgement", 10);
  var_eb313e3b23e3b943 = ["+activate", "+usereload"];
  var_e914ba7e5f325b54 = ["reject_activity", "-actionslot 4", "+actionslot 4"];

  foreach(cmd in var_eb313e3b23e3b943) {
    player notifyonplayercommand("accept_activity", cmd);
  }

  foreach(cmd in var_e914ba7e5f325b54) {
    player notifyonplayercommand("reject_activity", cmd);
  }

  thread function_6e8ccc8f353f3f20(player, var_eb313e3b23e3b943, var_e914ba7e5f325b54);
  msg = player utility::waittill_any_timeout(10, "accept_activity", "reject_activity", "leave_proximity_join_zone", "death_or_disconnect", "join_acknowledgement_cleanup");

  if(msg == "accept_activity" && self.state == "Idle") {
    result = 1;
  }

  function_191cae5be8c60042(player, var_eb313e3b23e3b943, var_e914ba7e5f325b54);
  return result;
}

function private function_6e8ccc8f353f3f20(player, var_eb313e3b23e3b943, var_e914ba7e5f325b54) {
  player endon(#"death_or_disconnect");
  player endon(#"join_acknowledgement_cleanup");
  utility::waittill_any("ActivityBegin", "activity_ended", "instance_destroyed");
  function_191cae5be8c60042(player, var_eb313e3b23e3b943, var_e914ba7e5f325b54);
}

function private function_191cae5be8c60042(player, var_eb313e3b23e3b943, var_e914ba7e5f325b54) {
  if(!isDefined(player)) {
    return;
  }

  foreach(cmd in var_eb313e3b23e3b943) {
    player notifyonplayercommandremove("accept_activity", cmd);
  }

  foreach(cmd in var_e914ba7e5f325b54) {
    player notifyonplayercommandremove("reject_activity", cmd);
  }

  player setclientomnvar("ui_activity_acknowledgement", 0);
  player notify(#"join_acknowledgement_cleanup");
}