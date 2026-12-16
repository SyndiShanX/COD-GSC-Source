/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1ecac15e80f0648b.gsc
**********************************************/

#using script_2231df0146ba39c;
#using script_26f5997b01261edd;
#using script_3c8ea7f78632414c;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\gametypes\skirmish_util.gsc;
#using script_596b87215f1ff115;
#using scripts\common\callbacks;
#using scripts\common\omnvar_utility;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\dom;
#using scripts\mp\gametypes\obj_dom;
#using scripts\mp\objidpoolmanager;

#namespace namespace_7ea6f131e1a9874d;

function init() {
  function_f913ba8a0b142ccd();
  level.blockcapdisabled = getmatchrulesdata("domData", "flagBlockCapDisabled");
  level.disablemajoritycapprogress = getmatchrulesdata("controlData", "disableMajorityCapProgress");
  level.domflag_setneutral = &obj_dom::domflag_setneutral;
  level.dompoint_setcaptured = &obj_dom::dompoint_setcaptured;
  level.usestrongholdhills = 1;
  level.flagcapturetime = getmatchrulesdata("skirmishData", "captureObjTime");
  level.var_85b177faa9935b2a.var_c5a093ef905d1289 = getdvarint(@ "hash_49d774ad4f3ade95", level.gametypebundle.var_c5a093ef905d1289);
  utility::registersharedfunc(#"hash_40d67563347fab4d", #"hash_d824fa7d72609c65", &function_f459d7a9e70e203a);
  utility::registersharedfunc(#"hash_a6619fd2a3c21adc", #"hash_5ee1271a3e3fc202", &function_7e78e646ec0be0a7);
  utility::registersharedfunc(#"hash_a6619fd2a3c21adc", #"hash_6dd488d05199686c", &function_de622032224cefd1);
  utility::registersharedfunc(#"hash_1cf9f03cfa3cf394", #"hash_eb206fa0ea79a96", &function_9e5bffa15724167d);
}

function function_460ac0da13315aaf(params) {
  assert(isstruct(params));

  if(!isDefined(params.target)) {
    assert(0);
    return;
  }

  triggers = getEntArray("skirmish_flag", #targetname);

  foreach(trigger in triggers) {
    if(trigger.target == params.target) {
      var_66e10bc5218064f4 = obj_dom::setupobjective(trigger, undefined, 0, 0, 0, undefined, (0, 0, 0));
      function_8eab38514b79538d(var_66e10bc5218064f4.objidnum, getdvarint(@ "hash_1e0197370cf88095", 7874));
      objective_setbackground(var_66e10bc5218064f4.objidnum, 0);
      function_c97f0baa8ba1ccc6(var_66e10bc5218064f4.objidnum, "sat_ui_hud_skirmish_waypoint_high_value_sector_star_tacmap");
      var_66e10bc5218064f4.activitytype = params.type;
      var_66e10bc5218064f4.activityname = params.name;
      level.objectives[var_66e10bc5218064f4.objectivekey] = var_66e10bc5218064f4;
      return var_66e10bc5218064f4;
    }
  }
}

function function_11f45fc99e57dd8d(domflag, params) {
  level endon(#"game_ended");
  domflag.onuse = &dompoint_onuse;
  domflag.onbeginuse = &dom_onbeginuse;
  domflag.onenduse = &dom_onenduse;
  domflag.oncontested = &dom_oncontested;
  domflag.onuncontested = &dom_onuncontested;
  domflag.onunoccupied = &dom_onunoccupied;
  domflag.var_b555f7427386495e = &function_b555f7427386495e;
  domflag.onuseupdate = &function_d9e142131ca23edc;

  if(game_utility::getgametype() == "skirmishbt") {
    domflag.onpinnedstate = &dom_onpinnedstate;
    domflag.onunpinnedstate = &dom_onunpinnedstate;
    level.var_6acc53d8aaa7d1e3 = &function_420eaefd3e54cba9;
  }

  domflag.oncleared = &function_759196e1bdad8cfc;
  domflag.ondecayed = &obj_dom::function_759196e1bdad8cfc;
  domflag.stompeenemyprogressupdate = &function_f34a963a85701530;
  domflag.var_5d3a98427fc9c778 = &function_5f56df64c4f83074;
  domflag.iconname = "";
  domflag.activitytype = params.type;
  domflag.activityname = params.name;
  function_ca1cc2938b2b4271(domflag.objidnum, domflag.trigger);
  var_7ee2b245024a3b63 = skirmish_util::function_afc407a06438534e(domflag) ? "SKR_Capture_Objective_Heat" : "SKR_Capture_Objective";
  domflag game_utility::questcircle_create(var_7ee2b245024a3b63, domflag.trigger.origin, level.var_fd5a14340d3320e9);
  domflag game_utility::questcircle_showtoall();
  domflag gameobjects::setobjectivestatusicons("waypoint_defend", "waypoint_target");
  domflag gameobjects::setvisibleteam("any");
  domflag thread dom::function_d94887b9f801c422(domflag.trigger.target, domflag.trigger.script_label);
  domflag obj_dom::domflag_setneutral();
  domflag thread function_488ef8fbc750632c();
}

function private function_488ef8fbc750632c() {
  waitframe();

  foreach(team in level.teamnamelist) {
    if(self.numtouching[team] > 0) {
      function_e3fcb3861310bb48();
      update_chevrons();
      skirmish_util::function_27e85aa699653fa1(level.iconlosing, level.icontaking);
      break;
    }
  }
}

function function_eb532914fbf1526(params) {
  assert(isstruct(params));
}

function function_1f7103ac976709bd(var_f23f26dd354e7add) {
  triggers = getEntArray("skirmish_flag", #targetname);

  foreach(trigger in triggers) {
    if(trigger.target == var_f23f26dd354e7add) {
      return trigger.origin;
    }
  }
}

function private function_f913ba8a0b142ccd() {
  level.iconcapture = "waypoint_capture";
  level.iconneutral = "waypoint_captureneutral";
  level.icondefend = "waypoint_defend";
  level.iconcontested = "waypoint_contested";
  level.icondefending = "waypoint_defending";
  level.icontaking = "waypoint_taking";
  level.iconlosing = "waypoint_losing";
  level.iconclearing = "waypoint_clearing";
}

function private dompoint_onuse(credit_player) {
  obj_dom::dompoint_onuse(credit_player, credit_player.team);

  if(isDefined(level.teamscoresonkill)) {
    foreach(team in level.teamnamelist) {
      var_d9425977785add8f = obj_dom::getteamflagcount(team);
      level.teamscoresonkill[team] = var_d9425977785add8f >= level.numflagsscoreonkill && var_d9425977785add8f >= level.flagsrequiredtoscore;
    }
  }
}

function private function_4182d90a03106e51(var_31c256c86b8dccfe, var_d2fcf6de055fff09) {
  var_a6b9fbf81f140751 = 23;
  omnvar_utility::function_8b206c75cb7ad548("ui_objective_" + self.zone, var_a6b9fbf81f140751, 2, var_31c256c86b8dccfe);
  omnvar_utility::function_8b206c75cb7ad548("ui_objective_" + self.zone, var_a6b9fbf81f140751 + 2, 2, var_d2fcf6de055fff09);
}

function private function_e3fcb3861310bb48() {
  alliescount = self.numtouching["allies"];
  axiscount = self.numtouching["axis"];

  if(alliescount == 0 || axiscount == 0) {
    function_4182d90a03106e51(0, 0);
    return;
  }

  var_541a7db103a873dd = alliescount > axiscount ? alliescount : axiscount;
  var_4a16b71516585e3f = alliescount <= axiscount ? alliescount : axiscount;
  var_85c09fc20a0e22ec = var_4a16b71516585e3f / var_541a7db103a873dd;
  var_311f9d9599df4d11 = abs(var_85c09fc20a0e22ec - 0.333333);
  var_904e530aacfbbfd1 = abs(var_85c09fc20a0e22ec - 0.5);
  var_74a793e70b69ae6c = abs(var_85c09fc20a0e22ec - 0.666667);
  var_174c02eeeeac6438 = 3;
  var_6eef0848ddbbb502 = 2;

  if(var_311f9d9599df4d11 <= var_904e530aacfbbfd1 && var_311f9d9599df4d11 <= var_74a793e70b69ae6c) {
    var_174c02eeeeac6438 = 3;
    var_6eef0848ddbbb502 = 1;
  } else if(var_904e530aacfbbfd1 <= var_311f9d9599df4d11 && var_904e530aacfbbfd1 <= var_74a793e70b69ae6c) {
    var_174c02eeeeac6438 = 2;
    var_6eef0848ddbbb502 = 1;
  }

  if(alliescount > axiscount) {
    var_31c256c86b8dccfe = var_174c02eeeeac6438;
    var_d2fcf6de055fff09 = var_6eef0848ddbbb502;
  } else {
    var_31c256c86b8dccfe = var_6eef0848ddbbb502;
    var_d2fcf6de055fff09 = var_174c02eeeeac6438;
  }

  function_4182d90a03106e51(var_31c256c86b8dccfe, var_d2fcf6de055fff09);
}

function private function_f7c8b4e761654439() {
  alliescount = self.numtouching["allies"];
  var_636b25d3f16f3408 = minint(int(ceil(alliescount)), 3);
  function_4182d90a03106e51(var_636b25d3f16f3408, var_636b25d3f16f3408);
}

function private dom_onbeginuse(player) {
  obj_dom::dompoint_onusebegin(player);
  self.var_c6730a47f6468888 = gettime();
  update_chevrons();
}

function private function_d9e142131ca23edc(team, progress, change, capplayer) {
  obj_dom::dompoint_onuseupdate(team, progress, change, capplayer);

  if(!isDefined(self.currentteam)) {
    self.currentteam = team;
  }

  if(self.teamprogress[team] > 0 && self.currentteam != team) {
    skirmish_util::function_27e85aa699653fa1(level.iconlosing, level.icontaking);
    self.currentteam = team;
  }

  function_e3fcb3861310bb48();

  if(self.var_c6730a47f6468888 < gettime() - 5000) {
    self.var_c6730a47f6468888 = gettime();
    var_e2da152374c4e852 = gameobjects::function_2c38b77b2ae4bfc5(team);
    skirmish_util::function_7691fe63b803b07e(var_e2da152374c4e852, team, #"hash_9c4353c2b7c0d93");
  }
}

function private function_de622032224cefd1(team, progress, capplayer) {
  if(!isDefined(self.lastsfxplayedtime)) {
    self.lastsfxplayedtime = gettime();
  }

  if(!isDefined(self.var_756ce2ec4a637567)) {
    self.var_756ce2ec4a637567 = 995;
  }

  if(self.lastsfxplayedtime + self.var_756ce2ec4a637567 < gettime()) {
    self.lastsfxplayedtime = gettime();
    var_4a62b0f6788ba18e = progress * 100;

    if(var_4a62b0f6788ba18e < 50) {
      var_b48a8b6308e3fa6a = "emt_skirmish_timer_siege_objective_tick_01";
      self.var_756ce2ec4a637567 = 1990;
    } else if(var_4a62b0f6788ba18e < 75) {
      var_b48a8b6308e3fa6a = "emt_skirmish_timer_siege_objective_tick_02";
      self.var_756ce2ec4a637567 = 995;
    } else {
      var_b48a8b6308e3fa6a = "emt_skirmish_timer_siege_objective_tick_03";
    }

    var_46c068bb614afa17 = gameobjects::function_2c38b77b2ae4bfc5(team);

    foreach(capturingplayer in var_46c068bb614afa17) {
      capturingplayer playsoundtoplayer(var_b48a8b6308e3fa6a, capturingplayer);
    }
  }
}

function private function_4e90b50f4b78d5ec(domflag) {
  if(isDefined(domflag.flagmodel)) {
    domflag.flagmodel delete();
  }

  if(isDefined(domflag.scriptable)) {
    domflag.scriptable delete();
  }

  if(domflag game_utility::function_985c90b550503e0d()) {
    domflag game_utility::questcircle_delete();
  }

  entnum = domflag.trigger getentitynumber();
  domflag.trigger.gameobject = undefined;
  domflag gameobjects::releaseid();

  foreach(player in level.players) {
    if(isDefined(player.touchtriggers)) {
      player.touchtriggers[entnum] = undefined;
    }
  }

  domflag notify(#"deleted");
}

function private dom_onenduse(team, player, success) {
  obj_dom::dompoint_onuseend(team, player, success);
  function_e3fcb3861310bb48();

  if(success) {
    contributingplayers = [];
    entnum = self.trigger getentitynumber();

    foreach(var_2d5c31d5ff8a6969 in level.players) {
      if(var_2d5c31d5ff8a6969.touchtriggers && var_2d5c31d5ff8a6969.touchtriggers[entnum] && var_2d5c31d5ff8a6969.team == team && player::isreallyalive(var_2d5c31d5ff8a6969)) {
        if(!isDefined(contributingplayers)) {
          contributingplayers = [];
        }

        contributingplayers[contributingplayers.size] = var_2d5c31d5ff8a6969;
      }
    }

    if(player.owner) {
      if(gameobjects::function_e17a356e69f57699(player) && !arraycontains(contributingplayers, player.owner)) {
        player callback::callback(#"hash_a4b2d4dcbb4cda95", {
          #capturebot: player
        });
      }

      player = player.owner;
    }

    thread function_59a93ce19fa7eabc(player.team);
    var_86dff0e4653c8432 = skirmish_util::function_afc407a06438534e(self);
    var_f36ee1d2e1c17dba = level.var_a0c7e4f01440403c * (var_86dff0e4653c8432 ? 2 : 1);
    player playsoundtoplayer("uin_t10_skirmish_dom_objective_complete", player);
    skirmish_util::function_f0219df3de59b8fc(#"hash_43bf44d1ab6b56b4", self.trigger.origin, level.var_fd5a14340d3320e9, team);
    scoreeventmsg = var_86dff0e4653c8432 ? #"hash_5867902631831a27" : #"hash_52cfaf427a7b477b";
    skirmish_util::function_9bc92b9d0f473f97(var_f36ee1d2e1c17dba, scoreeventmsg, player);
    skirmish_util::function_55c12155a11106a0(player);
    var_907d1fd6b4b2e39d = gameobjects::function_2c38b77b2ae4bfc5(team);

    foreach(var_17300be8bc91d29c in var_907d1fd6b4b2e39d) {
      var_17300be8bc91d29c skirmish_util::function_362ad591e19a35be();

      if(var_17300be8bc91d29c == player) {
        continue;
      }

      var_17300be8bc91d29c points::doscoreevent(scoreeventmsg);
      skirmish_util::function_55c12155a11106a0(var_17300be8bc91d29c);
    }

    namespace_b657d0f19fdfbb9e::function_e2e9bae1569d6b44(self.activitytype, self.activityname, team, contributingplayers);
    skirmish_util::function_3059ce0968f29709("dom_", player, team);
    thread function_59a93ce19fa7eabc("off");
    self.var_4901b18371ce06f6 = 1;
    function_4e90b50f4b78d5ec(self);
    return;
  }

  update_chevrons();
}

function private function_759196e1bdad8cfc(var_7d4bebbde38805f7) {
  var_8e9077c6a050e7e3 = gameobjects::function_2c38b77b2ae4bfc5(var_7d4bebbde38805f7);
  skirmish_util::function_7691fe63b803b07e(var_8e9077c6a050e7e3, var_7d4bebbde38805f7, #"hash_2b65e76b30f4f6e2");
}

function private dom_oncontested() {
  if(game_utility::getgametype() != "skirmishbt") {
    self.contestedtime = gettime();

    if(skirmish_util::function_afc407a06438534e(self)) {
      gameobjects::setobjectivestatusicons("waypoint_contested_hot");
    } else {
      gameobjects::setobjectivestatusicons(level.iconcontested);
    }

    objidpoolmanager::objective_set_progress_team(self.objidnum, undefined);
    thread obj_dom::oncontested_playsoundatpos(self.trigger.origin, "jup_shared_zone_contested", 3);
    thread obj_dom::updateflagstate("contested", 0);
    ownerteam = gameobjects::getownerteam();

    if(ownerteam == "neutral") {}

    objidpoolmanager::function_84651f3f2873ee19(self.objidnum, "neutral");
    obj_dom::function_c18eb83275e643e7(self);
  } else {
    obj_dom::dompoint_oncontested();
  }

  update_chevrons();
  function_f7c8b4e761654439();
}

function private dom_onuncontested(lastclaimteam) {
  obj_dom::dompoint_onuncontested(lastclaimteam);
  self.var_3827ad2f44d8da54 = undefined;
  utility::delaythread(0.05, &update_chevrons);
}

function private dom_onunoccupied() {
  obj_dom::dompoint_onunoccupied();
  update_chevrons();
}

function private dom_onpinnedstate(player) {
  obj_dom::dompoint_onpinnedstate(player);
  update_chevrons();
}

function private dom_onunpinnedstate(player) {
  obj_dom::dompoint_onunpinnedstate(player);

  if(self.var_4901b18371ce06f6) {
    return;
  }

  waitframe();
  numothertouching = gameobjects::getnumtouchingexceptteam("none");

  if(numothertouching > 1) {
    if(isDefined(self.var_3827ad2f44d8da54)) {
      gameobjects::setclaimteam(self.var_3827ad2f44d8da54);
    }

    dom_oncontested();
  }

  update_chevrons();
}

function private function_f34a963a85701530(team) {
  numtouching = gameobjects::getnumtouchingforteam(self.claimteam);
  numother = gameobjects::getnumtouchingexceptteam(self.claimteam);
  scale = min(numtouching - numother, 6);
  var_1b63f3281d4344c0 = 1 + (scale - 1) * 0.4;
  self.userate = dvars::dvarfloatvalue("clearUseRate", 3, 0, 15) * var_1b63f3281d4344c0;
  function_e3fcb3861310bb48();
}

function private function_5f56df64c4f83074() {
  objidpoolmanager::update_objective_setfriendlylabel(self.objidnum, &"mp_ingame_only/obj_losing_caps");
}

function private function_420eaefd3e54cba9(ownerteam, lastclaimteam) {
  if(ownerteam != "neutral" && self.ownerteam == ownerteam) {
    gameobjects::setobjectivestatusicons(level.icondefend, level.iconcapture);
    return;
  }

  if(lastclaimteam != "none") {
    gameobjects::setobjectivestatusicons(level.iconlosing, level.icontaking);
  }
}

function private update_chevrons() {
  if(isDefined(self.ownerteam) && self.ownerteam != "neutral") {
    thread function_59a93ce19fa7eabc(self.ownerteam);
  } else if(self.isunoccupied) {
    thread function_59a93ce19fa7eabc("idle");
  }

  if(!level.gametypebundle.var_f2e17118451564d8) {
    if(self.stalemate) {
      thread function_59a93ce19fa7eabc("contested");
      return;
    }

    if(!self.isunoccupied) {
      thread function_59a93ce19fa7eabc(self.mostnumtouchingteam);
    }
  }
}

function private function_59a93ce19fa7eabc(state) {
  self notify(#"hash_6ff05ee004e5466d");
  self endon(#"hash_6ff05ee004e5466d");
  level endon(#"game_ended");

  if(state == "none") {
    return;
  }

  while(!isDefined(self.chevrons)) {
    waitframe();
  }

  var_1a5d8528edba5ab0 = "chevron_";

  foreach(chevron in self.chevrons) {
    for(i = 0; i < chevron.numchevrons; i++) {
      chevron setscriptablepartstate(var_1a5d8528edba5ab0 + i + (level.gametypebundle.var_45b9f58d54501ba6 ?? ""), state);
    }
  }
}

function private function_b555f7427386495e(numclaimants, numother) {
  scale = min(numclaimants - numother, 6);
  self.userate = 1 + (scale - 1) * 0.4;
}

function function_142303de94f5115e(dom, player) {}

function function_370bffd438e5e93f(dom, player) {}

function function_e74f0a1cc4269070(dom, player) {}

function private function_f459d7a9e70e203a() {
  skirmish_util::function_27e85aa699653fa1(level.iconneutral);
}

function private function_7e78e646ec0be0a7(player) {
  otherteam = team_utility::getotherteam(player.team);

  if(self.teamprogress[player.team] <= 0 && self.teamprogress[otherteam] > 0) {
    skirmish_util::function_27e85aa699653fa1(level.iconlosing, level.iconclearing);
    return;
  }

  skirmish_util::function_27e85aa699653fa1(level.iconlosing, level.icontaking);
}

function private function_9e5bffa15724167d() {
  skirmish_util::function_27e85aa699653fa1(level.iconlosing, level.icontaking);
}