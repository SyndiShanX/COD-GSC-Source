/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_6e841597aa154b0f.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_gulag.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3c8ea7f78632414c;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\mp\laststand;
#using scripts\mp\objidpoolmanager;

#namespace namespace_4aabd2c8a4353c13;

function private autoexec __init__system__() {
  system::register(#"hash_55f0bf23421b5c0", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CONTRACT_MOSTWANTED", &activity_type_init);
}

function activity_type_init() {
  if(getdvarint(@ "hash_66b1b43daa3237e1", 0)) {
    return;
  }

  activity_common::function_944074f3079c1d4e("BR_CONTRACT_MOSTWANTED", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_MOSTWANTED", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_MOSTWANTED", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_MOSTWANTED", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("BRTimerExpired", &function_6ca2703d7c97d1d1, "BR_CONTRACT_MOSTWANTED");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &player_killed, "BR_CONTRACT_MOSTWANTED");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerEnterGulagMoment", &function_775aeca7bdad470a, "BR_CONTRACT_MOSTWANTED");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &function_290dc228bee9385c, "BR_CONTRACT_MOSTWANTED");
  activity_common::function_2dd4f07fa5c3e911("BRCacheOpened", &function_33344aaa21c280f8, "BR_CONTRACT_MOSTWANTED");
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_CONTRACT_MOSTWANTED");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_CONTRACT_MOSTWANTED");
  level.var_7b549ecd4f7f2b19 = spawnStruct();
  level.var_7b549ecd4f7f2b19.var_f45c29c0ca894ec8 = 21;
  level.var_7b549ecd4f7f2b19.var_3d60cfe23445889c = 0;
}

function activity_setup() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);
  activity_instance_common::function_46135a69bddfec2c(self);
}

function function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x24>"]));

  if(!isDefined(game["dialog"]["hvt_" + variantname + "_accept"])) {
    assert(isDefined(game["<dev string:x24>"]));
    game["dialog"]["mission_hvt_" + variantname + "_accept"] = data.acceptvo;
    game["dialog"]["mission_hvt_" + variantname + "_accept_first_person"] = data.var_98ecaf7d638c1682;
    game["dialog"]["mission_hvt_" + variantname + "_success"] = data.successvo;
    game["dialog"]["mission_hvt_" + variantname + "_success_first_person"] = data.var_9a9e1c0046ca975f;
    game["dialog"]["mission_hvt_" + variantname + "_failure"] = data.failvo;
    game["dialog"]["mission_hvt_" + variantname + "_eliminated"] = data.eliminatedvo;
    game["dialog"]["mission_hvt_" + variantname + "_attacker"] = data.attackervo;
  }
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_ca369031b554da2f notify(#"hash_2e919cb981d2eddd");
  teammates = arrayremove(teams::getteamdata(self.var_ca369031b554da2f.team, "players"), self.var_ca369031b554da2f);
  namespace_5c4d20478f7c27fb::displaysplashtoplayers(teammates, self.var_332f929de1894b2b.acceptsplash);
  namespace_5c4d20478f7c27fb::displayplayersplash(self.var_ca369031b554da2f, self.var_332f929de1894b2b.var_a6968efe62d58b96);
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "showing VIP splash to " + self.var_ca369031b554da2f.name);

  foreach(teammate in teammates) {
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "showing VIP splash to teammate " + self.var_ca369031b554da2f.name);
  }

  var_538dbfbe5d7a73c6 = [];

  foreach(player in level.players) {
    if(!player br_public::isplayeringulag() && player::isreallyalive(player) && !activity_participation::function_e7fc1202ac164928(self, player) && distance2d(player.origin, self.var_ca369031b554da2f.origin) <= self.var_332f929de1894b2b.notify_range) {
      var_538dbfbe5d7a73c6[var_538dbfbe5d7a73c6.size] = player;
    }
  }

  namespace_5c4d20478f7c27fb::displaysplashtoplayers(var_538dbfbe5d7a73c6, self.var_332f929de1894b2b.var_33836de9c5fcdda);
  level thread br_public::brleaderdialog("mission_hvt_" + self.varianttag + "_accept", 1, teammates, undefined, 2, undefined, self.var_332f929de1894b2b.var_11c52046ee17c775, 1);
  level thread br_public::brleaderdialogplayer("mission_hvt_" + self.varianttag + "_accept_first_person", self.var_ca369031b554da2f, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_a0f3d5edef809e06, undefined, 1);
  function_d3cfa6397f05e6ae();
  params = spawnStruct();
  params.distance = 0;
  namespace_5c4d20478f7c27fb::function_7ffcc3c218aece5c();
}

function activity_ended() {
  self endon(#"instance_destroyed");
  activity_succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);
  function_65e294b0bc0a65f5(activity_succeeded);
  function_5fc50230652de591();
}

