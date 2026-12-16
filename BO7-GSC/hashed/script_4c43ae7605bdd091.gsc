/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4c43ae7605bdd091.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_3953cae29477fdd4;
#using script_47cdea05edb781e1;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using script_53d999e26576a580;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_191d099ac4db2477;

function private autoexec __init__system__() {
  system::register(#"hash_bc39f357669ed2da", #"activity_common", &function_538033a540e63c70, undefined);
}

function private function_538033a540e63c70() {
  activity_common::registeractivitytype("BR_PUBLIC_EVENT_BOUNTY_ROYALE", &activity_type_init);
  br_publicevents::function_54d95495df246a2b(getxhashasset("BR_PUBLIC_EVENT_BOUNTY_ROYALE"), &function_323fab1b62a2d5d4);
}

function function_323fab1b62a2d5d4(eventinfo) {
  if(!flags::gameflagexists("bounty_royale_pe_init")) {
    flags::gameflaginit("bounty_royale_pe_init", 0);
  }

  eventinfo.waitfunc = &namespace_67655076fb34255e::waitfunc;
  eventinfo.postinitfunc = &namespace_67655076fb34255e::postinitfunc;
  eventinfo.canactivatefunc = &namespace_67655076fb34255e::canactivatefunc;
  eventinfo.deactivatefunc = &namespace_67655076fb34255e::function_c7a6338c6f315a82;
}

function activity_type_init() {
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_BOUNTY_ROYALE", 0, &activity_setup);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_BOUNTY_ROYALE", 1, &activity_begin);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_BOUNTY_ROYALE", 2, &activity_ended);
  activity_common::function_944074f3079c1d4e("BR_PUBLIC_EVENT_BOUNTY_ROYALE", 3, &function_d4acef179eb9f9b2);

  if(level.usegulag) {
    activity_common::function_2dd4f07fa5c3e911("BRPlayerRespawnedMoment", &onplayerrespawn, "BR_PUBLIC_EVENT_BOUNTY_ROYALE");
  }
}

function activity_setup() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  activity_instance.var_332f929de1894b2b = namespace_9085ae059032a84f::function_9129cd8075c85c09(self);
  level.var_533642d714767ad8 = 1;
  activity_instance.var_bbfe55644d1207a5 = 1;
  level.var_d7be75388b125a1c = 1;
  activity_instance_common::function_46135a69bddfec2c(activity_instance);
}

