/************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\ob\activities\ob_activity_vo_utility.gsc
************************************************************/

#using scripts\mp\overlord.gsc;
#using scripts\mp\loot\common_inventory.gsc;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_4e1f1a7ef824ddd5;
#using script_53c2c322b3861114;
#using scripts\common\activity_nexus\activity_player_broadcasting.gsc;
#using script_6c127c3e52a25f42;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\conditional_container;
#using scripts\common\player_broadcasting;
#using scripts\common\utility;
#using scripts\mp\utility\loot;
#using scripts\mp\utility\squad_utility;

#namespace ob_activity_vo_utility;

function function_3844a29027b73897() {
  self.var_d8052ec8b8687b04 = namespace_3192fb6d0258167::function_5e55b75611f91b21(self, 1, 0, 0);
}

function function_577cf91c91dd057c(activationname, players, var_ccbfc620a5324d26) {
  if(!isarray(players) || players.size == 0) {
    return 0;
  }

  var_ad12ee6083b40d29 = function_97461ad1be40adca(activationname);

  if(!isDefined(var_ad12ee6083b40d29)) {
    return;
  }

  if(isDefined(var_ad12ee6083b40d29.delay)) {
    wait var_ad12ee6083b40d29.delay;
  }

  return function_172546ee8da7101c(var_ad12ee6083b40d29.ref, players, 0, var_ccbfc620a5324d26);
}

function function_5cddd93a6c74470d(activationname, players, cooldownseconds) {
  if(!isarray(players) || players.size == 0) {
    return 0;
  }

  var_ad12ee6083b40d29 = function_97461ad1be40adca(activationname);

  if(!isDefined(var_ad12ee6083b40d29)) {
    return;
  }

  if(isDefined(var_ad12ee6083b40d29.delay)) {
    wait var_ad12ee6083b40d29.delay;
  }

  var_df05bfe0d860f4b1 = function_203aabe755cf54aa(players[0], 1);

  if(!isDefined(var_df05bfe0d860f4b1)) {
    return;
  }

  var_df05bfe0d860f4b1 = var_ad12ee6083b40d29.ref + var_df05bfe0d860f4b1;
  function_c3a28270c6ad56ff(var_df05bfe0d860f4b1, var_ad12ee6083b40d29.ref, players, cooldownseconds);
}

function function_172546ee8da7101c(eventref, players, includedeadplayers, var_ccbfc620a5324d26) {
  var_595bdef204f40e92 = function_c9c853d778b35da(players);

  if(var_595bdef204f40e92.size == 0) {
    return 0;
  }

  return overlord::playevent(eventref, var_595bdef204f40e92, 0, includedeadplayers, var_ccbfc620a5324d26);
}

function function_6caa1743696a5163(var_df05bfe0d860f4b1, eventref, players) {
  var_595bdef204f40e92 = function_c9c853d778b35da(players);

  if(var_595bdef204f40e92.size == 0) {
    return 0;
  }

  return overlord::function_6aacf43cc824bd3f(eventref, var_595bdef204f40e92, 0, var_df05bfe0d860f4b1);
}

function function_c3a28270c6ad56ff(var_df05bfe0d860f4b1, eventref, players, cooldownseconds) {
  if(!isDefined(self.var_3cf645f530b7bb7e)) {
    self.var_3cf645f530b7bb7e = [];
  }

  currenttime = gettime();
  var_db5a97b6e3d5cf6b = self.var_3cf645f530b7bb7e[var_df05bfe0d860f4b1];

  if(isDefined(var_db5a97b6e3d5cf6b) && var_db5a97b6e3d5cf6b + cooldownseconds * 1000 > currenttime) {
    return;
  }

  if(function_172546ee8da7101c(eventref, players)) {
    self.var_3cf645f530b7bb7e[var_df05bfe0d860f4b1] = currenttime;
  }
}

