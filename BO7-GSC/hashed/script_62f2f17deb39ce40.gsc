/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_62f2f17deb39ce40.gsc
**********************************************/

#using scripts\mp\overlord.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_33e3590e7eb028f3;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\loot\common_cache.gsc;
#using script_74530594ba110aa8;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\scriptable;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\gameobjects;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\poi;

#namespace namespace_b52a40a0de3ec90a;

function private autoexec __init__system__() {
  system::register(#"hash_da46e3937970eaef", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_CONTRACT_RECON", &activity_type_init);
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_RECON", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_RECON", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_RECON", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_CONTRACT_RECON", 3, &function_d4acef179eb9f9b2);
  activity_common::function_2dd4f07fa5c3e911("PlayerJoin", &player_joined_activity, "BR_CONTRACT_RECON");
  activity_common::function_2dd4f07fa5c3e911("PlayerLeave", &namespace_5c4d20478f7c27fb::function_d0dded8c467ac5dd, "BR_CONTRACT_RECON");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerKilledMoment", &player_killed, "BR_CONTRACT_RECON");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerEnterGulagMoment", &function_775aeca7bdad470a, "BR_CONTRACT_RECON");
  activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &function_290dc228bee9385c, "BR_CONTRACT_RECON");
  activity_common::function_2dd4f07fa5c3e911("BRTimerExpired", &function_69a5d77415a88ce1, "BR_CONTRACT_RECON");
  activity_common::function_2dd4f07fa5c3e911("BRCircleTick", &function_8c9e7f303900412, "BR_CONTRACT_RECON");
  level.var_43a3c8517b4ceea0 = spawnStruct();
  level.var_43a3c8517b4ceea0 = getquestpoints(7, (0, 0, 0), 999999, 0, 1);
  level.var_43a3c8517b4ceea0 = arrayrandomize(level.var_43a3c8517b4ceea0);

  if(level.mapname == "<dev string:x24>") {
    var_1640e5063393ef6 = [];

    for(i = 0; i < 3; i++) {
      tempnode = spawnStruct();
      tempnode.angles = (0, 0, 0);
      tempnode.origin = (570 - i * 300, 705, -512);

      switch (i) {
        case 0:
          tempnode.spawnflags = 2;
          break;
        case 1:
          tempnode.spawnflags = 1;
          break;
        case 2:
        default:
          tempnode.spawnflags = 4;
          break;
      }

      level.var_43a3c8517b4ceea0[level.var_43a3c8517b4ceea0.size] = tempnode;
    }
  }

}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  self.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(activity_instance);
  function_bc041d7a3efbfe87(self.varianttag, self.var_332f929de1894b2b);

  if(utility::issharedfuncdefined(#"hash_da46e3937970eaef", #"hash_ca8e3ea9749d04d2")) {
    if(!utility::callsharedfunc(#"hash_da46e3937970eaef", #"hash_ca8e3ea9749d04d2")) {
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }
  }

  if(self.var_332f929de1894b2b.var_8aa7692a22ef3289) {
    function_6e26c995cce2b006();

    if(!isDefined(self.var_b25418214626adee)) {
      activity_instance_common::function_9aeeabe50fc9cc3e(self);
      return;
    }
  }

  scriptable::scriptable_addusedcallbackbypart(self.var_332f929de1894b2b.domscriptable, &function_4cf1fce206ba178d);
  scriptable::scriptable_addusedcallbackbypart(self.var_332f929de1894b2b.var_519ad982094d0798, &function_4cf1fce206ba178d);
  scriptable::scriptable_addusedcallbackbypart(self.var_332f929de1894b2b.var_e881d4bcdfe42bf0, &function_4cf1fce206ba178d);

  if(getdvarint(@ "hash_17275ec2e0515d12", 0)) {
    level thread function_70ef765b4625d0e8();
  }

  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function function_6e26c995cce2b006() {
  switch (self.var_332f929de1894b2b.var_2ba9cef780c7e4b1) {
    case #"hash_3aabf9627591d71e":
      self.var_b25418214626adee = namespace_b1cf6bc97b7960f3::function_8aabe8488ceb5c2f(self.var_1103806baee402d5, self.var_332f929de1894b2b, level.var_43a3c8517b4ceea0);
      break;
    case #"hash_92bd366a87a75da9":
      self.var_b25418214626adee = function_1c2db8c871620b5();
      break;
    case #"hash_bc1498e071889798":
      self.var_b25418214626adee = function_e6a4eade8bb558c7(self.var_ca369031b554da2f);
      break;
    default:
      assertmsg("<dev string:x35>");
      self.var_b25418214626adee = undefined;
      return;
  }

  if(self.var_b25418214626adee) {
    self.var_b25418214626adee.task = self;
    self.var_b25418214626adee.activity_instance = self;
  }
}

function function_bc041d7a3efbfe87(variantname, data) {
  assert(isDefined(game["<dev string:x4d>"]));

  if(!isDefined(game["dialog"]["mission_" + variantname + "_start"])) {
    game["dialog"]["mission_" + variantname + "_start"] = data.startvo;
    game["dialog"]["mission_" + variantname + "_start_capture"] = data.var_6a4ec5528f806683;
    game["dialog"]["mission_" + variantname + "_start_capture_first_person"] = data.var_1befa01023971f6c;
    game["dialog"]["mission_" + variantname + "_success"] = data.successvo;
    game["dialog"]["mission_" + variantname + "_time_expired"] = data.var_da337e6084c18db3;
    game["dialog"]["mission_" + variantname + "_circle_fail"] = data.var_7996b2d5b768cfd1;
  }
}

function activity_begin() {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  if(!self.var_b25418214626adee) {
    function_6e26c995cce2b006();
  }

  result = function_9c5a52201f47f21();

  if(result) {
    function_4c65c2e783fb9be3();
  } else {
    logstring("<dev string:x54>");

    self.endstate = "FailedToFindObj";
    activity_instance_common::endactivity(self, 0);
  }

  params = spawnStruct();
  params.distance = distance2d(self.var_441d26d05f86b224, self.var_b25418214626adee.domflag.origin);
  namespace_5c4d20478f7c27fb::function_7ffcc3c218aece5c(params);
}

function activity_ended(activity_succeeded) {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");
  succeeded = activity_instance_common::function_6bb0be4a3940d6e3(self);
  function_45c67d6fc8398dfa(succeeded);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(isDefined(activity_instance.icon)) {
    playersonteam = teams::getteamdata(activity_instance.team, "players");

    foreach(player in playersonteam) {
      objidpoolmanager::objective_playermask_hidefrom(activity_instance.icon, player);
      objidpoolmanager::function_beebd729a49b6cc3(player);
      objidpoolmanager::function_6ac40386d1cd0d9a(activity_instance.icon, player);
    }

    objidpoolmanager::returnobjectiveid(activity_instance.icon);
  }

  activity_instance.objectiveiconid = activity_instance.objidnum;

  if(isDefined(activity_instance.var_b25418214626adee)) {
    activity_instance.var_b25418214626adee.domflag.trigger delete();

    if(isDefined(activity_instance.domflag.var_60cf788941c958e5)) {
      activity_instance.domflag.var_60cf788941c958e5 delete();
    }

    activity_instance br_contract_manager::deletequestobjicon();
    activity_instance.domflag thread function_4d792dbccddbda42(activity_instance.var_b25418214626adee.domflag, activity_instance.successfullycompleted == 1);
    activity_instance.var_b25418214626adee.domflag = undefined;
    activity_instance.var_b25418214626adee.activity_instance = undefined;
    activity_instance.var_b25418214626adee.task = undefined;
    activity_instance.var_b25418214626adee.setup = undefined;
    activity_instance.var_b25418214626adee.showworldicon = undefined;
    activity_instance.var_b25418214626adee.offset3d = undefined;
    activity_instance.var_b25418214626adee.curorigin = undefined;
    activity_instance.var_b25418214626adee.objidnum = undefined;
    activity_instance.var_b6c5eeeebd9383f5 = undefined;
  }
}

function function_9c5a52201f47f21() {
  if(utility::issharedfuncdefined(#"hash_da46e3937970eaef", getxhash(self.var_332f929de1894b2b.var_21c1c94f88e9a36c))) {
    utility::callsharedfunc(#"hash_da46e3937970eaef", getxhash(self.var_332f929de1894b2b.var_21c1c94f88e9a36c), self.var_ca369031b554da2f);
    return isDefined(self.var_b25418214626adee);
  }

  switch (self.var_332f929de1894b2b.var_2ba9cef780c7e4b1) {
    case #"hash_3aabf9627591d71e":
    case #"hash_bc1498e071889798":
      self.var_b25418214626adee = function_fb73a57e1c865df9(self.var_b25418214626adee, self.var_ca369031b554da2f);
      break;
    case #"hash_92bd366a87a75da9":
      self.var_b25418214626adee = function_a51220fef73d29bf(self.traincar, self.var_ca369031b554da2f);
      break;
    default:
      assertmsg("<dev string:x35>");
      self.var_b25418214626adee = undefined;
      break;
  }

  return isDefined(self.var_b25418214626adee);
}

function private function_e6a4eade8bb558c7(var_ca369031b554da2f) {
  if(!isDefined(var_ca369031b554da2f.origin) || !isDefined(self.var_332f929de1894b2b) || !isDefined(level.var_43a3c8517b4ceea0)) {
    return;
  }

  var_afaf5f7a191b2490 = namespace_b1cf6bc97b7960f3::function_8aabe8488ceb5c2f(var_ca369031b554da2f.origin, self.var_332f929de1894b2b, level.var_43a3c8517b4ceea0);

  if(!isDefined(var_afaf5f7a191b2490)) {
    closestnode = undefined;
    closestdistsq = undefined;

    foreach(domnode in level.var_43a3c8517b4ceea0) {
      if(!isDefined(domnode.origin)) {
        continue;
      }

      if(domnode.task || domnode.setup) {
        continue;
      }

      distsq = distancesquared(var_ca369031b554da2f.origin, domnode.origin);

      if(!isDefined(closestdistsq) || distsq < closestdistsq) {
        closestdistsq = distsq;
        closestnode = domnode;
      }
    }

    var_afaf5f7a191b2490 = closestnode;
  }

  return var_afaf5f7a191b2490;
}

function function_4c65c2e783fb9be3() {
  namespace_5c4d20478f7c27fb::function_3fbbc67df36be7bb(self.var_332f929de1894b2b.contracttime);
  var_8c36ce5b76fe890f = self.var_b25418214626adee;
  self.curorigin = self.var_b25418214626adee.domflag.origin;
  self.offset3d = (0, 0, 50);
  gameobjects::requestid(1, 1, undefined, 1);
  var_8c36ce5b76fe890f.curorigin = var_8c36ce5b76fe890f.domflag.origin;
  var_8c36ce5b76fe890f.offset3d = (0, 0, 50);
  var_8c36ce5b76fe890f gameobjects::requestid(1, 1, undefined, 1);
  self.icon = var_8c36ce5b76fe890f.objidnum;
  iconposition = self.var_b25418214626adee.domflag.origin + (0, 0, 70);
  namespace_b1cf6bc97b7960f3::function_62238d8e13a6af13(self.objidnum, iconposition, self.var_332f929de1894b2b.objectiveicon);
  namespace_b1cf6bc97b7960f3::function_62238d8e13a6af13(var_8c36ce5b76fe890f.objidnum, iconposition, self.var_332f929de1894b2b.objectiveicon);
  objective_removeallfrommask(self.objidnum);
  namespace_5c4d20478f7c27fb::function_87a015bf03f9d1f6(self.objidnum);
  objidpoolmanager::function_eb808b97701a4793(self.icon);
  objidpoolmanager::objective_set_play_intro(self.icon, 0);
  objective_setlabel(self.objidnum, self.var_332f929de1894b2b.var_13b0ba523cf008e1);
  thread br_contract_manager::function_d2646c7b2b23ae4b("secure_recon_assigned", self.team, self.squadindex);
  level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_start", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_5486d2d12b5e3459, undefined, 1);

  if(self.var_332f929de1894b2b.var_107d056da158ac5b) {
    players = self.playerparticipants;

    foreach(player in players) {
      var_8c36ce5b76fe890f.domflag enablescriptableplayeruse(player);
    }
  } else {
    var_8c36ce5b76fe890f.domflag thread function_c75169201c854564();
  }

  if(self.var_332f929de1894b2b.var_2ba9cef780c7e4b1 == "Train") {
    objidpoolmanager::update_objective_onentity(self.objidnum, self.domflag.var_60cf788941c958e5);
    objidpoolmanager::update_objective_onentity(self.icon, self.domflag.var_60cf788941c958e5);
  }
}

function function_69a5d77415a88ce1(params) {
  function_e0cf16a02cca49f8();
}

function function_8c9e7f303900412(params) {
  if(self.var_b6c5eeeebd9383f5) {
    return;
  }

  if(isDefined(self.var_b25418214626adee)) {
    if(!self.securing || self.var_b25418214626adee.domflag.playersintrigger.size < 1) {
      if(!br_circle_util::ispointindangercircle(self.var_b25418214626adee.domflag.origin, level.var_ea96217a33eb6457)) {
        level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_circle_fail", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_bddea2f4a049fb25, undefined, 1);
        self.var_b6c5eeeebd9383f5 = 1;
        self.endstate = "Circle";
        activity_instance_common::endactivity(self, 0);
      }
    }
  }
}

function function_45c67d6fc8398dfa(succeeded) {
  if(succeeded) {
    rewards = br_contract_manager::function_83f627106ef43736(self.var_332f929de1894b2b.rewardgroup, self.var_b25418214626adee);
  }

  if(self.flare) {
    self.flare notify(#"hash_739027432f9c536c");
  }

  namespace_b1cf6bc97b7960f3::function_3992efb53108782(0);
  namespace_5c4d20478f7c27fb::endcontract(succeeded, rewards, self.endstate);
}

function function_1c2db8c871620b5() {
  if(!level.wztrain_info.var_3f22b3306999dc4c.size) {
    return;
  }

  traincar = level.wztrain_info.var_3f22b3306999dc4c[randomint(level.wztrain_info.var_3f22b3306999dc4c.size)];
  self.traincar = traincar;
  return traincar.var_b25418214626adee;
}

function player_joined_activity(var_8fb6571535ac1544) {
  player_list = var_8fb6571535ac1544.playerlist;
  var_99e714060e093089 = var_8fb6571535ac1544.playerjoinreason;
}

function player_killed(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.victim)) {
    if(!namespace_5c4d20478f7c27fb::function_79f1eba39959ffed(self)) {
      self.endstate = "Killed";
      activity_instance_common::endactivity(self, 0);
    }
  }
}

function function_775aeca7bdad470a(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.player)) {
    if(isDefined(self.objidnum) && self.objidnum != -1) {
      objidpoolmanager::objective_playermask_hidefrom(self.objidnum, params.player);
    }
  }
}

function function_290dc228bee9385c(params) {
  if(activity_participation::function_e7fc1202ac164928(self, params.player)) {
    if(isDefined(self.objidnum) && self.objidnum != -1) {
      objidpoolmanager::objective_playermask_addshowplayer(self.objidnum, params.player);
    }
  }
}

function function_4cf1fce206ba178d(instance, part, state, useplayer, bautouse, usestring) {
  if(isstring(instance.activity_instance.var_332f929de1894b2b.domgesture)) {
    deployresult = useplayer br_contract_manager::function_14a772eecc5cf7d1(makeweapon(instance.activity_instance.var_332f929de1894b2b.domgesture), undefined, instance.activity_instance.var_332f929de1894b2b.var_eeccb0f33daf68f2);
  } else {
    deployresult = useplayer br_contract_manager::function_14a772eecc5cf7d1(instance.activity_instance.var_332f929de1894b2b.domgesture, undefined, instance.activity_instance.var_332f929de1894b2b.var_eeccb0f33daf68f2);
  }

  if(!deployresult) {
    return;
  }

  if(instance.node.spawnflags & 4) {
    instance setscriptablepartstate(instance.activity_instance.var_332f929de1894b2b.var_e881d4bcdfe42bf0, "unusable");
  } else if(instance.node.spawnflags & 2) {
    instance setscriptablepartstate(instance.activity_instance.var_332f929de1894b2b.var_519ad982094d0798, "unusable");
  } else if(instance.node.spawnflags & 1) {
    instance setscriptablepartstate(instance.activity_instance.var_332f929de1894b2b.domscriptable, "unusable");
  }

  function_bff21f4529905f83(instance, useplayer);
}

function function_bff21f4529905f83(instance, player) {
  level thread br_public::brleaderdialogplayer("mission_" + instance.activity_instance.varianttag + "_start_capture_first_person", player, 1, undefined, 2, undefined, instance.activity_instance.var_332f929de1894b2b.var_c11ab78c137e5948, undefined, 1);
  players = teams::getteamdata(instance.activity_instance.team, "players");
  players = arrayremove(players, player);
  level thread br_public::brleaderdialog("mission_" + instance.activity_instance.varianttag + "_start_capture", 1, players, undefined, 2, undefined, instance.activity_instance.var_332f929de1894b2b.var_f644b39eef88ea97, 1);
  player notify(#"hash_90cb896cd890da37");

  if(instance.activity_instance.var_332f929de1894b2b.var_6e9874e04cc8925d) {
    if(getdvarint(@ "hash_22ec3c39b0a3790d", instance.activity_instance.var_332f929de1894b2b.var_35592efc3e50f473)) {
      type = level.mapname == "mp_saw_sm_island" ? "dom_sm_island" : "dom";
      level thread br_contract_manager::utilflare_shootflare(instance.origin, type, undefined, undefined, 1, instance.activity_instance);
    } else {
      level thread br_contract_manager::utilflare_shootflare(instance.origin, "dom");
    }
  }

  objidpoolmanager::objective_set_play_intro(instance.activity_instance.objidnum, 0);
  instance.activity_instance thread function_1dc8f4a527cfbfbf(instance, instance.activity_instance.objidnum);
  instance.activity_instance namespace_5c4d20478f7c27fb::function_87a015bf03f9d1f6(instance.activity_instance.icon);

  if(instance.activity_instance.var_c49e2e658305b134) {
    objidpoolmanager::objective_set_show_progress(instance.activity_instance.objidnum, 1);
  }

  instance.activity_instance thread domflag_update(instance.activity_instance.domflag, instance.activity_instance.icon, instance.activity_instance.objidnum);
}

function domflag_update(domflag, objidnum, var_4bebb75e86ab0cd4) {
  function_fbeb5b58737a1cf1(domflag, objidnum, var_4bebb75e86ab0cd4);
}

function private function_fbeb5b58737a1cf1(domflag, objidnum, var_4bebb75e86ab0cd4) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  self.securing = 1;
  objective_setpinned(objidnum, 1);

  if(self.var_332f929de1894b2b.var_67535682825ef252) {
    domflag function_d51f9fbdc73f5704();
  }

  playersonteam = self.playerparticipants;
  overlord::playevent("secure_recon_uploading", playersonteam);
  timer = 0;
  duration = self.var_332f929de1894b2b.domcapturetime * 1000;

  while(true) {
    count = 0;
    var_372ea00d5a2d40fc = 0;

    foreach(arr in domflag.var_64f8beac2aabdec5) {
      foreach(player in arr) {
        if(player) {
          if(isPlayer(player) && activity_participation::function_e7fc1202ac164928(self, player)) {
            var_372ea00d5a2d40fc = 1;
            objidpoolmanager::function_72efeaceb614613a(objidnum, player, 2, 2, self.var_332f929de1894b2b.timeremainingtext);
            objective_setpinnedprogressbartext(self.var_332f929de1894b2b.timeremainingtext, player);
            objidpoolmanager::objective_playermask_addshowplayer(objidnum, player);
          }

          count++;
        }
      }
    }

    if(!var_372ea00d5a2d40fc) {
      count = 0;
    }

    namespace_b1cf6bc97b7960f3::function_3992efb53108782(count);

    if(count > 0) {
      if(!self.var_6472f484147d1cab) {
        self.var_6472f484147d1cab = 1;
        namespace_5c4d20478f7c27fb::function_951f899c3ca23364(1);
        objective_disableping(objidnum, 1);
        calloutmarkerping::function_73084f64fa34a5a8(var_4bebb75e86ab0cd4);
      }

      var_5d1f53051ff9c230 = self.var_332f929de1894b2b.var_51704ad3d151a5ed;
      var_2c0804422a8e5842 = 0;

      if(level.maxteamsize > 1) {
        var_2c0804422a8e5842 = var_5d1f53051ff9c230 / (level.maxteamsize - 1);
      }

      capturerate = 1 + (count - 1) * var_2c0804422a8e5842;
      timer += level.frameduration * capturerate;
      progress = timer / duration;
      progress = clamp(progress, 0, 1);

      if(timer < duration) {
        objective_setprogress(var_4bebb75e86ab0cd4, progress);
        objective_setprogress(objidnum, progress);
        namespace_b1cf6bc97b7960f3::play_spotrep_capture_sfx(progress, domflag.playersintrigger);
      } else {
        self.capturingplayer = domflag.playersintrigger[0];
        level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_success", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_61dfddd29578c7ba, undefined, 1);
        self.endstate = "Win";
        activity_instance_common::endactivity(self, 1);
        self.securing = 0;
        break;
      }
    } else if(self.var_6472f484147d1cab) {
      self.var_6472f484147d1cab = 0;
      namespace_5c4d20478f7c27fb::function_951f899c3ca23364(0);
      objective_disableping(objidnum, 0);
    }

    waitframe();
  }
}

function function_fb73a57e1c865df9(node, var_ca369031b554da2f) {
  if(!isDefined(node)) {
    assertmsg("<dev string:x97>");
    return;
  }

  if(!(node.spawnflags & 7)) {
    assertmsg("<dev string:xcf>");
  }

  v_origin = getgroundposition(node.origin, 1);
  var_2a21be5f74f73c3d = node.angles ?? (0, 0, 0);
  node.angles = var_2a21be5f74f73c3d;
  function_76472a1deb75b7bb(var_ca369031b554da2f, node, v_origin, var_2a21be5f74f73c3d);
  self.domflag.script_poi = poi::poi_findpoioriginisin(node.origin, 1);
  domradius = br_contract_manager::questpointgetradius(node);
  self.domflag.trigger = spawn("trigger_radius", node.origin, 0, int(domradius), self.var_332f929de1894b2b.var_1e35088397af1053);
  self.domflag.radius = domradius;
  self.domflag.trigger utility::trigger_on();
  self.domflag.playersintrigger = [];
  self.domflag.activity_instance = self;
  node.setup = 1;
  node.domflag = self.domflag;
  self.domflag.node = node;

  foreach(player in level.players) {
    self.domflag disablescriptableplayeruse(player);
  }

  self.domflag thread domflag_watchtrigger();
  return node;
}

function function_a51220fef73d29bf(traincar, var_ca369031b554da2f) {
  if(!isDefined(traincar)) {
    assertmsg("<dev string:x10d>");
    return;
  }

  if(!isDefined(traincar.var_b25418214626adee)) {
    assertmsg("<dev string:x146>");
    return;
  }

  if(!(traincar.var_b25418214626adee.spawnflags & 7)) {
    assertmsg("<dev string:xcf>");
  }

  var_2a21be5f74f73c3d = function_5d9d4913d5a2c4a7(traincar);
  var_92b32d702db115f1 = function_839a57500b3790b4(traincar);
  function_76472a1deb75b7bb(var_ca369031b554da2f, traincar, var_92b32d702db115f1, var_2a21be5f74f73c3d);
  self.domflag.script_poi = poi::poi_findpoioriginisin(var_92b32d702db115f1, 1);
  domradius = br_contract_manager::questpointgetradius(traincar.var_b25418214626adee);
  self.domflag.trigger = spawn("trigger_radius", var_92b32d702db115f1, 0, int(domradius), self.var_332f929de1894b2b.var_1e35088397af1053);
  self.domflag.radius = domradius;
  self.domflag.trigger utility::trigger_on();
  self.domflag.playersintrigger = [];
  self.domflag.task = self;
  self.domflag.activity_instance = self;
  traincar.var_b25418214626adee.setup = 1;
  traincar.var_b25418214626adee.domflag = self.domflag;
  var_8e758561227fe312 = self.traincar.linked_model;
  var_d9023661ba5b3a40 = self.traincar.var_b25418214626adee.origin ?? (0, 0, 0);
  linkangles = self.traincar.var_b25418214626adee.angles ?? (0, 0, 0);
  self.domflag scriptablesetparententity(var_8e758561227fe312, var_d9023661ba5b3a40, linkangles);
  self.domflag.trigger enablelinkTo();
  self.domflag.trigger linkTo(var_8e758561227fe312, "tag_origin", var_d9023661ba5b3a40, linkangles);
  self.domflag.var_60cf788941c958e5 = spawn("script_model", var_92b32d702db115f1);
  self.domflag.var_60cf788941c958e5 linkTo(traincar.linked_model);

  foreach(player in level.players) {
    self.domflag disablescriptableplayeruse(player);
  }

  self.domflag thread domflag_watchtrigger();
  return traincar.var_b25418214626adee;
}

function function_839a57500b3790b4(traincar) {
  if(isDefined(traincar.var_b25418214626adee.origin) && isDefined(traincar.origin) && isDefined(traincar.angles)) {
    return (traincar.origin + rotatevector(traincar.var_b25418214626adee.origin, traincar.angles));
  }
}

function function_5d9d4913d5a2c4a7(traincar) {
  if(isDefined(traincar.var_b25418214626adee.angles) && isDefined(traincar.angles)) {
    return (traincar.angles + traincar.var_b25418214626adee.angles);
  }
}

function function_76472a1deb75b7bb(var_ca369031b554da2f, point, v_origin, var_2a21be5f74f73c3d) {
  if(getDvar(@ "hash_79bd989cf75e6e80", "<dev string:x188>") != "<dev string:x188>") {
    size = getDvar(@ "hash_79bd989cf75e6e80", "<dev string:x188>");

    switch (size) {
      case #"hash_5971965ed985a26c":
        point.spawnflags = 2;
        break;
      case #"hash_c71b112fe04823d6":
        point.spawnflags = 1;
        break;
      case #"hash_4bf33d595d8f4894":
      default:
        point.spawnflags = 4;
        break;
    }
  }

  payload = [#"teamselect", var_ca369031b554da2f.team];

  if(point.spawnflags & 2) {
    if(!isDefined(self.domflag)) {
      self.domflag = spawnscriptable(self.var_332f929de1894b2b.var_519ad982094d0798, v_origin, var_2a21be5f74f73c3d, undefined, payload);
    }

    return;
  }

  if(point.spawnflags & 1) {
    if(!isDefined(self.domflag)) {
      self.domflag = spawnscriptable(self.var_332f929de1894b2b.domscriptable, v_origin, var_2a21be5f74f73c3d, undefined, payload);
    }

    return;
  }

  if(point.spawnflags & 4) {
    if(!isDefined(self.domflag)) {
      self.domflag = spawnscriptable(self.var_332f929de1894b2b.var_e881d4bcdfe42bf0, v_origin, var_2a21be5f74f73c3d, undefined, payload);
    }
  }
}

function function_c75169201c854564() {
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  level endon(#"game_ended");

  while(true) {
    players = teams::getteamdata(self.activity_instance.team, "players");

    foreach(player in players) {
      if(distance(player.origin, self.origin) < self.radius) {
        function_bff21f4529905f83(self, player);
        return;
      }
    }

    waitframe();
  }
}

function domflag_watchtrigger() {
  level endon(#"game_ended");
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  childthread function_86a70a58623745fc();

  while(true) {
    self.trigger waittill(#"trigger", ent);

    if(ent vehicle::is_vehicle()) {
      occupants = vehicle_occupancy::function_b6077e40739ebc4b(ent);

      foreach(occupant in occupants) {
        if(isPlayer(occupant)) {
          function_97a824ee8e9624bb(occupant, occupant);
        }
      }

      continue;
    }

    if(isPlayer(ent)) {
      function_97a824ee8e9624bb(ent, ent);
      continue;
    }

    if(gameobjects::function_e17a356e69f57699(ent) && ent.owner) {
      function_97a824ee8e9624bb(ent.owner, ent);
    }
  }
}

function private function_86a70a58623745fc() {
  level endon(#"game_ended");
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");

  while(true) {
    foreach(grenade in getentitiesinradiusfrompartitiongrid(self.trigger.origin, self.radius, createentitytypemask(["etype_missile"]), undefined, self.activity_instance.team)) {
      self.trigger notify(#"trigger", grenade);
    }

    wait 1;
  }
}

function private function_97a824ee8e9624bb(player, entity) {
  if(!isDefined(self.var_64f8beac2aabdec5)) {
    self.var_64f8beac2aabdec5 = [];
  }

  if(!isDefined(self.var_64f8beac2aabdec5[player getentitynumber()])) {
    self.var_64f8beac2aabdec5[player getentitynumber()] = [];
  }

  if(!arraycontains(self.playersintrigger, player)) {
    self.playersintrigger[self.playersintrigger.size] = player;
  }

  if(!arraycontains(self.var_64f8beac2aabdec5[player getentitynumber()], entity)) {
    self.var_64f8beac2aabdec5[player getentitynumber()][self.var_64f8beac2aabdec5[player getentitynumber()].size] = entity;
    thread function_b171ab43f3af86a3(player, entity);
  }
}

function private function_4d69cb87a4b005ec(player, entity) {
  if(!player) {
    foreach(entitynumber in getarraykeys(self.var_64f8beac2aabdec5)) {
      if(!getentbynum(entitynumber)) {
        self.var_64f8beac2aabdec5[entitynumber] = undefined;
      }
    }

    self.playersintrigger = function_5713d46873b29625(self.playersintrigger);
    return;
  }

  if(!self.var_64f8beac2aabdec5[player getentitynumber()]) {
    return;
  }

  if(!arraycontains(self.var_64f8beac2aabdec5[player getentitynumber()], entity)) {
    return;
  }

  self.var_64f8beac2aabdec5[player getentitynumber()] = arrayremove(self.var_64f8beac2aabdec5[player getentitynumber()], entity);
  self.var_64f8beac2aabdec5[player getentitynumber()] = function_5713d46873b29625(self.var_64f8beac2aabdec5[player getentitynumber()]);

  if(self.var_64f8beac2aabdec5[player getentitynumber()].size == 0 && arraycontains(self.playersintrigger, player)) {
    self.playersintrigger = arrayremove(self.playersintrigger, player);
    self.playersintrigger = function_5713d46873b29625(self.playersintrigger);
    objicon = self.activity_instance.icon;

    if(isDefined(player) && isDefined(objicon) && self.activity_instance.team == player.team) {
      objidpoolmanager::objective_playermask_hidefrom(objicon, player);
      objidpoolmanager::function_beebd729a49b6cc3(player);
      objidpoolmanager::function_6ac40386d1cd0d9a(objicon, player);
    }
  }
}

function private function_b171ab43f3af86a3(player, entity) {
  level endon(#"game_ended");
  self.activity_instance endon(#"activity_ended");
  self.activity_instance endon(#"instance_destroyed");
  domradius = self.radius;
  domradiussq = domradius * domradius;

  while(isDefined(entity) && isDefined(self.trigger) && distancesquared(self.trigger.origin, entity.origin) < domradiussq) {
    if(isPlayer(entity)) {
      if(!isalive(entity)) {
        break;
      }
    } else if(gameobjects::function_e17a356e69f57699(entity)) {
      if(entity.var_57b273c971318b8f === 0 || entity.var_918f5731d316cbc) {
        break;
      }
    }

    waitframe();
  }

  function_4d69cb87a4b005ec(player, entity);
}

function function_4d792dbccddbda42(domflag, success) {
  level endon(#"game_ended");

  if(!isDefined(success)) {
    success = 0;
  }

  if(self.activity_instance.var_332f929de1894b2b.var_67535682825ef252) {
    function_283f4988a229c380();
  }

  if(success) {
    if(self.activity_instance.var_332f929de1894b2b.questdroploot) {
      var_f67995529827f79 = common_cache::function_73fc13f2febd3a2(self.activity_instance.var_332f929de1894b2b.var_131e1fc1047155f4);

      if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
        var_75edf5d39ca3eb70 = var_f67995529827f79.spawnlistname;
        spawncount = var_f67995529827f79.spawncount;
        spawnoptions = common_item::function_65c7b093a7001815(self.origin, self.angles);
        common_item::function_38cde6a6acb68ea6(var_75edf5d39ca3eb70, spawncount, spawnoptions);
      }
    }
  }

  wait self.activity_instance.var_332f929de1894b2b.var_23a84a7cab980335;
  domflag freescriptable();
}

function function_1dc8f4a527cfbfbf(domflag, objidnum) {
  level endon(#"game_ended");
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");

  while(true) {
    playersonteam = teams::getteamdata(self.team, "players");

    foreach(player in playersonteam) {
      if(!player player::isreallyalive()) {
        continue;
      }

      if(player br_public::isplayerinorgoingtogulag()) {
        continue;
      }

      if(isDefined(objidnum) && objidnum != -1) {
        objidpoolmanager::objective_playermask_addshowplayer(objidnum, player);
      }
    }

    foreach(player in domflag.playersintrigger) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.team == self.team) {
        objidpoolmanager::objective_playermask_hidefrom(objidnum, player);
      }
    }

    waitframe();
  }
}

function function_e0cf16a02cca49f8() {
  self endon(#"instance_destroyed");
  level endon(#"game_ended");

  while(self.securing && self.var_b25418214626adee.domflag.playersintrigger.size > 0) {
    var_486aee031e94754 = 0;

    foreach(player in self.var_b25418214626adee.domflag.playersintrigger) {
      if(player.team == self.team) {
        var_486aee031e94754++;
      }
    }

    if(var_486aee031e94754 > 0) {
      wait 5;
      continue;
    }

    break;
  }

  level thread br_public::brleaderdialogteam("mission_" + self.varianttag + "_time_expired", self.team, 1, 1, undefined, self.var_332f929de1894b2b.var_a3b0de4dd5ca30a7, undefined, 1);
  self.endstate = "Time";
  activity_instance_common::endactivity(self, 0);
}

function function_d51f9fbdc73f5704() {
  if(self.activity_instance.var_332f929de1894b2b.var_5e24bc775a2a8c7a) {
    self setscriptablepartstate("vfx_circle", "circle");
  }
}

function function_283f4988a229c380() {
  level endon(#"game_ended");
  self setscriptablepartstate("vfx_circle", "circle_end");

  if(self.activity_instance.var_332f929de1894b2b.var_5e24bc775a2a8c7a) {
    wait self.activity_instance.var_332f929de1894b2b.var_5e24bc775a2a8c7a;
  } else {
    wait 1;
  }

  self setscriptablepartstate("vfx_circle", "no_circle");
}

function function_70ef765b4625d0e8() {
  waitframe();

  foreach(domnode in level.var_43a3c8517b4ceea0) {
    thread debug_utility::drawline(domnode.origin, domnode.origin + (0, 0, 1200), 9999999, (1, 0, 1));
  }
}

# /