function function_d4acef179eb9f9b2() {
  self endon(#"instance_destroyed");
}

function private function_d3cfa6397f05e6ae() {
  function_90be44e239a3c741();

  if(self.var_332f929de1894b2b.useflag) {
    self.var_ca369031b554da2f.var_6b6612d9ed859a59 = 1;
    function_37e7688019b2a3e2(self.var_ca369031b554da2f);
  }

  thread function_94b56dec7c1f95bc();
  function_5e2d86d7b24c04b7();
}

function private function_90be44e239a3c741() {
  icon_offset = self.var_ca369031b554da2f.origin + (0, 0, self.var_332f929de1894b2b.icon_offset);
  br_contract_manager::createquestobjicon("ui_mp_br_mapmenu_icon_assassin_objective_enemy", "active", icon_offset);
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "Acquired objective ID: " + self.objectiveiconid);
  objective_disableping(self.objectiveiconid, 1);
  function_125bf9250878659a();
  thread function_3dae567930b57f0a();
}

function private function_5e2d86d7b24c04b7() {
  namespace_5c4d20478f7c27fb::function_3fbbc67df36be7bb(self.var_332f929de1894b2b.contracttime);
}

function private function_65e294b0bc0a65f5(success) {
  rewards = undefined;

  if(success && isDefined(self.var_ca369031b554da2f)) {
    level thread br_public::brleaderdialogteamexcludeplayer("mission_hvt_" + self.varianttag + "_success", self.var_ca369031b554da2f.team, self.var_ca369031b554da2f, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_61dfddd29578c7ba, 1);
    level thread br_public::brleaderdialogplayer("mission_hvt_" + self.varianttag + "_success_first_person", self.var_ca369031b554da2f, 1, undefined, 2, undefined, self.var_332f929de1894b2b.var_d72a9b1da9f44ef3, undefined, 1);
    self.endstate = "Win";
    rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.rewardgroup, self.var_ca369031b554da2f);
    self.var_ca369031b554da2f.var_da9e389e6db488d9 = gettime();

    foreach(player in teams::getteamdata(self.var_ca369031b554da2f.team, "players")) {
      function_9d906095b92f071f(player, self.var_ca369031b554da2f, "vip");
    }
  } else {
    if(!self.endstate) {
      self.endstate = "Killed";
    }

    level thread br_public::brleaderdialogteam("mission_hvt_" + self.varianttag + "_failure", self.var_ca369031b554da2f.team, 1, 2, undefined, self.var_332f929de1894b2b.var_3071808d4812f79d, undefined, 1);
  }

  namespace_5c4d20478f7c27fb::endcontract(success, rewards, self.endstate);
}

function private function_5fc50230652de591() {
  foreach(player in teams::getteamdata(self.team, "players")) {
    br_contract_manager::hidequestobjiconfromplayer(player);
  }

  br_contract_manager::deletequestobjicon();

  if(self.var_332f929de1894b2b.useflag && isDefined(self.var_ca369031b554da2f)) {
    self.var_ca369031b554da2f.var_6b6612d9ed859a59 = undefined;
    self.var_ca369031b554da2f br::function_ccd86d629929e144();
  }
}

function private function_9d906095b92f071f(player, sponsor, var_8c8d4504a1d37f0e) {
  if(player.inlaststand) {
    player laststand::exit("last_stand_revived", player);
    return;
  }

  if(!isalive(player) && !player br_public::isplayerinorgoingtogulag()) {
    player thread br_gulag::playergulagautowin("vipRespawn", sponsor);
    return;
  }

  if(player br_public::isplayerinorgoingtogulag()) {
    player thread br_gulag::playerpulloutofgulagwin(sponsor, var_8c8d4504a1d37f0e);
  }
}

function private function_3dae567930b57f0a() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.var_ca369031b554da2f endon(#"death_or_disconnect");

  while(true) {
    wait self.var_332f929de1894b2b.var_2b4c354e4faca907;
    neworigin = self.var_ca369031b554da2f.origin + (0, 0, self.var_332f929de1894b2b.icon_offset);
    objidpoolmanager::update_objective_position(self.objectiveiconid, neworigin);
  }
}

function private function_125bf9250878659a() {
  foreach(player in level.players) {
    br_contract_manager::showquestobjicontoplayer(player);
  }

  players = self.playerparticipants;
  entnum = self.var_ca369031b554da2f getentitynumber();
  namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, "set contract widget parameter to " + self.var_ca369031b554da2f.name + "(" + entnum + ")");

  foreach(player in players) {
    player namespace_5c4d20478f7c27fb::function_525a0dd5ce55a274(entnum);
    br_contract_manager::hidequestobjiconfromplayer(player);
  }
}

