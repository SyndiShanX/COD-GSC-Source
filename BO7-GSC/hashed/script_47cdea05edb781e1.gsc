/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_47cdea05edb781e1.gsc
**********************************************/

#using scripts\mp\br\gametypes\br_dev.gsc;
#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_assassination_quest.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\mp\br\gametypes\br_analytics.gsc;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\omnvar_utility;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_67655076fb34255e;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"bountyroyale", &init);
}

function init(eventinfo) {
  if(getdvarint(@ "hash_48dc580a67359380", 1) == 0) {
    return;
  }

  if(!flags::gameflagexists("bounty_royale_pe_init")) {
    flags::gameflaginit("bounty_royale_pe_init", 0);
  }

  eventinfo.activatefunc = &activatefunc;
  eventinfo.waitfunc = &waitfunc;
  eventinfo.postinitfunc = &postinitfunc;
  eventinfo.canactivatefunc = &canactivatefunc;
  eventinfo.deactivatefunc = &function_c7a6338c6f315a82;
}

function postinitfunc() {
  level.var_fdca07a6f0bda1df = spawnStruct();
  level.var_fdca07a6f0bda1df.var_708abc1795dbaf45 = getdvarint(@ "hash_ea78293276e6f5fc", 1);
  level.var_fdca07a6f0bda1df.minstarttime = getdvarfloat(@ "hash_e8ff82f5f9cd0948", 60);
  level.var_fdca07a6f0bda1df.maxstarttime = getdvarfloat(@ "hash_e92378f5f9f56e02", 565);
  level.var_fdca07a6f0bda1df.eventduration = getdvarint(@ "hash_b99ed95bc7f4bc06", 300);
  level.var_fdca07a6f0bda1df.var_f9024a8657e03201 = getdvarint(@ "hash_5a4f4fdd537647b6", 1) > 0;
  level.var_fdca07a6f0bda1df.cancelcontracts = getdvarint(@ "hash_48dc580a67359380", 1) > 0;
  level.var_fdca07a6f0bda1df.clusterradius = getdvarint(@ "hash_ae171a9fd67fa527", 2500);
  level.var_fdca07a6f0bda1df.var_97aadf24d0d174ea = getdvarfloat(@ "hash_34fa0ec154827123", 1.5);
  level.var_fdca07a6f0bda1df.var_3b8c5cc14b8c6195 = getdvarint(@ "hash_d0cf244a05155e7d", 1) > 0;
  level.var_fdca07a6f0bda1df.var_34e492a810a098ef = getdvarint(@ "hash_33acb5858593173", 4000);
  level.var_fdca07a6f0bda1df.maxhunters = getdvarint(@ "hash_df967a98af61e5cc", 3);
  function_5f0da89a4cb8c6cc();
  flags::gameflagset("bounty_royale_pe_init");

  level thread debuginit();
}

function function_5f0da89a4cb8c6cc() {
  game["dialog"]["bountyroyale_announcement"] = "brsc_wzan_brnm";
  game["dialog"]["bountyroyale_explanation"] = "brsc_wzan_brbs";
  game["dialog"]["bountyroyale_explanation_override"] = "brsc_wzan_brov";
  game["dialog"]["bountyroyale_explanation_cq_exception"] = "brsc_wzan_brbc";
  game["dialog"]["bountyroyale_poached"] = "brsc_wzan_brpo";
  game["dialog"]["bountyroyale_success"] = "brsc_wzan_brsu";
  game["dialog"]["bountyroyale_new_target"] = "brsc_wzan_brnt";
  game["dialog"]["bountyroyale_end"] = "brsc_wzan_bren";
  utility::registersharedfunc(#"hash_b785b23270c2b6e4", #"hash_c0d906c57803d43d", &function_8afee712736da8e);
}

function function_8afee712736da8e(targetteam, hunterteam) {
  if(!level.var_fdca07a6f0bda1df.var_bbfe55644d1207a5) {
    level thread br_public::brleaderdialogteam("bountyroyale_new_target", hunterteam, 1, 2, undefined, "dx_br_brbr_");
    level thread br_public::brleaderdialogteam("mission_ass_hunted", targetteam, 1, 2, undefined, "dx_br_brbr_");
  }
}

function waitfunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  eventstarttime = calculateeventstarttime();
  wait eventstarttime;
}

function calculateeventstarttime() {
  if(level.var_fdca07a6f0bda1df.maxstarttime > level.var_fdca07a6f0bda1df.minstarttime) {
    return randomfloatrange(level.var_fdca07a6f0bda1df.minstarttime, level.var_fdca07a6f0bda1df.maxstarttime);
  }

  return level.var_fdca07a6f0bda1df.minstarttime;
}

