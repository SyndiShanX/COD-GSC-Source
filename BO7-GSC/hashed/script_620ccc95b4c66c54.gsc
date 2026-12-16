/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_620ccc95b4c66c54.gsc
**********************************************/

#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using script_4dbf393b22261d86;
#using scripts\mp\ob\systems\ob_laststand.gsc;
#using script_5fc1b76d5342bc8c;
#using script_60cd1c57e94be8d7;
#using scripts\mp\squads.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\menus;
#using scripts\mp\objidpoolmanager;

#namespace namespace_f9d6e98ad84e34de;

function private autoexec __init__system__() {
  system::register(#"hash_f6c1b840d734dda7", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("REV_OB_MOST_WANTED", &activity_type_init);
}

function activity_type_init() {
  thread init_devgui();

  activity_common::function_944074f3079c1d4e("REV_OB_MOST_WANTED", 0, &function_52136b07f9bfaf1b);
  activity_common::function_944074f3079c1d4e("REV_OB_MOST_WANTED", 1, &function_33af42e69d83cfe3);
  activity_common::function_944074f3079c1d4e("REV_OB_MOST_WANTED", 2, &function_bc61b81f9e7947fb);
  activity_common::function_944074f3079c1d4e("REV_OB_MOST_WANTED", 3, &function_b60e451f9ec639de);
  activity_common::function_944074f3079c1d4e("REV_OB_MOST_WANTED", 4, &function_3201f1f01a94887f);
  activity_common::function_944074f3079c1d4e("REV_OB_MOST_WANTED", 5, &function_156bb6324b446a70);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "REV_OB_MOST_WANTED");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &player_left_activity, "REV_OB_MOST_WANTED");
}

function function_52136b07f9bfaf1b() {
  self.var_91c91f4a631c481d = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
}

function function_33af42e69d83cfe3() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  assert(isDefined(self.var_acef2b0e97eb3491));
  namespace_b451b5202140ccde::function_855fd697c30b090c(self.var_acef2b0e97eb3491 getentitynumber());
  self.var_acef2b0e97eb3491 attach(%"prop_zc_game_flag", #"tag_stowed_back3", 1);
  thread function_710f0a9a49728d51();
  thread function_5cbb75887a45e42c();
}

function function_bc61b81f9e7947fb() {
  function_d333eb4053604712();
}

function function_b60e451f9ec639de() {
  function_d333eb4053604712();
}

function function_73e3f1bd9a27582e(var_acef2b0e97eb3491) {
  if(getdvarint(@ "hash_f979d0c904e88aa", -1) >= 0) {
    player = level.players[getdvarint(@ "hash_f979d0c904e88aa")];

    if(isDefined(player)) {
      var_acef2b0e97eb3491 = player;
    }
  }

  self.var_acef2b0e97eb3491 = var_acef2b0e97eb3491;
  self.var_acef2b0e97eb3491.var_789b7a49ee864fec = namespace_d7fa4530141146a5::function_de87bf7072515cd3(self.var_91c91f4a631c481d.objectivemarker, 0, 0);
  objidpoolmanager::update_objective_onentity(self.var_acef2b0e97eb3491.var_789b7a49ee864fec, self.var_acef2b0e97eb3491);
  objective_hidefromplayersinmask(self.var_acef2b0e97eb3491.var_789b7a49ee864fec);
  function_38b84cb3d4357dd7(self.var_acef2b0e97eb3491.var_789b7a49ee864fec);
  objective_addclienttomask(self.var_acef2b0e97eb3491.var_789b7a49ee864fec, self.var_acef2b0e97eb3491);
}

function function_d333eb4053604712() {
  if(isDefined(self.var_acef2b0e97eb3491)) {
    self.var_acef2b0e97eb3491 detach(%"prop_zc_game_flag", #"tag_stowed_back3");
  }

  self.var_acef2b0e97eb3491 = undefined;
}

function private function_710f0a9a49728d51() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  countdown = getdvarint(@ "hash_f99e6215770deffe", self.var_91c91f4a631c481d.countdownsec);
  namespace_b451b5202140ccde::function_2ee97780d0898a9b(countdown);
  wait countdown;
  activity_instance_common::endactivity(self, 1);
}

