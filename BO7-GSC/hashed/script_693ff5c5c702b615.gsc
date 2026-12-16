/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_693ff5c5c702b615.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\spatial_zone_container.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\mp\utility\game_utility;
#using scripts\ob\activities\ob_activity_definition_utils;

#namespace namespace_b56c70c1e50e448d;

function private autoexec __init__system__() {
  system::register(#"hash_8577902fae53d3f6", #"activity_common", &init, undefined);
}

function private init() {
  activity_common::function_2dd4f07fa5c3e911("InstanceBegin", &function_48e49a495be3abc7);
  activity_common::function_2dd4f07fa5c3e911("InstanceEnd", &function_98e37b54c60ca5af);
  activity_common::function_2dd4f07fa5c3e911("ActivityEnd", &function_b906d8b98f7c0d9b);
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &function_bbfe69caf3c664e7);
  activity_common::function_2dd4f07fa5c3e911("PlayerFocusedOnActivity", &function_41b9be0725767299);
  activity_common::function_2dd4f07fa5c3e911("PlayerLoseFocusedOnActivity", &function_766eb6f0e6762e0a);
}

function private function_48e49a495be3abc7(relevantinfostruct) {
  var_bdff29cb8b08ca81 = namespace_9085ae059032a84f::function_f9aac5b745dab95a(self);

  if(var_bdff29cb8b08ca81 || !ob_activity_definition_utils::function_e0417ab27e1c8990(self)) {
    return;
  }

  function_5b81267bf51af13e();
}

function private function_98e37b54c60ca5af(relevantinfostruct) {
  if(self.var_a7787bde4fd6ef06) {
    self.var_a7787bde4fd6ef06 game_utility::questcircle_delete();
  }
}

function private function_b906d8b98f7c0d9b(relevantinfostruct) {
  if(self.var_a7787bde4fd6ef06) {
    self.var_a7787bde4fd6ef06 game_utility::questcircle_delete();
  }
}

function private function_bbfe69caf3c664e7(relevantinfostruct) {
  if(self.var_a7787bde4fd6ef06) {
    player_list = relevantinfostruct.playerlist;
    function_fcb9978a40ba7cd(player_list);

    if(!self.playerparticipants.size) {
      self.var_a7787bde4fd6ef06 game_utility::questcircle_delete();
    }
  }
}

function private function_41b9be0725767299(relevantinfostruct) {
  if(self.var_a7787bde4fd6ef06) {
    player_list = relevantinfostruct.playerlist;
    function_21a76db20e18aea4(player_list);
  }
}

function private function_766eb6f0e6762e0a(relevantinfostruct) {
  if(self.var_a7787bde4fd6ef06) {
    player_list = relevantinfostruct.playerlist;
    function_fcb9978a40ba7cd(player_list);
  }
}

function private function_5b81267bf51af13e() {
  var_41c1889e0c78dcc8 = {};
  var_3161d840c7a91947 = ob_activity_definition_utils::function_b56b6f51a8627848(self);

  if(var_3161d840c7a91947.usecustomdistance) {
    var_41c1889e0c78dcc8.type = 0;
    var_41c1889e0c78dcc8.radius = var_3161d840c7a91947.var_b41d7a0bdbf73429.customdistance;
  } else if(var_3161d840c7a91947.var_bd1d6827ce0e7426) {
    var_41c1889e0c78dcc8.type = 1;
    var_41c1889e0c78dcc8.var_e75438e1bb68f935 = var_3161d840c7a91947.spatialzonename[0].variant_object.spatialzonename;
    var_41c1889e0c78dcc8.var_bb17488b0463057d = (var_41c1889e0c78dcc8.var_bb17488b0463057d ?? 100) / 100;
  } else {
    assertmsg("<dev string:x24>", 0);
    return;
  }

  self.var_a7787bde4fd6ef06 = var_41c1889e0c78dcc8;
}

function private function_21a76db20e18aea4(players) {
  if(!self.var_a7787bde4fd6ef06 game_utility::function_985c90b550503e0d()) {
    if(self.var_a7787bde4fd6ef06.type == 0) {
      origin = activity_instance_common::function_776ee11e7acc64a5(self);
      radius = self.var_a7787bde4fd6ef06.radius;
    } else if(self.var_a7787bde4fd6ef06.type == 1) {
      spheres = spatial_zone_container::function_f7fc3e6c249a8256(self, self.var_a7787bde4fd6ef06.var_e75438e1bb68f935);
      origin = spatial_zone_container::function_2676e037929f0833(spheres[0]);
      radius = spatial_zone_container::function_231d9e91d8ef7b5f(spheres[0]) * self.var_a7787bde4fd6ef06.var_bb17488b0463057d;
    }

    var_443242a3539b813d = self.var_dcfee9bbb5135a78 ?? "Search_Area_Activity_Ob";
    self.var_a7787bde4fd6ef06 game_utility::questcircle_create(var_443242a3539b813d, origin, radius);
  }

  if(self.var_a7787bde4fd6ef06 game_utility::function_985c90b550503e0d()) {
    foreach(player in players) {
      self.var_a7787bde4fd6ef06 game_utility::questcircle_showtoplayer(player);
    }
  }
}

function private function_fcb9978a40ba7cd(players) {
  if(self.var_a7787bde4fd6ef06 game_utility::function_985c90b550503e0d()) {
    foreach(player in players) {
      self.var_a7787bde4fd6ef06 game_utility::questcircle_hidefromplayer(player);
    }
  }
}