function activity_begin() {
  activity_instance = self;
  activity_instance endon(#"activity_ended");
  activity_instance endon(#"instance_destroyed");
  wait 1;
  var_7babff54f87e36c2 = namespace_67655076fb34255e::function_d5141fc12e321361();

  foreach(team in var_7babff54f87e36c2) {
    level thread br_public::brleaderdialogteam("bountyroyale_explanation", team, 1, undefined, undefined, "dx_br_brbr_");
  }

  utility::registersharedfunc(#"activity", #"hash_6cef4604e39b1588", &function_af03327c7a85cd73);
  setomnvar(o "ui_publicevent_contract_block", 1);

  if(self.var_332f929de1894b2b.cancelcontracts) {
    function_2c351b3426cd21fe();
  }

  wait 2.5;
  namespace_67655076fb34255e::function_6bf7ffc4bd6979fd();
  activity_instance function_e74b721c0ce273cc();
  activity_instance.var_bbfe55644d1207a5 = undefined;
  eventduration = function_a2743e8b4fa5854a();
  namespace_5c4d20478f7c27fb::function_f255dbc3d969ce02(eventduration, 15);
  activity_instance_common::endactivity(activity_instance, 1);
}

function activity_ended() {
  if(self.var_332f929de1894b2b.var_e1e24e7d51a42877) {
    foreach(activebounty in self.var_c6bffb23fde2c467) {
      activity_instance_common::endactivity(activebounty, 0);
    }
  }

  utility::clearsharedfunc(#"activity", #"hash_6cef4604e39b1588");
  setomnvar(o "ui_publicevent_contract_block", 0);
}

function function_d4acef179eb9f9b2() {
  activity_instance = self;
  activity_instance endon(#"instance_destroyed");

  if(isDefined(activity_instance.var_ed5d663c78f22b15)) {
    level thread br_analytics::function_ba7e47ee7f1974ec(self, activity_instance.var_ed5d663c78f22b15);
  }

  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);

  foreach(team in level.teamnamelist) {
    namespace_67655076fb34255e::function_6239e450a9a265b1(team, 0);
    namespace_67655076fb34255e::function_ebebc9c703462516(team, 0);
    namespace_67655076fb34255e::function_69639a51e4bc2a16(team, 0);
  }
}

function function_2c351b3426cd21fe() {
  foreach(activityinstance in level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec) {
    if(activity_instance_common::getactivitycategory(activityinstance) != "Contract") {
      continue;
    }

    if(namespace_9085ae059032a84f::function_9129cd8075c85c09(activityinstance).var_cdd39c252408e08f) {
      continue;
    }

    activity_instance_common::endactivity(activityinstance, self.var_332f929de1894b2b.var_97b2e0918d0b3777);
    var_ecab3fd043fa9cf6 = activityinstance.playerparticipants[0].team;
    level thread br_public::brleaderdialogteam("bountyroyale_explanation_override", var_ecab3fd043fa9cf6, 1, undefined, undefined, "dx_br_brbr_");
  }
}

function function_af03327c7a85cd73(player) {
  return false;
}

function onplayerrespawn(params) {
  player = params.player;

  if(!isDefined(player) || arraycontains(self.eventdata.var_20bfb65014b3e4a9, player.team)) {
    return;
  }

  newtarget = function_3f149e07705befef(player.team, undefined);

  if(isDefined(newtarget)) {
    function_56df1f1349b3ca77(player.team, newtarget);
    self.eventdata.var_20bfb65014b3e4a9 = arraycombineunique(self.eventdata.var_20bfb65014b3e4a9, [player.team]);
  }
}

function function_a2743e8b4fa5854a() {
  eventduration = self.var_332f929de1894b2b.duration;
  buffertime = 10;
  minduration = 30;

  if(level.br_circle.circleindex > -1) {
    var_63cd788ad27022c0 = int(floor(br_circle::function_f30ad5eda1a16d44()));
    eventduration = min(eventduration, var_63cd788ad27022c0 - buffertime);
  }

  eventduration = max(eventduration, minduration);
  return eventduration;
}

function function_e74b721c0ce273cc() {
  self.var_c6bffb23fde2c467 = [];
  var_394f06999db63731 = namespace_67655076fb34255e::function_d5141fc12e321361();

  if(var_394f06999db63731.size <= 1) {
    return;
  }

  function_729f5f17033279d0(var_394f06999db63731);
  var_b744bc1e119447fe = function_a13e3f055fc15f6f(var_394f06999db63731);

  foreach(team, target in var_b744bc1e119447fe) {
    function_56df1f1349b3ca77(team, target);
  }

  namespace_67655076fb34255e::function_24fe7227ec5a2165(var_b744bc1e119447fe);
}

function function_729f5f17033279d0(var_394f06999db63731) {
  self.eventdata = spawnStruct();
  self.eventdata.var_20bfb65014b3e4a9 = var_394f06999db63731;
  self.var_ed5d663c78f22b15 = [];

  foreach(team in var_394f06999db63731) {
    teamdata = spawnStruct();
    teamdata.failcount = 0;
    teamdata.successcount = 0;
    teamdata.var_c6f1846203a25427 = undefined;
    teamdata.var_6ff8379e9568d24f = [];
    self.var_ed5d663c78f22b15[team] = teamdata;
    namespace_67655076fb34255e::function_ebebc9c703462516(team, 0);
    namespace_67655076fb34255e::function_6239e450a9a265b1(team, 0);
    namespace_67655076fb34255e::function_69639a51e4bc2a16(team, 0);
  }
}

function function_56df1f1349b3ca77(team, target) {
  var_2d198e935b447c16 = activity_instance_common::function_9b387cb1af0d5b4b(self.var_332f929de1894b2b.var_dca91bbd8a7f48);
  var_2d198e935b447c16 namespace_2acee5c054dc328c::function_6a015dc94c111927(team, target.team, &oncontractend, self);
  self.var_c6bffb23fde2c467[self.var_c6bffb23fde2c467.size] = var_2d198e935b447c16;
  namespace_67655076fb34255e::function_6239e450a9a265b1(team, 1);
}

function oncontractend(contract, success, endstate) {
  var_2abfb4058956fce0 = self;
  level endon(#"game_ended");
  contract namespace_67655076fb34255e::function_f0148d15eece9a89(endstate);
  wait 2;
  var_2abfb4058956fce0.var_c6bffb23fde2c467 = arrayremove(var_2abfb4058956fce0.var_c6bffb23fde2c467, contract);
  namespace_67655076fb34255e::function_69639a51e4bc2a16(contract.targetteam, 0);
  namespace_67655076fb34255e::function_69639a51e4bc2a16(contract.team, 0);

  if(!namespace_5c4d20478f7c27fb::function_28ad214e28d6ee27("BR_PUBLIC_EVENT_BOUNTY_ROYALE")) {
    return;
  }

  var_898a627b92c23dc5 = var_2abfb4058956fce0.var_ed5d663c78f22b15[contract.team];
  var_57ee2d1096b1e3de = var_2abfb4058956fce0.var_ed5d663c78f22b15[contract.targetteam];
  var_57ee2d1096b1e3de.var_6ff8379e9568d24f = arrayremove(var_57ee2d1096b1e3de.var_6ff8379e9568d24f, contract.team);

  if(var_57ee2d1096b1e3de.var_6ff8379e9568d24f.size == 0) {
    var_57ee2d1096b1e3de.var_c6f1846203a25427 = undefined;
  }

  var_4f8445da3c85dd73 = endstate == "Win";
  var_83e12ee441109940 = endstate == "Vanished";

  if(var_4f8445da3c85dd73) {
    var_898a627b92c23dc5.successcount++;
    namespace_67655076fb34255e::function_ebebc9c703462516(contract.team, var_898a627b92c23dc5.successcount);
    level thread br_public::brleaderdialogteam("bountyroyale_success", contract.team, 1, undefined, undefined, "dx_br_brbr_");
  } else if(var_83e12ee441109940) {
    level thread br_public::brleaderdialogteam("bountyroyale_poached", contract.team, 1, undefined, undefined, "dx_br_brbr_");
  }

  if(var_4f8445da3c85dd73 || var_83e12ee441109940) {
    var_57ee2d1096b1e3de.failcount++;
  }

  if(self.var_332f929de1894b2b.var_2e9ed57c16a1c5bb || var_4f8445da3c85dd73 || var_83e12ee441109940) {
    if(namespace_67655076fb34255e::function_67888fe593cd2fb8(contract.team)) {
      return;
    }

    if(function_258c990454bff383()) {
      return;
    }

    var_11cbdccf3de622b3 = contract.targetteam;
    newtarget = function_3f149e07705befef(contract.team, var_11cbdccf3de622b3);

    if(isDefined(newtarget)) {
      function_56df1f1349b3ca77(contract.team, newtarget);
      return;
    }

    namespace_67655076fb34255e::function_6239e450a9a265b1(contract.hunterteam, 0);
    var_9eb2b1914b7f4a07 = self.eventdata.var_20bfb65014b3e4a9.size;
    assert(var_9eb2b1914b7f4a07 <= 1, "<dev string:x24>" + var_9eb2b1914b7f4a07 + "<dev string:x5a>" + contract.hunterteam + "<dev string:x6a>");
  }
}

function function_258c990454bff383() {
  return function_54888467536d085f() < 5;
}

function function_54888467536d085f() {
  var_68d5c64e3eb8bc82 = self.eventendtime - gettime();
  var_bc6f3a72ff14c05f = int(floor(var_68d5c64e3eb8bc82 / 1000));
  return var_bc6f3a72ff14c05f;
}

function function_1c482a1287b16a53(var_394f06999db63731) {
  var_b744bc1e119447fe = [];
  var_918795214b393bb3 = arrayrandomize(var_394f06999db63731);

  foreach(index, hunterteam in var_918795214b393bb3) {
    targetindex = index + 1;

    if(targetindex >= var_918795214b393bb3.size) {
      targetindex = 0;
    }

    targetteam = var_918795214b393bb3[targetindex];
    var_fc943dae65c4d7c2 = teams::getteamdata(targetteam, "alivePlayers");
    targetplayer = utility::array_random(var_fc943dae65c4d7c2);
    var_b744bc1e119447fe[hunterteam] = targetplayer;
  }

  return var_b744bc1e119447fe;
}

function function_3f149e07705befef(hunterteam, var_11cbdccf3de622b3) {
  switch (self.var_332f929de1894b2b.var_708abc1795dbaf45) {
    case 0:
      return function_67df3a14383c518e(hunterteam, var_11cbdccf3de622b3);
    case 1:
      return function_1581549226a41de3(hunterteam, undefined);
    case 2:
      return function_1581549226a41de3(hunterteam, var_11cbdccf3de622b3);
  }
}

function function_67df3a14383c518e(hunterteam, var_11cbdccf3de622b3) {
  var_402384e392946204 = function_1cc65394637560e6(hunterteam);
  var_8bd5778619ce39f5 = [];
  toremove = [];
  var_5abe01cd2aeca0df = self.var_332f929de1894b2b.var_34e492a810a098ef;
  var_af8a429facd717a4 = var_5abe01cd2aeca0df * var_5abe01cd2aeca0df;

  foreach(team in self.eventdata.var_20bfb65014b3e4a9) {
    if(team == hunterteam) {
      continue;
    }

    if(team == var_11cbdccf3de622b3 && self.eventdata.var_20bfb65014b3e4a9.size > 2) {
      continue;
    }

    if(namespace_67655076fb34255e::function_67888fe593cd2fb8(team)) {
      toremove[toremove.size] = team;
      continue;
    }

    teamdata = self.var_ed5d663c78f22b15[team];

    if(teamdata.var_6ff8379e9568d24f.size >= self.var_332f929de1894b2b.maxhunters) {
      continue;
    }

    squaddata = spawnStruct();
    squaddata.team = team;
    squaddata.center = function_1cc65394637560e6(team);
    squaddata.distsquared = distancesquared(var_402384e392946204, squaddata.center);
    var_806f86d5b65f1e06 = int(floor(squaddata.distsquared / var_af8a429facd717a4));
    squaddata.score = teamdata.successcount - teamdata.failcount;
    squaddata.score -= var_806f86d5b65f1e06;
    var_8bd5778619ce39f5[var_8bd5778619ce39f5.size] = squaddata;
  }

  self.eventdata.var_20bfb65014b3e4a9 = arrayremove(self.eventdata.var_20bfb65014b3e4a9, toremove);
  bestteam = undefined;

  foreach(squadteam in var_8bd5778619ce39f5) {
    if(!isDefined(bestteam) || bestteam.score < squadteam.score) {
      bestteam = squadteam;
    }
  }

  targetteam = bestteam.team;
  target = namespace_67655076fb34255e::determinetargetplayer(targetteam);
  return target;
}

function function_1581549226a41de3(hunterteam, var_11cbdccf3de622b3) {
  var_402384e392946204 = function_1cc65394637560e6(hunterteam);
  toremove = [];
  closestplayer = undefined;
  var_350b991bbbed45c7 = 2147483647;

  foreach(team in self.eventdata.var_20bfb65014b3e4a9) {
    if(team == hunterteam) {
      continue;
    }

    if(team == var_11cbdccf3de622b3 && self.eventdata.var_20bfb65014b3e4a9.size > 2) {
      continue;
    }

    if(namespace_67655076fb34255e::function_67888fe593cd2fb8(team)) {
      toremove[toremove.size] = team;
      continue;
    }

    var_57ee2d1096b1e3de = self.var_ed5d663c78f22b15[team];
    players = [];

    if(isDefined(var_57ee2d1096b1e3de.var_c6f1846203a25427)) {
      players[players.size] = var_57ee2d1096b1e3de.var_c6f1846203a25427;
    } else {
      players = teams::getteamdata(team, "alivePlayers");
    }

    foreach(player in players) {
      distsquared = distancesquared(var_402384e392946204, player.origin);

      if(distsquared < var_350b991bbbed45c7) {
        var_350b991bbbed45c7 = distsquared;
        closestplayer = player;
      }
    }
  }

  self.eventdata.var_20bfb65014b3e4a9 = arrayremove(self.eventdata.var_20bfb65014b3e4a9, toremove);
  return closestplayer;
}

function function_a13e3f055fc15f6f(var_394f06999db63731) {
  var_ff594a8729b9217c = function_30950d7c95ca3d71(var_394f06999db63731);
  var_b744bc1e119447fe = [];

  foreach(cluster in var_ff594a8729b9217c) {
    var_4fbfc74722b003c5 = function_1c482a1287b16a53(cluster.teams);
    var_b744bc1e119447fe = function_c6c06162c8e6ae75(var_b744bc1e119447fe, var_4fbfc74722b003c5);
  }

  return var_b744bc1e119447fe;
}

function function_30950d7c95ca3d71(var_394f06999db63731) {
  clusters = [];
  var_17b463cc2985bf5d = [];
  var_5ed4dcc36c53c99d = [];
  var_5f69c9472f715a26 = [];
  var_a257cd69bf9eefff = 0;
  clusterradius = namespace_9085ae059032a84f::function_9129cd8075c85c09(self).clusterradius;
  var_47fa9964336aa8f4 = 2 * namespace_9085ae059032a84f::function_9129cd8075c85c09(self).clusterradius;
  var_97aadf24d0d174ea = namespace_9085ae059032a84f::function_9129cd8075c85c09(self).var_97aadf24d0d174ea;

  foreach(team in var_394f06999db63731) {
    var_7b40aa1ddfcdbc2c = function_1cc65394637560e6(team);
    var_5f69c9472f715a26[team] = var_7b40aa1ddfcdbc2c;
    var_9d77e543b3143cab = int(floor(var_7b40aa1ddfcdbc2c[0] / var_47fa9964336aa8f4));
    var_e8991b7655b2946e = int(floor(var_7b40aa1ddfcdbc2c[1] / var_47fa9964336aa8f4));

    if(!isDefined(var_17b463cc2985bf5d[var_9d77e543b3143cab])) {
      var_17b463cc2985bf5d[var_9d77e543b3143cab] = [];
    }

    if(!isDefined(var_17b463cc2985bf5d[var_9d77e543b3143cab][var_e8991b7655b2946e])) {
      cluster = spawnStruct();
      cluster.teams = [team];
      cluster.centroid = var_7b40aa1ddfcdbc2c;
      var_17b463cc2985bf5d[var_9d77e543b3143cab][var_e8991b7655b2946e] = cluster;
      clusters[clusters.size] = cluster;
      continue;
    }

    cluster = var_17b463cc2985bf5d[var_9d77e543b3143cab][var_e8991b7655b2946e];
    cluster.teams[cluster.teams.size] = team;
    cluster.centroid += (var_7b40aa1ddfcdbc2c - cluster.centroid) / cluster.teams.size;
    var_5ed4dcc36c53c99d[var_5ed4dcc36c53c99d.size] = cluster;
  }

  var_116ce816a835f516 = arrayremove(clusters, var_5ed4dcc36c53c99d);
  var_42c0da0bfc79e2b1 = var_116ce816a835f516.size;

  thread function_9ad4df4a4a38498b(var_116ce816a835f516, var_5f69c9472f715a26, 1);

  result = function_55a0c540d7b39dd4(clusters, var_116ce816a835f516, var_5f69c9472f715a26, clusterradius);

  if(result.var_116ce816a835f516.size > 0 && var_97aadf24d0d174ea > 0) {
    maxradius = clusterradius * var_97aadf24d0d174ea;
    result = function_55a0c540d7b39dd4(result.clusters, result.var_116ce816a835f516, var_5f69c9472f715a26, maxradius);
  }

  if(result.var_116ce816a835f516.size == 1) {
    result = function_55a0c540d7b39dd4(result.clusters, result.var_116ce816a835f516, var_5f69c9472f715a26, clusterradius);
  }

  clusters = result.clusters;
  var_116ce816a835f516 = result.var_116ce816a835f516;

  if(var_116ce816a835f516.size > 0) {
    cluster = spawnStruct();
    cluster.teams = [];
    cluster.centroid = (0, 0, 0);
    var_a257cd69bf9eefff = 1;

    foreach(var_28d19792004c7ce1 in var_116ce816a835f516) {
      cluster.teams[cluster.teams.size] = var_28d19792004c7ce1.teams[0];
      cluster.centroid += (var_28d19792004c7ce1.centroid - cluster.centroid) / cluster.teams.size;
      clusters = arrayremove(clusters, var_28d19792004c7ce1);
    }

    clusters[clusters.size] = cluster;
  }

  var_d2b183323b1c64fe = [];
  teamcount = 0;

  foreach(cluster in clusters) {
    assert(cluster.teams.size > 1, "<dev string:x6c>");

    foreach(team in cluster.teams) {
      teamcount++;

      if(!isDefined(var_d2b183323b1c64fe[team])) {
        var_d2b183323b1c64fe[team] = 1;
        continue;
      }

      assertmsg("<dev string:x9c>" + team + "<dev string:xa2>");
    }
  }

  assert(teamcount == var_394f06999db63731.size, "<dev string:xc8>");
  thread function_9ad4df4a4a38498b(clusters, var_5f69c9472f715a26);

  function_8f4cdeb5dcf501d1(clusters, var_42c0da0bfc79e2b1, var_a257cd69bf9eefff);
  return clusters;
}

function function_55a0c540d7b39dd4(clusters, var_116ce816a835f516, var_5f69c9472f715a26, maxdistance) {
  toremove = [];
  var_1ab3474a7c6d13eb = maxdistance * maxdistance;

  foreach(var_28d19792004c7ce1 in var_116ce816a835f516) {
    if(!function_b249dc8d64ad59fd(var_28d19792004c7ce1)) {
      continue;
    }

    var_78e2c86c6ea98bc6 = function_c4b9c163757a1b16(var_28d19792004c7ce1, clusters);
    var_3b6f9f2795ad440 = var_28d19792004c7ce1.teams[0];
    var_1fda01e66a20ba90 = 0;
    var_c0605ab1f710e556 = var_116ce816a835f516.size - toremove.size;

    if(var_c0605ab1f710e556 == 1) {
      var_1fda01e66a20ba90 = 1;
    } else {
      var_a90a9ca8d29d1331 = var_5f69c9472f715a26[var_3b6f9f2795ad440];
      var_b70547d613d62a8b = var_78e2c86c6ea98bc6.centroid;
      var_1fda01e66a20ba90 = distance2dsquared(var_b70547d613d62a8b, var_a90a9ca8d29d1331) < var_1ab3474a7c6d13eb;
    }

    if(var_1fda01e66a20ba90) {
      var_78e2c86c6ea98bc6.centroid += (var_28d19792004c7ce1.centroid - var_78e2c86c6ea98bc6.centroid) / var_78e2c86c6ea98bc6.teams.size;

      if(function_b249dc8d64ad59fd(var_78e2c86c6ea98bc6)) {
        toremove[toremove.size] = var_78e2c86c6ea98bc6;
      }

      var_78e2c86c6ea98bc6.teams[var_78e2c86c6ea98bc6.teams.size] = var_3b6f9f2795ad440;
      toremove[toremove.size] = var_28d19792004c7ce1;
      clusters = arrayremove(clusters, var_28d19792004c7ce1);
    }
  }

  var_116ce816a835f516 = arrayremove(var_116ce816a835f516, toremove);
  result = spawnStruct();
  result.clusters = clusters;
  result.var_116ce816a835f516 = var_116ce816a835f516;
  return result;
}

function function_b249dc8d64ad59fd(cluster) {
  return cluster.teams.size == 1;
}

function function_c4b9c163757a1b16(cluster, clusters) {
  var_6fe28be7a07b5cb5 = undefined;
  var_d809a0d4ba10a1f6 = undefined;

  foreach(var_4b092625ccd7eecf in clusters) {
    if(var_4b092625ccd7eecf == cluster) {
      continue;
    }

    dist = distance2dsquared(cluster.centroid, var_4b092625ccd7eecf.centroid);

    if(!isDefined(var_d809a0d4ba10a1f6) || dist < var_d809a0d4ba10a1f6) {
      var_d809a0d4ba10a1f6 = dist;
      var_6fe28be7a07b5cb5 = var_4b092625ccd7eecf;
    }
  }

  return var_6fe28be7a07b5cb5;
}

function function_1cc65394637560e6(team) {
  var_d4d9c3e347bb10ca = (0, 0, 0);
  teamsize = 0;

  foreach(player in teams::getteamdata(team, "players")) {
    if(!player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
      var_d4d9c3e347bb10ca += player.origin;
      teamsize++;
    }
  }

  if(teamsize > 0) {
    var_d4d9c3e347bb10ca /= teamsize;
  }

  return var_d4d9c3e347bb10ca;
}

function function_8f4cdeb5dcf501d1(clusters, var_42c0da0bfc79e2b1, var_7abadce195fc4305) {
  if(getdvarint(@ "hash_e36b1d2f6f9475cd", 0) == 0) {
    return;
  }

  stats = function_55238f73137ad387(clusters, var_42c0da0bfc79e2b1, var_7abadce195fc4305);
  function_988dc73bb8f948ea(stats);
}

function function_55238f73137ad387(clusters, var_42c0da0bfc79e2b1, var_7abadce195fc4305) {
  stats = spawnStruct();
  stats.var_dee9bcd5a156c718 = clusters.size;
  stats.var_c977fb4fd957cbe9 = 0;

  if(var_7abadce195fc4305) {
    var_54ffc621f5d47f34 = clusters[clusters.size - 1];
    stats.var_c977fb4fd957cbe9 = var_54ffc621f5d47f34.teams.size;
  }

  stats.var_4dc2769dfe116232 = var_42c0da0bfc79e2b1 - stats.var_c977fb4fd957cbe9;
  var_d8ee20a6bce613f9 = [];

  foreach(cluster in clusters) {
    var_d8ee20a6bce613f9[var_d8ee20a6bce613f9.size] = cluster.teams.size;
  }

  stats.var_9828b4fd72cadf5e = arraysort(var_d8ee20a6bce613f9);
  stats.var_24b03242f9dc9208 = utility::array_average(stats.var_9828b4fd72cadf5e);
  var_cd3cf2cf3b927430 = int(floor(stats.var_9828b4fd72cadf5e.size / 2));

  if(stats.var_9828b4fd72cadf5e.size % 2 != 0) {
    stats.var_f14c41a9e27f048d = stats.var_9828b4fd72cadf5e[var_cd3cf2cf3b927430];
  } else {
    var_4f7cc90ae3a68c0 = stats.var_9828b4fd72cadf5e[var_cd3cf2cf3b927430] + stats.var_9828b4fd72cadf5e[var_cd3cf2cf3b927430 - 1];
    stats.var_f14c41a9e27f048d = var_4f7cc90ae3a68c0 / 2;
  }

  return stats;
}

function function_988dc73bb8f948ea(stats) {
  logstring("-----------------------------------------------------");
  logstring("Public Event Bounty Royale - Clustering Statistics :");
  logstring("-----------------------------------------------------");
  logstring("Isolated Squads Remaining: " + stats.var_c977fb4fd957cbe9);
  logstring("Isolated Squads Merged with nearby Clusters: " + stats.var_4dc2769dfe116232);
  logstring("---------------------");
  arraystr = "[ ";
  index = 0;

  foreach(size in stats.var_9828b4fd72cadf5e) {
    arraystr += size;

    if(index == stats.var_9828b4fd72cadf5e.size - 1) {
      arraystr += " ]";
    } else {
      arraystr += ", ";
    }

    index++;
  }

  logstring("Cluster sizes: " + arraystr);
  logstring("MedianCluster Size: " + stats.var_f14c41a9e27f048d);
  logstring("Average Cluster Size: " + stats.var_24b03242f9dc9208);
  logstring("-----------------------------------------------------");
}

function function_c82275f556df96a9(position) {
  if(getdvarint(@ "hash_abd886dfdd042260", 0) == 0) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_756854de15d4d994");
  radius = self.clusterradius;
  height = (0, 0, 2);
  yellow = (1, 1, 0);
  red = (1, 0, 0);

  while(true) {
    waitframe();
    cylinder(position - height, position + height, radius, yellow, 1, 1);
    sphere(position, 50, red, 0, 1);
  }
}

function function_9ad4df4a4a38498b(clusters, var_5f69c9472f715a26, var_7d5faccbec298845) {
  if(getdvarint(@ "hash_abd886dfdd042260", 0) == 0) {
    return;
  }

  if(var_7d5faccbec298845) {
    level notify(#"hash_756854de15d4d994");
  }

  level endon(#"game_ended");
  level endon(#"hash_756854de15d4d994");
  radius = namespace_9085ae059032a84f::function_9129cd8075c85c09(self).clusterradius;
  height = (0, 0, 1);
  orange = (1, 0.7, 0);
  red = (1, 0, 0);
  cyan = (0, 1, 1);

  while(true) {
    foreach(cluster in clusters) {
      position = cluster.centroid;

      if(cluster.teams.size == 1) {
        sphere(position, 100, cyan, 0, 1);
        continue;
      } else {
        sphere(position, 100, orange, 0, 1);
        cylinder(position, position + height, radius, orange, 0, 1);
      }

      foreach(team in cluster.teams) {
        var_a90a9ca8d29d1331 = var_5f69c9472f715a26[team];
        sphere(var_a90a9ca8d29d1331, 50, red, 0, 1);
        line(position, var_a90a9ca8d29d1331, red);
      }
    }

    waitframe();
  }
}

# /