function private function_97461ad1be40adca(activationname) {
  if(!isDefined(activationname)) {
    return;
  }

  broadcastinstancestructs = namespace_2aca03e533f9f843::function_a9c87ab2939586d3(activationname, self);
  assert(broadcastinstancestructs.size == 1, "<dev string:x24>" + activationname + "<dev string:x75>");
  broadcastdata = broadcastinstancestructs[0] player_broadcasting::function_d95fdf9867bbbdc3();
  assert(broadcastdata.size == 1, "<dev string:x83>" + activationname + "<dev string:x75>");
  var_3e7ecef79f7490d7 = spawnStruct();
  var_3e7ecef79f7490d7.ref = namespace_2aca03e533f9f843::function_252db8813aaa17aa(broadcastdata[0]);
  var_3e7ecef79f7490d7.delay = namespace_2aca03e533f9f843::function_31e84005fb5b9b08(broadcastdata[0]);
  var_3e7ecef79f7490d7.var_de5624f4f93dc8f5 = namespace_2aca03e533f9f843::function_3d27a1ebdd4c4ce6(broadcastdata[0]);
  var_3e7ecef79f7490d7.shouldinterruptcurrent = namespace_2aca03e533f9f843::function_8f40b0da2744bec2(broadcastdata[0]);
  return var_3e7ecef79f7490d7;
}

function private function_c9c853d778b35da(players) {
  var_595bdef204f40e92 = [];

  if(isDefined(self.var_d8052ec8b8687b04) && isarray(players)) {
    foreach(player in players) {
      if(!isDefined(player)) {
        continue;
      }

      if(!conditional_container::function_33051347e9187361(self.var_d8052ec8b8687b04, player)) {
        continue;
      }

      var_595bdef204f40e92[var_595bdef204f40e92.size] = player;
    }
  }

  return var_595bdef204f40e92;
}

function function_203aabe755cf54aa(player, var_3639a7e4e43a1aac, var_e4883890d2581314) {
  key = undefined;

  if(isDefined(player)) {
    if(var_3639a7e4e43a1aac) {
      if(isDefined(player.team) && isDefined(player.sessionsquadid)) {
        key = "team:" + player.team + "id:" + player.sessionsquadid;
      }
    } else if(isDefined(player.guid)) {
      key = "playerguid:" + player.guid;
    }
  }

  if(isDefined(key) && isDefined(self) && var_e4883890d2581314) {
    activityid = activity_instance_common::getinstanceid(self);

    if(isDefined(activityid)) {
      key = "activityid:" + activityid + key;
    }
  }

  return key;
}

function function_b27832b735a17a22(players, lootref) {
  if(!isarray(players) || players.size == 0) {
    return false;
  }

  if(!isDefined(lootref)) {
    return false;
  }

  lootid = loot::getlootidfromref(lootref);

  if(!isDefined(lootid)) {
    return false;
  }

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    backpackindex = player common_inventory::function_d57aa72eb94634f9(lootid);

    if(backpackindex != -1) {
      return true;
    }
  }

  return false;
}