function function_220cf16950d590c7(crate) {
  level endon(#"game_ended");

  while(isDefined(crate)) {
    waitframe();
  }

  crate notify(#"hash_ead8d675d18c5b92");
}

function function_65fa856fb85f5bb8(origin) {
  level endon(#"game_ended");
  self endon(#"hash_ead8d675d18c5b92");
  var_49ce31029f4370f1 = br_circle_util::gettimetilldangerforpoint(origin);

  if(level utility::waittill_notify_or_timeout_return("br_circle_relocation", var_49ce31029f4370f1) == "timeout") {
    if(isDefined(self.scriptedobjid)) {
      objidpoolmanager::update_objective_state(self.scriptedobjid, "active");
    }

    return;
  }

  thread function_65fa856fb85f5bb8(origin);
  return;
}

function function_6ca2703d7c97d1d1(params) {
  activity_instance_common::endactivity(self, 1);
}

function player_killed(params) {
  victim = params.victim;
  attacker = params.attacker;
  player = params.player;

  if(victim == self.var_ca369031b554da2f) {
    victim.var_48c4bed69647eb4d = 1;

    if(isDefined(attacker)) {
      if(self.team == attacker.team) {
        self.endstate = "Suicide";
        activity_instance_common::endactivity(self, 0);
        return;
      }

      rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.var_715436d002ba2a83, attacker, attacker.team, self);

      if(self.var_332f929de1894b2b.var_11ec4c3df5eb652c.var_e86b89671e4fd9a7) {
        var_40b965a332bf5634 = namespace_5c4d20478f7c27fb::function_396e4d818e829921(attacker);
        var_13624218cd8b0cb6 = (0, 0, 0);
        info = spawnStruct();
        info.origin = var_40b965a332bf5634;
        info.angles = var_13624218cd8b0cb6;
        info.activity = self;
        info.crateinfo = self.var_332f929de1894b2b.var_11ec4c3df5eb652c;
        namespace_5c4d20478f7c27fb::function_68426c67d3320967(attacker, info);
      }

      var_1498e80d62b44791 = level callback::response(0, #"hash_eff572fcb538519d", {
        #rewards: rewards, #player: params.attacker
      });

      if(!var_1498e80d62b44791 && isDefined(rewards["plunder"])) {
        var_f66479ce4f72eae6 = teams::getteamdata(attacker.team, "players");
        namespace_5c4d20478f7c27fb::displaysplashtoplayers(var_f66479ce4f72eae6, self.var_332f929de1894b2b.var_b3f07782025c19ba);
      }
    }

    activity_instance_common::endactivity(self, 0);
    return;
  }

  if(activity_participation::function_e7fc1202ac164928(self, attacker) && attacker != victim) {
    scoreeventname = #"hash_b39bbfef37b546c7";

    if(self.var_332f929de1894b2b.var_913cec740f4d6c99 == 15) {
      scoreeventname = #"hash_e31c48bd25d692aa";
    }

    attacker thread points::doscoreevent(scoreeventname);
    namespace_5c4d20478f7c27fb::function_cf8dc263065eabc9(self.var_332f929de1894b2b.var_913cec740f4d6c99);
  }
}

function function_775aeca7bdad470a(params) {
  player = params.player;

  if(!activity_participation::function_e7fc1202ac164928(self, player)) {
    br_contract_manager::hidequestobjiconfromplayer(player);
  }
}

function function_290dc228bee9385c(params) {
  player = params.player;

  if(!activity_participation::function_e7fc1202ac164928(self, player)) {
    br_contract_manager::showquestobjicontoplayer(player);
    return;
  }

  player namespace_5c4d20478f7c27fb::function_525a0dd5ce55a274(self.var_ca369031b554da2f getentitynumber());
}

function function_33344aaa21c280f8(params) {
  player = params.player;
  cache = params.cache;

  if(!isDefined(cache)) {
    return;
  }

  player points::doscoreevent(#"hash_397015fa876e62b2");
  namespace_5c4d20478f7c27fb::function_cf8dc263065eabc9(self.var_332f929de1894b2b.var_339d4bdbe7825ec5);
}

function player_joined_activity(params) {
  player_list = params.playerlist;
  var_99e714060e093089 = params.playerjoinreason;

  foreach(player in player_list) {
    namespace_5c4d20478f7c27fb::function_7b6b75418552ad07(self, player.name + " joined activity for reason: " + var_99e714060e093089);
  }
}

function function_37e7688019b2a3e2(player) {
  playerisinvehicle = vehicle::is_in_vehicle();

  if(!playerisinvehicle) {
    player br::function_f2d49b5c22624ea2("prop_zc_game_flag");
  }

  thread function_c0dc082640f52ccd(player);
}

function function_7888f8d0ae40c640(playerisinvehicle, player) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  player endon(#"death_or_disconnect");

  while(true) {
    if(!playerisinvehicle) {
      player waittill(#"vehicle_enter");
      player br::function_ccd86d629929e144();
    }

    player waittill(#"vehicle_exit");
    playerisinvehicle = 0;
    player br::function_f2d49b5c22624ea2("prop_zc_game_flag");
  }
}

function function_c0dc082640f52ccd(player) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  player endon(#"death_or_disconnect");
  level waittill(#"game_ended");
  player br::function_ccd86d629929e144();
}

function function_94b56dec7c1f95bc() {
  activity = self;
  activity endon(#"instance_destroyed");
  level endon(#"game_ended");
  activity.var_ca369031b554da2f waittill(#"disconnect");
  activity_instance_common::endactivity(self, 0);
}