function private function_5cbb75887a45e42c() {
  self notify(#"hash_ff01b3961aba3d37");
  self endon(#"hash_ff01b3961aba3d37");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    if(!isDefined(self.var_acef2b0e97eb3491) || self.var_acef2b0e97eb3491 ob_laststand::function_e21c3192ded4d927()) {
      break;
    }

    waitframe();
  }

  activity_instance_common::endactivity(self, 0);
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;

  if(self.state == "Idle" && !isDefined(self.var_acef2b0e97eb3491)) {
    function_73e3f1bd9a27582e(player_list[0]);
    activity_instance_common::function_46135a69bddfec2c(self);
  }

  if(isDefined(self.var_acef2b0e97eb3491)) {
    foreach(player in player_list) {
      objective_addclienttomask(self.var_acef2b0e97eb3491.var_789b7a49ee864fec, player);
    }
  }
}

function player_left_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;

  if(self.state == "Active" && arraycontains(player_list, self.var_acef2b0e97eb3491)) {
    activity_instance_common::endactivity(self, 0);
    return;
  }

  if(isDefined(self.var_acef2b0e97eb3491)) {
    foreach(player in player_list) {
      objective_removeclientfrommask(self.var_acef2b0e97eb3491.var_789b7a49ee864fec, player);
    }
  }
}

function function_3201f1f01a94887f() {
  return self.var_acef2b0e97eb3491.origin;
}

function function_156bb6324b446a70(relevantinfostruct) {
  player = self.var_acef2b0e97eb3491;

  if(!isDefined(player)) {
    player = self.playerparticipants[0];
  }

  var_ed2431ff5fd3b5d8 = player.origin + anglesToForward(player.angles) * 60;
  var_ed2431ff5fd3b5d8 = getclosestpointonnavmesh(var_ed2431ff5fd3b5d8);
  var_ed2431ff5fd3b5d8 = utility::drop_to_ground(var_ed2431ff5fd3b5d8);
  return {
    #angles: (0, 0, 0), #origin: var_ed2431ff5fd3b5d8
  };
}

function init_devgui(params) {
  setdvarifuninitialized(@ "hash_f979d0c904e88aa", -1);
  setdvarifuninitialized(@ "hash_dcf2b9526e86ba33", -1);
  level thread function_a63131d304e9c01c();
  wait 1;
  devgui::function_9082edeb5db93280("<dev string:x24>");
  devgui::function_cd4e263c1f3018ae("<dev string:x50>", "<dev string:x66>", &function_dccc41f06ad47554, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x7b>", "<dev string:x91>", &function_dccc41f06ad47554, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xa6>", "<dev string:xbc>", &function_dccc41f06ad47554, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xd1>", "<dev string:xe7>", &function_dccc41f06ad47554, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:xfc>", "<dev string:x112>", &function_dccc41f06ad47554, 1);
  devgui::function_cd4e263c1f3018ae("<dev string:x127>", "<dev string:x13d>", &function_dccc41f06ad47554, 1);
  devgui::function_77df7fe7dd273e10();
}

function function_a63131d304e9c01c() {
  level endon(#"game_ended");

  while(true) {
    val = getdvarint(@ "hash_dcf2b9526e86ba33", -1);

    if(val >= 0) {
      setDvar(@ "hash_dcf2b9526e86ba33", -1);
      function_dccc41f06ad47554([val]);
    }

    wait 1;
  }
}

function function_dccc41f06ad47554(params) {
  index = int(params[0]);
  player = level.players[index];

  if(!isDefined(player.var_216062b6d1be5db)) {
    if(!isDefined(player.var_216062b6d1be5db)) {
      player.var_216062b6d1be5db = player.team;
    }

    if(!isDefined(player.var_cb733b3c39ce881f)) {
      player.var_cb733b3c39ce881f = player.sessionsquadid;
    }

    if(!isDefined(player.var_2020cf1489015e6e)) {
      player.var_2020cf1489015e6e = player.sessionuimemberindex;
    }

    var_a229f55b7f2358f = level.teamnamelist[2 + index];
    player menus::addtoteam(var_a229f55b7f2358f, 0, 1, 1);
    player squads::joinsquad(var_a229f55b7f2358f, 0, player.var_2020cf1489015e6e);
  } else {
    player menus::addtoteam(player.var_216062b6d1be5db, 0, 1, 1);
    player squads::joinsquad(player.var_216062b6d1be5db, player.var_cb733b3c39ce881f, player.var_2020cf1489015e6e);
    player.var_216062b6d1be5db = undefined;
  }

  namespace_e1c8f2179967550d::function_28efaa36817be8e7([player]);
}

# /