function function_3a48100939e009e9(activity_instance, broadcast, player_list) {
  var_bdff29cb8b08ca81 = namespace_9085ae059032a84f::function_f9aac5b745dab95a(activity_instance);

  if(var_bdff29cb8b08ca81) {
    return;
  }

  if(!isDefined(player_list)) {
    player_list = activity_instance.playerparticipants;
  }

  foreach(player in player_list) {
    var_8b4bf7272fe9636c = namespace_299913de46d0a77::function_33ba444e74651c68(player, #"libra_complete") ? broadcast + "_evil" : broadcast;
    activity_instance namespace_3192fb6d0258167::function_cb4750c84882dd07(var_8b4bf7272fe9636c, [player]);
  }
}

function function_49fac09ad2950d3d(activity_instance, broadcast) {
  foreach(player in level.players) {
    var_8b4bf7272fe9636c = namespace_299913de46d0a77::function_33ba444e74651c68(player, #"libra_complete") ? broadcast + "_evil" : broadcast;
    activity_instance namespace_3192fb6d0258167::function_cb4750c84882dd07(var_8b4bf7272fe9636c, [player]);
  }
}

function function_639b0047db8aec67(activity_instance, broadcast, player_list) {
  var_bdff29cb8b08ca81 = namespace_9085ae059032a84f::function_f9aac5b745dab95a(activity_instance);

  if(var_bdff29cb8b08ca81) {
    return;
  }

  if(!activity_instance.var_e80e7ecc02981e8b) {
    assert(activity_instance.var_4555610f800bc20b.size > 0, "<dev string:xda>");
    activity_instance.var_e80e7ecc02981e8b = utility::array_random(activity_instance.var_4555610f800bc20b);
  }

  if(!isDefined(player_list)) {
    player_list = activity_instance.playerparticipants;
  }

  var_8b4bf7272fe9636c = broadcast + "_" + activity_instance.var_e80e7ecc02981e8b;

  foreach(player in player_list) {
    activity_instance namespace_3192fb6d0258167::function_cb4750c84882dd07(var_8b4bf7272fe9636c, [player]);
  }
}

function function_877fc485f9e3afc4(activity_instance, broadcast, player_list) {
  if(!activity_instance.var_e028ae11b64464c0) {
    assert(activity_instance.var_7434362e69f8b46a.size > 0, "<dev string:x10e>");
    activity_instance.var_e028ae11b64464c0 = utility::array_random(activity_instance.var_7434362e69f8b46a);
  }

  if(!isDefined(player_list)) {
    player_list = activity_instance.playerparticipants;
  }

  var_8b4bf7272fe9636c = broadcast + "_" + activity_instance.var_e028ae11b64464c0;

  foreach(player in player_list) {
    activity_instance namespace_3192fb6d0258167::function_cb4750c84882dd07(var_8b4bf7272fe9636c, [player]);
  }
}

function function_5e9786e501cd7383(activity_instance, broadcast, player_list) {
  level endon(#"game_ended");
  var_bdff29cb8b08ca81 = namespace_9085ae059032a84f::function_f9aac5b745dab95a(activity_instance);

  if(var_bdff29cb8b08ca81) {
    return;
  }

  if(!activity_instance.var_e028ae11b64464c0) {
    assert(activity_instance.var_7434362e69f8b46a.size > 0, "<dev string:x10e>");
    activity_instance.var_e028ae11b64464c0 = utility::array_random(activity_instance.var_7434362e69f8b46a);
  }

  wait namespace_20068dc888f24d36::function_665586d27729aa6c(var_8b4bf7272fe9636c + "_" + activity_instance.var_e80e7ecc02981e8b);
  var_8b4bf7272fe9636c = broadcast + "_" + activity_instance.var_e028ae11b64464c0;
  var_c49ab8f906cc86b = broadcast + "_clapback";
  var_c806d9088d42aca6 = broadcast + "_lastword_" + activity_instance.var_e028ae11b64464c0;

  foreach(player in player_list) {
    namespace_3192fb6d0258167::function_cb4750c84882dd07(var_8b4bf7272fe9636c, [player]);
    wait namespace_20068dc888f24d36::function_665586d27729aa6c(var_8b4bf7272fe9636c);
    namespace_3192fb6d0258167::function_cb4750c84882dd07(var_c49ab8f906cc86b, [player]);
    wait namespace_20068dc888f24d36::function_665586d27729aa6c(var_8b4bf7272fe9636c);
    namespace_3192fb6d0258167::function_cb4750c84882dd07(var_c806d9088d42aca6, [player]);
  }
}

function function_9d4e8b8c2a6ccc45(var_26766893c256e824, var_937bb8893d6bb1a9, players) {
  var_60c3790f926f7be = 0;

  foreach(player in players) {
    if((utility::callsharedfunc(#"pmc_missions", #"hash_d5f749a6fb8d100d", player, var_26766893c256e824) || getdvarint(@ "hash_7846a66ee6afec3e", 0) || getdvarint(@ "hash_7b8b09c504a0c9a0", 0)) && !player utility::ent_flag(var_937bb8893d6bb1a9)) {
      var_60c3790f926f7be = 1;
      break;
    }
  }

  return var_60c3790f926f7be;
}

function function_ccd6521401b8950c(player, var_26766893c256e824) {
  if(!isPlayer(player)) {
    return false;
  }

  squadmembers = player squad_utility::getsquadmembers();

  foreach(member in squadmembers) {
    if(utility::callsharedfunc(#"pmc_missions", #"hash_d5f749a6fb8d100d", member, var_26766893c256e824) || getdvarint(@ "hash_7846a66ee6afec3e", 0)) {
      return true;
    }
  }

  return false;
}