function function_a2743e8b4fa5854a() {
  eventduration = level.var_fdca07a6f0bda1df.eventduration;
  buffertime = 10;
  minduration = 30;

  if(level.br_circle.circleindex > -1) {
    var_63cd788ad27022c0 = int(floor(br_circle::function_f30ad5eda1a16d44()));
    eventduration = min(eventduration, var_63cd788ad27022c0 - buffertime);
  }

  eventduration = max(eventduration, minduration);
  return eventduration;
}

function activatefunc() {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  br_publicevents::showsplashtoall("br_pe_bountyroyale_start", "splash_list_br_pe_bountyroyale");
  level thread br_public::brleaderdialog("bountyroyale_announcement", 1, undefined, undefined, undefined, undefined, "dx_br_brbr_");
  level.var_533642d714767ad8 = 1;
  level.var_fdca07a6f0bda1df.var_bbfe55644d1207a5 = 1;
  level.var_5d3629920ead169e.var_f21b95e41e7b314d = 1;
  level.var_5d3629920ead169e.var_10a29b751ad7ff7c = 1;
  level.var_d7be75388b125a1c = 1;

  if(level.usegulag) {
    level callback::add(#"br_player_respawn", &onplayerrespawn);
  }

  function_191eec4f2a4f8af2(function_d5141fc12e321361());
  wait 1;
  var_7babff54f87e36c2 = function_d5141fc12e321361();

  foreach(team in var_7babff54f87e36c2) {
    level thread br_public::brleaderdialogteam("bountyroyale_explanation", team, 1, undefined, undefined, "dx_br_brbr_");
  }

  if(level.var_fdca07a6f0bda1df.cancelcontracts) {
    function_2c351b3426cd21fe();
  }

  wait 2.5;
  function_6bf7ffc4bd6979fd();
  eventduration = function_a2743e8b4fa5854a();
  level.var_fdca07a6f0bda1df.eventendtime = gettime() + eventduration * 1000;
  level thread starttimer(eventduration, level.var_fdca07a6f0bda1df.eventendtime);
  function_e74b721c0ce273cc();
  level.var_fdca07a6f0bda1df.var_bbfe55644d1207a5 = undefined;
  wait eventduration;
  level thread br_public::brleaderdialog("bountyroyale_end", 1, undefined, undefined, undefined, undefined, "dx_br_brbr_");
  br_publicevents::function_a1af4e372c2ecc3(%"bountyroyale");
}

function function_2c351b3426cd21fe() {
  foreach(team, contract in level.contractmanager.var_ec04bf3a584cbd90) {
    if(function_d85e61aea54e4717(contract)) {
      level thread br_public::brleaderdialogteam("bountyroyale_explanation_cq_exception", team, 1, undefined, undefined, "dx_br_brbr_");
      continue;
    }

    var_caf044c7e33cbea7 = 0;

    if(level.var_fdca07a6f0bda1df.var_3b8c5cc14b8c6195) {
      contractref = contract.type.ref;

      if(contractref == "assassination" || contractref == "master_assassination") {
        contract.var_1159c077feaa407c = 1;
      }

      var_caf044c7e33cbea7 = br_contract_manager::function_7864d8f2e3f3454b(contract, contract.var_fe0156f1cf4e5f41, team);
    }

    if(!var_caf044c7e33cbea7) {
      contract br_contract_manager::function_ceff83833201750e(team);

      if(level.var_fdca07a6f0bda1df.var_f9024a8657e03201) {
        rewards = br_contract_manager::function_83f627106ef43736("bounty_royale_cancel_compensation", undefined, team, contract.var_fe0156f1cf4e5f41);
      }
    }

    level thread br_public::brleaderdialogteam("bountyroyale_explanation_override", team, 1, undefined, undefined, "dx_br_brbr_");
  }
}

function onplayerrespawn(params) {
  player = params.player;

  if(!isDefined(player) || arraycontains(level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9, player.team)) {
    return;
  }

  newtarget = function_3f149e07705befef(player.team, undefined);

  if(isDefined(newtarget)) {
    function_56df1f1349b3ca77(player.team, newtarget);
    level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9 = arraycombineunique(level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9, [player.team]);
  }
}

function function_191eec4f2a4f8af2(targetteams) {
  if(!isDefined(level.var_fdca07a6f0bda1df.var_89a3cec8aa47a9f6)) {
    level.var_fdca07a6f0bda1df.var_89a3cec8aa47a9f6 = [];
  }

  foreach(team in targetteams) {
    level.var_fdca07a6f0bda1df.var_89a3cec8aa47a9f6[team] = br_contract_manager::function_af264a228f8c4b11(team);
    br_contract_manager::function_27236a33ea7d5ad9(team, 1);
  }
}

function function_6bf7ffc4bd6979fd() {
  if(!isDefined(level.var_fdca07a6f0bda1df.var_89a3cec8aa47a9f6)) {
    return;
  }

  foreach(team, shouldforce in level.var_fdca07a6f0bda1df.var_89a3cec8aa47a9f6) {
    br_contract_manager::function_27236a33ea7d5ad9(team, shouldforce);
  }

  level.var_fdca07a6f0bda1df.var_89a3cec8aa47a9f6 = [];
}

function function_d85e61aea54e4717(contract) {
  return istrue(contract.iselite);
}

function function_e74b721c0ce273cc() {
  var_394f06999db63731 = function_d5141fc12e321361();

  if(var_394f06999db63731.size <= 1) {
    return;
  }

  function_729f5f17033279d0(var_394f06999db63731);
  var_b744bc1e119447fe = function_a13e3f055fc15f6f(var_394f06999db63731);

  foreach(team, target in var_b744bc1e119447fe) {
    function_56df1f1349b3ca77(team, target);
  }

  function_24fe7227ec5a2165(var_b744bc1e119447fe);
}

function function_729f5f17033279d0(var_394f06999db63731) {
  level.var_fdca07a6f0bda1df.eventdata = spawnStruct();
  level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9 = var_394f06999db63731;
  level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15 = [];

  foreach(team in var_394f06999db63731) {
    teamdata = spawnStruct();
    teamdata.failcount = 0;
    teamdata.successcount = 0;
    teamdata.var_c6f1846203a25427 = undefined;
    teamdata.var_6ff8379e9568d24f = [];
    level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[team] = teamdata;
    function_ebebc9c703462516(team, 0);
    function_6239e450a9a265b1(team, 0);
    function_69639a51e4bc2a16(team, 0);
  }
}

function function_56df1f1349b3ca77(team, target) {
  [player] = teams::getteamdata(team, "players");
  contractdata = level.contractmanager.var_ab95e990a9975df8["assassination"];
  var_3bf1591b25c79304 = spawnStruct();
  var_3bf1591b25c79304.targetteam = target.team;
  var_3bf1591b25c79304.targetplayer = target;
  var_3bf1591b25c79304.time = function_54888467536d085f();
  instance = spawnStruct();
  instance.task = spawnStruct();
  instance.task.type = contractdata;
  instance.task.var_3bf1591b25c79304 = var_3bf1591b25c79304;
  instance.task.var_95bc436713519563 = ["br_assassination_timer_expire_hunters_lose"];
  instance.task.var_6671f943688540cb = 1;
  instance.task.var_8694b8091d3d20ae = 1;
  instance.task.var_efa81f3d9b78d1d9 = &oncontractend;
  instance.task br_contract_manager::function_3d62ad47bb990e95(player);
  instance.task thread[[contractdata.funcs["onTeamAssigned"]]]();
  var_57ee2d1096b1e3de = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[target.team];
  var_57ee2d1096b1e3de.var_c6f1846203a25427 = target;
  var_57ee2d1096b1e3de.var_6ff8379e9568d24f = arraycombineunique(var_57ee2d1096b1e3de.var_6ff8379e9568d24f, [team]);
  function_6239e450a9a265b1(team, 1);
}

function function_d5141fc12e321361() {
  var_394f06999db63731 = [];

  foreach(team in level.teamnamelist) {
    if(br_contract_manager::function_9cb0572c407b9880(team)) {
      continue;
    }

    if(function_67888fe593cd2fb8(team)) {
      continue;
    }

    var_394f06999db63731[var_394f06999db63731.size] = team;
  }

  return var_394f06999db63731;
}

function function_67888fe593cd2fb8(team) {
  alivecount = teams::getteamdata(team, "aliveCount");

  if(alivecount == 0) {
    return true;
  }

  foreach(player in teams::getteamdata(team, "players")) {
    if(!player br_public::isplayerinorgoingtogulag() && player::isreallyalive(player)) {
      return false;
    }
  }

  return true;
}

function function_54888467536d085f() {
  var_68d5c64e3eb8bc82 = level.var_fdca07a6f0bda1df.eventendtime - gettime();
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

function oncontractend(success, endstate) {
  level endon(#"game_ended");

  if(function_258c990454bff383() || !br_publicevents::ispubliceventoftypeactive(%"bountyroyale")) {
    function_a10a2b54e909d4b6();
  } else {
    br_contract_manager::function_27236a33ea7d5ad9(self.hunterteam, 1);
  }

  function_f0148d15eece9a89(endstate);
  wait 2;
  br_contract_manager::function_27236a33ea7d5ad9(self.hunterteam, 0);
  function_69639a51e4bc2a16(self.targetteam, 0);
  function_69639a51e4bc2a16(self.hunterteam, 0);
  function_3e38429afbddb5c5();

  if(!br_publicevents::ispubliceventoftypeactive(%"bountyroyale")) {
    return;
  }

  var_898a627b92c23dc5 = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[self.hunterteam];
  var_57ee2d1096b1e3de = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[self.targetteam];
  var_57ee2d1096b1e3de.var_6ff8379e9568d24f = arrayremove(var_57ee2d1096b1e3de.var_6ff8379e9568d24f, self.hunterteam);

  if(var_57ee2d1096b1e3de.var_6ff8379e9568d24f.size == 0) {
    var_57ee2d1096b1e3de.var_c6f1846203a25427 = undefined;
    function_a10a2b54e909d4b6();
  }

  var_4f8445da3c85dd73 = endstate == "Win";
  var_83e12ee441109940 = endstate == "Vanished";

  if(var_4f8445da3c85dd73) {
    var_898a627b92c23dc5.successcount++;
    function_ebebc9c703462516(self.hunterteam, var_898a627b92c23dc5.successcount);
    level thread br_public::brleaderdialogteam("bountyroyale_success", self.hunterteam, 1, undefined, undefined, "dx_br_brbr_");
  } else if(var_83e12ee441109940) {
    level thread br_public::brleaderdialogteam("bountyroyale_poached", self.hunterteam, 1, undefined, undefined, "dx_br_brbr_");
  }

  if(var_4f8445da3c85dd73 || var_83e12ee441109940) {
    var_57ee2d1096b1e3de.failcount++;

    if(function_67888fe593cd2fb8(self.hunterteam)) {
      return;
    }

    if(function_258c990454bff383()) {
      return;
    }

    var_11cbdccf3de622b3 = self.targetteam;
    newtarget = function_3f149e07705befef(self.hunterteam, var_11cbdccf3de622b3);

    if(isDefined(newtarget)) {
      function_56df1f1349b3ca77(self.hunterteam, newtarget);
      return;
    }

    function_6239e450a9a265b1(self.hunterteam, 0);
    var_9eb2b1914b7f4a07 = level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9.size;
    assert(var_9eb2b1914b7f4a07 <= 1, "<dev string:x24>" + var_9eb2b1914b7f4a07 + "<dev string:x5a>" + self.hunterteam + "<dev string:x6a>");
  }
}

function function_f0148d15eece9a89(endstate) {
  switch (endstate) {
    case #"hash_602a0e6cc25d3c99":
      function_69639a51e4bc2a16(self.hunterteam, 1);
      function_69639a51e4bc2a16(self.targetteam, 4);
      break;
    case #"hash_3b5e333b846150b0":
      function_69639a51e4bc2a16(self.targetteam, 3);
      break;
    case #"hash_71c7bd3c3fd26bb":
      function_69639a51e4bc2a16(self.hunterteam, 2);
      function_69639a51e4bc2a16(self.targetteam, 4);
      break;
    default:
      break;
  }
}

function function_258c990454bff383() {
  return function_54888467536d085f() < 5;
}

function function_3e38429afbddb5c5() {
  foreach(player in teams::getteamdata(self.hunterteam, "players")) {
    if(!isDefined(player)) {
      continue;
    }

    player br_assassination_quest::hideassassinationhud(self);
  }

  game_utility::questcircle_delete();
}

function function_a10a2b54e909d4b6() {
  foreach(player in teams::getteamdata(self.targetteam, "players")) {
    if(!isDefined(player)) {
      continue;
    }

    player br_assassination_quest::hideassassinationtargethud();
  }
}

function function_3f149e07705befef(hunterteam, var_11cbdccf3de622b3) {
  switch (level.var_fdca07a6f0bda1df.var_708abc1795dbaf45) {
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
  var_5abe01cd2aeca0df = level.var_fdca07a6f0bda1df.var_34e492a810a098ef;
  var_af8a429facd717a4 = var_5abe01cd2aeca0df * var_5abe01cd2aeca0df;

  foreach(team in level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9) {
    if(team == hunterteam) {
      continue;
    }

    if(team == var_11cbdccf3de622b3 && level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9.size > 2) {
      continue;
    }

    if(function_67888fe593cd2fb8(team)) {
      toremove[toremove.size] = team;
      continue;
    }

    teamdata = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[team];

    if(teamdata.var_6ff8379e9568d24f.size >= level.var_fdca07a6f0bda1df.maxhunters) {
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

  level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9 = arrayremove(level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9, toremove);
  bestteam = undefined;

  foreach(squadteam in var_8bd5778619ce39f5) {
    if(!isDefined(bestteam) || bestteam.score < squadteam.score) {
      bestteam = squadteam;
    }
  }

  targetteam = bestteam.team;
  target = determinetargetplayer(targetteam);
  return target;
}

function function_1581549226a41de3(hunterteam, var_11cbdccf3de622b3) {
  var_402384e392946204 = function_1cc65394637560e6(hunterteam);
  toremove = [];
  closestplayer = undefined;
  var_350b991bbbed45c7 = 2147483647;

  foreach(team in level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9) {
    if(team == hunterteam) {
      continue;
    }

    if(team == var_11cbdccf3de622b3 && level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9.size > 2) {
      continue;
    }

    if(function_67888fe593cd2fb8(team)) {
      toremove[toremove.size] = team;
      continue;
    }

    var_57ee2d1096b1e3de = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[team];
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

  level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9 = arrayremove(level.var_fdca07a6f0bda1df.eventdata.var_20bfb65014b3e4a9, toremove);
  return closestplayer;
}

function determinetargetplayer(targetteam) {
  target = undefined;
  var_57ee2d1096b1e3de = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[targetteam];

  if(isDefined(var_57ee2d1096b1e3de.var_c6f1846203a25427)) {
    target = var_57ee2d1096b1e3de.var_c6f1846203a25427;
  } else {
    var_fc943dae65c4d7c2 = teams::getteamdata(targetteam, "alivePlayers");
    target = utility::array_random(var_fc943dae65c4d7c2);
  }

  return target;
}

function starttimer(eventduration, eventendtime) {
  level endon(#"game_ended");
  level endon(#"hash_fe9bf143a3491002");
  setomnvar("ui_publicevent_timer_type", 15);
  setomnvar("ui_publicevent_timer", eventendtime);
  setomnvar("ui_minimap_pulse", 1);
  wait eventduration;
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);
}

function canactivatefunc() {
  foreach(func in level.var_fdca07a6f0bda1df.var_b505d05558035c35) {
    if([[func]]()) {
      return false;
    }
  }

  if(br_public::function_73ed6e27eb5e7544()) {
    return false;
  }

  return true;
}

function function_b2ea64cecb9a4d53(func) {
  level endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("bounty_royale_pe_init");

  if(!isDefined(level.var_fdca07a6f0bda1df.var_b505d05558035c35)) {
    level.var_fdca07a6f0bda1df.var_b505d05558035c35 = [];
  }

  level.var_fdca07a6f0bda1df.var_b505d05558035c35[level.var_fdca07a6f0bda1df.var_b505d05558035c35.size] = func;
}

function function_c7a6338c6f315a82() {
  thread function_64c578ab4536db2e();
}

function function_64c578ab4536db2e() {
  if(isDefined(level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15)) {
    level thread br_analytics::function_ba7e47ee7f1974ec(self, level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15);
  }

  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);

  foreach(team in level.teamnamelist) {
    if(level.contractmanager) {
      br_contract_manager::function_27236a33ea7d5ad9(team, 0);
    }

    function_6239e450a9a265b1(team, 0);
    function_ebebc9c703462516(team, 0);
    function_69639a51e4bc2a16(team, 0);
  }

  if(level.usegulag) {
    level callback::remove(#"br_player_respawn", &onplayerrespawn);
  }

  wait 2;
  level.var_533642d714767ad8 = undefined;

  if(level.var_5d3629920ead169e) {
    level.var_5d3629920ead169e.var_f21b95e41e7b314d = undefined;
    level.var_5d3629920ead169e.var_9c6cf82880bd659c = undefined;
  }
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
  var_47fa9964336aa8f4 = 2 * level.var_fdca07a6f0bda1df.clusterradius;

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

  result = function_55a0c540d7b39dd4(clusters, var_116ce816a835f516, var_5f69c9472f715a26, level.var_fdca07a6f0bda1df.clusterradius);

  if(result.var_116ce816a835f516.size > 0 && level.var_fdca07a6f0bda1df.var_97aadf24d0d174ea > 0) {
    maxradius = level.var_fdca07a6f0bda1df.clusterradius * level.var_fdca07a6f0bda1df.var_97aadf24d0d174ea;
    result = function_55a0c540d7b39dd4(result.clusters, result.var_116ce816a835f516, var_5f69c9472f715a26, maxradius);
  }

  if(result.var_116ce816a835f516.size == 1) {
    result = function_55a0c540d7b39dd4(result.clusters, result.var_116ce816a835f516, var_5f69c9472f715a26, level.var_fdca07a6f0bda1df.clusterradius);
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

function function_6239e450a9a265b1(team, var_ef56bdf2c3bbadbc) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(!isDefined(player)) {
      continue;
    }

    player omnvar_utility::function_85d5f88af471ac4b("ui_br_pe_bounty_royale_data", 0, 1, var_ef56bdf2c3bbadbc);
  }
}

function function_ebebc9c703462516(team, var_c215b0497761ba92) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
    if(!isDefined(players)) {
      continue;
    }

    player omnvar_utility::function_85d5f88af471ac4b("ui_br_pe_bounty_royale_data", 1, 4, var_c215b0497761ba92);
  }
}

function function_69639a51e4bc2a16(team, var_61f988f648cab752) {
  players = teams::getteamdata(team, "players");
  var_c502c37fda499f96 = -1;

  foreach(player in players) {
    if(!isDefined(players)) {
      continue;
    }

    if(var_c502c37fda499f96 == -1) {
      var_ddf1da86a03ef4e7 = player omnvar_utility::function_feb50abd0ba8a2e7("ui_br_pe_bounty_royale_data", 5, 4);

      if(var_61f988f648cab752 > 0) {
        var_c502c37fda499f96 = 1 << var_61f988f648cab752 - 1;
        var_c502c37fda499f96 = var_ddf1da86a03ef4e7 | var_c502c37fda499f96;
      } else {
        var_c502c37fda499f96 = 0;
      }
    }

    player omnvar_utility::function_85d5f88af471ac4b("ui_br_pe_bounty_royale_data", 5, 4, var_c502c37fda499f96);
  }
}

function function_24fe7227ec5a2165(var_b744bc1e119447fe) {
  if(getdvarint(@ "hash_e36b1d2f6f9475cd", 0) == 0) {
    return;
  }

  stats = function_b53ea640d574ef0b(var_b744bc1e119447fe);
  function_eac78007074e2dd4(stats);
}

function function_b53ea640d574ef0b(var_b744bc1e119447fe) {
  stats = spawnStruct();
  stats.distances = [];
  stats.var_8f74716fa9c5c78b = [];
  stats.targetteams = [];
  stats.var_5e0a16b0720022f4 = 0;
  var_91554df888b60ca3 = level.var_fdca07a6f0bda1df.clusterradius * 2;

  foreach(team, target in var_b744bc1e119447fe) {
    stats.targetteams[team] = target.team;
    stats.var_8f74716fa9c5c78b[target.team] = target;
    var_d4d9c3e347bb10ca = function_1cc65394637560e6(team);
    dist = distance2d(var_d4d9c3e347bb10ca, target.origin);

    if(!isDefined(stats.mindistance) || dist < stats.mindistance) {
      stats.mindistance = dist;
    }

    if(!isDefined(stats.maxdistance) || dist > stats.maxdistance) {
      stats.maxdistance = dist;
    }

    if(dist > var_91554df888b60ca3) {
      stats.var_5e0a16b0720022f4++;
    }

    stats.distances[stats.distances.size] = dist;
  }

  stats.distances = arraysort(stats.distances);
  stats.var_f1202b88cc020ff6 = utility::array_average(stats.distances);
  var_cd3cf2cf3b927430 = int(floor(stats.distances.size / 2));

  if(stats.distances.size % 2 != 0) {
    stats.var_d34e3ab573ec535f = stats.distances[var_cd3cf2cf3b927430];
  } else {
    var_4f7cc90ae3a68c0 = stats.distances[var_cd3cf2cf3b927430] + stats.distances[var_cd3cf2cf3b927430 - 1];
    stats.var_d34e3ab573ec535f = var_4f7cc90ae3a68c0 / 2;
  }

  return stats;
}

function function_eac78007074e2dd4(stats, waveindex) {
  logstring("-----------------------------------------------------");
  logstring("Public Event Bounty Royale - Assignation Statistics :");
  logstring("-----------------------------------------------------");
  logstring("----- Nb Bounties distributed: " + stats.targetteams.size);
  targetteams = stats.targetteams;
  logstring("Targets Chains: ");

  while(targetteams.size > 0) {
    var_86e6ad6677197845 = function_42680cbdfe47446b(targetteams);
    str = function_d2256c44ce3350e8(var_86e6ad6677197845, stats.var_8f74716fa9c5c78b);
    logstring(str);

    foreach(key in var_86e6ad6677197845) {
      targetteams[key] = undefined;
    }
  }

  logstring("Isolated Targets: " + stats.var_5e0a16b0720022f4);
  logstring("Minimum distance: " + stats.mindistance);
  logstring("Maximum distance: " + stats.maxdistance);
  logstring("Mediandistance: " + stats.var_d34e3ab573ec535f);
  logstring("Average distance: " + stats.var_f1202b88cc020ff6);
  logstring("-----------------------------------------------------");
}

function function_d2256c44ce3350e8(var_86e6ad6677197845, var_8f74716fa9c5c78b) {
  str = "";

  for(i = 0; i < var_86e6ad6677197845.size - 1; i++) {
    if(i == 0) {
      team = var_86e6ad6677197845[i];
      str += team;
    }

    targetteam = var_86e6ad6677197845[i + 1];
    str = str + " --> " + targetteam;
    str = str + " ( " + var_8f74716fa9c5c78b[targetteam].name + " )";
  }

  return str;
}

function function_42680cbdfe47446b(targetteams) {
  firstteam = utility::array_get_first_item(targetteams);
  var_7a96f7abf442fb5e = firstteam;
  var_86e6ad6677197845 = [firstteam];

  for(var_e4085c2d267171d5 = 0; !var_e4085c2d267171d5; var_e4085c2d267171d5 = var_7a96f7abf442fb5e == firstteam) {
    if(!isDefined(targetteams[var_7a96f7abf442fb5e])) {
      break;
    }

    var_7a96f7abf442fb5e = targetteams[var_7a96f7abf442fb5e];
    var_86e6ad6677197845[var_86e6ad6677197845.size] = var_7a96f7abf442fb5e;
  }

  return var_86e6ad6677197845;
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

function function_b967f2f55dce6301() {}

function function_3666f879fc7589bb() {
  var_394f06999db63731 = function_d5141fc12e321361();

  if(var_394f06999db63731.size <= 1) {
    return;
  }

  var_9310aab6c14830d = function_1c482a1287b16a53(var_394f06999db63731);
  logstring("<dev string:x107>");
  function_24fe7227ec5a2165(var_9310aab6c14830d);
  var_b744bc1e119447fe = [];
  level.var_179b6c3280c0c8f8 = [];

  foreach(team in var_394f06999db63731) {
    hunterplayers = teams::getteamdata(team, "<dev string:x13e>");
    mainplayer = utility::array_random(hunterplayers);
    targetteam = br_assassination_quest::determinetargetteam(mainplayer, 0);

    if(isDefined(targetteam)) {
      var_fc943dae65c4d7c2 = teams::getteamdata(targetteam, "<dev string:x146>");
      targetplayer = utility::array_random(var_fc943dae65c4d7c2);
      var_b744bc1e119447fe[team] = targetplayer;
      level.var_179b6c3280c0c8f8 = arraycombine(level.var_179b6c3280c0c8f8, teams::getteamdata(targetteam, "<dev string:x13e>"));
    }
  }

  logstring("<dev string:x153>");
  function_24fe7227ec5a2165(var_b744bc1e119447fe);
  logstring("<dev string:x18a>");
  var_e5eb2decf2eb06e8 = function_a13e3f055fc15f6f(var_394f06999db63731);
  function_24fe7227ec5a2165(var_e5eb2decf2eb06e8);
}

function function_f1f97bb158f34e9a() {
  level notify(#"hash_756854de15d4d994");
  var_394f06999db63731 = function_d5141fc12e321361();

  if(var_394f06999db63731.size <= 1) {
    return;
  }

  interval = 3;
  arraystr = "<dev string:x1c1>";
  iprintln(var_394f06999db63731.size + "<dev string:x1c4>");

  foreach(index, team in var_394f06999db63731) {
    targetorigin = function_5dba5c1d035af115(level.player);

    if(!isDefined(targetorigin)) {
      continue;
    }

    function_1ae3fc069efe719c(team, targetorigin);
    arraystr += targetorigin;
    iprintln("<dev string:x1d8>" + index + "<dev string:x1df>");

    if(index == var_394f06999db63731.size - 1) {
      arraystr += "<dev string:x1e8>";
      iprintln("<dev string:x1ea>");
      continue;
    }

    arraystr += "<dev string:x1f8>";
    wait interval;
  }

  logstring("<dev string:x1fb>" + arraystr);
}

function function_5dba5c1d035af115(player) {
  start = player getEye();
  dir = anglesToForward(player getplayerangles());
  end = start + 10000 * dir;
  trace = trace::_bullet_trace(start, end, 1, player);

  if(isDefined(trace["<dev string:x223>"])) {
    return trace["<dev string:x223>"];
  }

  return;
}

function function_1ae3fc069efe719c(team, position) {
  players = teams::getteamdata(team, "<dev string:x146>");

  foreach(player in players) {
    if(player == level.player) {
      continue;
    }

    player setOrigin(position, 1);
  }

  thread function_c82275f556df96a9(position);
}

function function_41dd6ebdc8a8c60e(label) {
  var_e1387cbdbfa5cc2a = undefined;

  switch (label) {
    case #"hash_e9493e5d95d774aa":
      var_e1387cbdbfa5cc2a = [(-1052.69, 10020, 651.875), (-3539.9, 4300.11, 605.372), (727.52, 1998.89, 1199.66), (2277.98, 6429.02, 448.039), (552.215, 8078.68, 837.956)];
      break;
    case #"hash_293711302205da35":
      var_e1387cbdbfa5cc2a = [(-159.593, 75.772, 1760), (-2201.92, -355.116, 1125.83), (-3498.79, -5067.24, 667.843), (-1609.7, -6951.33, 712.645), (247.739, -3322.97, 1710), (2033.68, -6202.4, 699.789), (-1820.81, -11595.6, 178.062), (3312.2, -3250.82, 1071.72)];
      break;
    case #"hash_38aa36fd797a4eac":
    default:
      var_e1387cbdbfa5cc2a = [(836.468, -5859.08, 693.534), (-225.287, -8624.61, 300), (-1370.39, -7809.29, 400), (2985.37, -6358.27, 955.228), (2373.81, -4321.44, 711.252), (-473.395, -3156.1, 1256.47), (-2716.84, -5003.01, 690.154), (161.867, 7979.81, 839.459), (-1599.72, 7205.77, 879.5), (-1398.86, 9328.75, 1155.79), (1445.23, 6487.11, 579.167), (-2599.62, 5931.11, 879.5), (-4654.95, 545.391, 716.307), (2675.77, 856.257, 784), (2636.01, 1981.71, 485.667), (4174.29, -79.9519, 223.119)];
      break;
  }

  if(!isDefined(var_e1387cbdbfa5cc2a)) {
    return;
  }

  positionindex = 0;

  foreach(team in level.teamnamelist) {
    if(function_67888fe593cd2fb8(team)) {
      continue;
    }

    position = var_e1387cbdbfa5cc2a[positionindex];
    function_1ae3fc069efe719c(team, position);
    positionindex++;

    if(positionindex >= var_e1387cbdbfa5cc2a.size) {
      return;
    }
  }
}

function function_c82275f556df96a9(position) {
  if(getdvarint(@ "hash_abd886dfdd042260", 0) == 0) {
    return;
  }

  level endon(#"game_ended");
  level endon(#"hash_756854de15d4d994");
  radius = level.var_fdca07a6f0bda1df.clusterradius;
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
  radius = level.var_fdca07a6f0bda1df.clusterradius;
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

function debuginit() {
  devgui::function_9082edeb5db93280("<dev string:x263>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x275>", "<dev string:x283>", &function_ee26af2affee3809);
  devgui::function_77df7fe7dd273e10();
  br_dev::registerhandlecommand(&function_8cadd3ee855a3754);
  thread function_4d22c6563de8e95b();
}

function function_4d22c6563de8e95b() {
  if(getdvarint(@ "hash_7e63edb898a7cdc6", 0) == 0) {
    return;
  }

  var_c34e72f078f863 = 2000;
  var_667f6e7c9b5f0714 = -20000;
  var_66a35c7c9b875a36 = 20000;

  while(true) {
    for(i = -4; i < 5; i++) {
      factor = level.var_fdca07a6f0bda1df.clusterradius * 2 * i;
      begin = (factor, var_667f6e7c9b5f0714, var_c34e72f078f863);
      end = (factor, var_66a35c7c9b875a36, var_c34e72f078f863);
      line(begin, end, (0, 1, 0));
      begin = (var_667f6e7c9b5f0714, factor, var_c34e72f078f863);
      end = (var_66a35c7c9b875a36, factor, var_c34e72f078f863);
      line(begin, end, (0, 1, 0));
    }

    waitframe();
  }
}

function function_ee26af2affee3809() {
  br_publicevents::function_a1af4e372c2ecc3(%"bountyroyale");
  level thread br_publicevents::function_3cacd19bcd0bc75b(%"bountyroyale");
}

function function_eee5115e2f03cd2c(bit) {
  level notify(#"hash_acba5f91789f2f26");
  level endon(#"game_ended");
  level endon(#"hash_acba5f91789f2f26");
  team = level.player.team;
  function_69639a51e4bc2a16(team, bit);
  wait 3;
  function_69639a51e4bc2a16(team, 0);
}

function function_707e202a3bcff02f(team) {
  foreach(player in teams::getteamdata(team, "<dev string:x13e>")) {
    if(player br_public::isplayerinorgoingtogulag() || !player::isreallyalive(player)) {
      continue;
    }

    victimname = br_dev::function_bb6b1b28c82cf8ac(player.name);
    br_dev::function_ff1dbb3c4afc1fb4(victimname, undefined);
  }
}

function private function_8cadd3ee855a3754(command, args) {
  if(args.size == 0) {
    return;
  }

  if(command != "<dev string:x29c>") {
    return;
  }

  command = args[0];

  if(!isDefined(level.player)) {
    return;
  }

  switch (command) {
    case #"hash_9710f96c58beeaaa":
      function_ee26af2affee3809();
      break;
    case #"hash_94d1828f12087b7b":
      br_publicevents::function_a1af4e372c2ecc3(%"bountyroyale");
      function_2c351b3426cd21fe();
      break;
    case #"hash_bdb14d744104f90f":
      thread function_f1f97bb158f34e9a();
      break;
    case #"hash_9c2be183fd2f9f7e":
      label = "<dev string:x2ba>";

      if(isDefined(args[1])) {
        label = args[1];
      }

      function_41dd6ebdc8a8c60e(label);
      break;
    case #"hash_851b0b40030f9694":
      function_3666f879fc7589bb();
      break;
    case #"hash_213e6f6c1b36e710":
      bit = 0;

      if(isDefined(args[1])) {
        bit = int(args[1]);
      }

      thread function_eee5115e2f03cd2c(bit);
      break;
    case #"hash_5bb99c2d99b504f6":
      targetteam = level.player.team;
      var_57ee2d1096b1e3de = level.var_fdca07a6f0bda1df.var_ed5d663c78f22b15[targetteam];
      var_ef50830a32323e2 = var_57ee2d1096b1e3de.var_6ff8379e9568d24f;

      foreach(team in var_ef50830a32323e2) {
        if(!isDefined(team)) {
          continue;
        }

        function_707e202a3bcff02f(team);
      }

      break;
    default:
      break;
  }
}

# /