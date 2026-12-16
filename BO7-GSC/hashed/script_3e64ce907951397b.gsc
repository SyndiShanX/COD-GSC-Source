/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_3e64ce907951397b.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using script_49e4a4c208f44b76;
#using script_4f9ce8d249a99f4a;
#using scripts\mp\loot\common_cache.gsc;
#using scripts\mp\br\gametypes\br_quest_util.gsc;
#using script_770669934978bef0;
#using scripts\mp\br\gametypes\br_circle_util.gsc;
#using scripts\common\callbacks;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\flags;
#using scripts\mp\gameobjects;
#using scripts\mp\loot\common_item;
#using scripts\mp\objidpoolmanager;

#namespace namespace_82decafd3957aee8;

function getcontractdata(data) {
  if(getdvarint(@ "hash_2285359fe82b0c32", 0)) {
    data.enabled = 0;
    return;
  }

  level.var_64e0d23b779b74bd = spawnStruct();
  var_47b2c991ea1286f0 = getdvarint(@ "hash_acdc5ce16ecc02d0", 0);
  level.var_64e0d23b779b74bd.questmaxtime = var_47b2c991ea1286f0 != 0 ? var_47b2c991ea1286f0 : br_contract_manager::function_4bc46e9c9bb0d265("intel");
  level.var_64e0d23b779b74bd.var_10b287e49c04e411 = 0;
  level.var_64e0d23b779b74bd.domcapturetime = getdvarint(@ "hash_d10426d97130e8c6", 20);
  level.var_64e0d23b779b74bd.var_95b43750f7c61cde = getdvarint(@ "hash_45924eaa4893905", 256);
  level.var_64e0d23b779b74bd.var_df616cd98a60e18c = getdvarfloat(@ "hash_243ca292ce24d785", 3);
  level.var_64e0d23b779b74bd.uploadmaxdist = getdvarint(@ "hash_7dd5a957f5239d17", 9843);
  level.var_64e0d23b779b74bd.var_9936158482814194 = getdvarint(@ "scr_br_upload_ideal_min_dist", 4724);
  level.var_64e0d23b779b74bd.var_eb723a22c7cf137a = getdvarint(@ "scr_br_upload_ideal_max_dist", 7874);
  level.var_64e0d23b779b74bd.var_50bd6450694119d6 = getdvarfloat(@ "hash_8702bc70726b6d6e", 30);
  level.var_64e0d23b779b74bd.var_7d818ac9cb5b64ba = getdvarint(@ "hash_ae75e0c5bcbd4650", 1000);
  level.var_64e0d23b779b74bd.var_8c379cbd8b081e4e = level.var_64e0d23b779b74bd.var_7d818ac9cb5b64ba * level.var_64e0d23b779b74bd.var_7d818ac9cb5b64ba;
  level.var_64e0d23b779b74bd.var_540b35ff024488bc = getdvarfloat(@ "hash_b8256b398cfe55de", 30);
  level.var_64e0d23b779b74bd.var_6634648543763933 = function_770592421419b1f8();
  level thread function_a9ecaaeb2d35b0de();
  scriptable::scriptable_addusedcallbackbypart("dmz_upload_station", &function_4cf1fce206ba178d);
  callback::add("area_swap_begin", &function_c00010b72e1e86e);
  callback::add("contracts_reinit", &function_2512abe0a6251425);
  data.funcs["onInit"] = &quest_oninit;
  data.funcs["onShowAgain"] = &quest_onshowagain;
  data.funcs["onTeamAssigned"] = &quest_onteamassigned;
  data.funcs["onEnterGulag"] = &quest_onentergulag;
  data.funcs["onPlayerRespawn"] = &quest_onrespawn;
  data.funcs["onPlayerKilled"] = &quest_onplayerkilled;
  data.funcs["onMarkPlayerAsEliminated"] = &function_22116566150b5d1;
  data.funcs["onPlayerDisconnect"] = &quest_onplayerdisconnect;
  data.funcs["onCancel"] = &quest_oncancel;
  data.funcs["onPlayerTearDown"] = &quest_onplayerteardown;
  data.funcs["onPlayerAssimilated"] = &quest_onplayerassimilated;
  data.funcs["circleTick"] = &function_70034271e970d006;
  data.funcs["onTimerExpired"] = &function_88679453542a90b3;
  data.funcs["onFinishContract"] = &function_1be7c59a593161bc;
  data.funcs["onCircleRelocation"] = &function_67b529e129462fe2;
  data.basetime = level.var_64e0d23b779b74bd.questmaxtime;
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["mission_intel_success"] = "xtrc_wzan_msug";
  game["dialog"]["mission_intel_success_generic"] = "xtrc_wzan_msnc";
  game["dialog"]["mission_intel_start_first_person"] = "xtrc_wzan_msnl";
  game["dialog"]["mission_intel_start"] = "xtrc_wzan_tmng";
  game["dialog"]["mission_intel_start_first_person_generic"] = "xtrc_wzan_msnl";
  game["dialog"]["mission_intel_start_generic"] = "xtrc_wzan_tnsc";
  game["dialog"]["mission_intel_time_expired"] = "xtrc_wzan_tmlr";
  game["dialog"]["mission_intel_upload"] = "xtrc_wzan_tmng";
  game["dialog"]["mission_intel_upload_first_person"] = "xtrc_wzan_msgs";

  if(getdvarint(@ "hash_2ef1a3a06d9aa416", 0)) {
    level thread function_a73abbf701ed0ec5();
  }
}

function quest_oninit() {
  if(!getdvarint(@ "hash_40174ae61f584d73", 1)) {
    return false;
  }

  self.var_cffdd9da0431123b = self.tablet function_69684449e1be07f1();

  if(!isDefined(self.var_cffdd9da0431123b)) {
    return false;
  }

  if(!isDefined(self.var_cffdd9da0431123b.tasks)) {
    self.var_cffdd9da0431123b.tasks = [];
  }

  self.var_cffdd9da0431123b.tasks[self.var_cffdd9da0431123b.tasks.size] = self;
  return true;
}

function quest_onshowagain() {
  return false;
}

function quest_onteamassigned() {
  self.category = "intel";
  time = level.var_64e0d23b779b74bd.questmaxtime;
  br_contract_manager::function_87e10a6e85d45d58("intel_upload");
  time = br_contract_manager::function_2f14979bf83bc3db(time);
  br_contract_manager::function_3fbbc67df36be7bb(time);
  self.domflag = self.var_cffdd9da0431123b.domflag;
  self.questcircles = [];
  self.var_d547d33bbddbbf47 = &function_dd72e973244442d1;
  intel_start();

  if(self.var_cffdd9da0431123b.setup) {
    self.domflag = self.var_cffdd9da0431123b.flag;
    self.domflag.tasks[self.domflag.tasks.size] = self;
  } else {
    thread namespace_521b355ce75f6eac::function_729e2914c9bab96e(self.var_cffdd9da0431123b, level.var_64e0d23b779b74bd.var_df616cd98a60e18c);
    self.var_cffdd9da0431123b.domflag utility::function_8a74027bdea84771(&function_90c10eb47a505c3d);
  }

  self.unlocked = 0;

  if(game_utility::getgametype() == "plunder") {
    level thread br_public::brleaderdialogteamexcludeplayer("mission_intel_start_generic", self.team, self.var_fe0156f1cf4e5f41, 1, undefined, 2, undefined, "dx_br_jpbm_");
    level thread br_public::brleaderdialogplayer("mission_intel_start_first_person_generic", self.var_fe0156f1cf4e5f41, 1, undefined, 2, undefined, "dx_br_jpbm_");
  } else {
    level thread br_public::brleaderdialogteamexcludeplayer("mission_intel_start", self.team, self.var_fe0156f1cf4e5f41, 1, undefined, 2, undefined, "dx_br_jpbm_");
    level thread br_public::brleaderdialogplayer("mission_intel_start_first_person", self.var_fe0156f1cf4e5f41, 1, undefined, 2, undefined, "dx_br_jpbm_");
  }

  if(getdvarint(@ "hash_4792ebf055d09082", 0)) {
    thread function_c2e3a06957dae2bd(self.domflag, self.team);
  }
}

function quest_onentergulag(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    if(isDefined(self.objidnum) && self.objidnum != -1) {
      objidpoolmanager::objective_playermask_hidefrom(self.objidnum, player);
    }

    self notify(#"hash_872b6450f175451c");
  }
}

function quest_onrespawn(player) {
  if(br_contract_manager::function_c0bc7ce931921c06(player)) {
    if(isDefined(self.objidnum) && self.objidnum != -1) {
      objidpoolmanager::objective_playermask_addshowplayer(self.objidnum, player);
    }

    self notify(#"hash_872b6450f175451c");
  }
}

function quest_onplayerkilled(attacker, victim) {
  intel_playerremoved(victim);
}

function function_22116566150b5d1(victim) {
  intel_playerremoved(victim);
}

function quest_onplayerdisconnect(player) {
  intel_playerremoved(player);
}

function quest_oncancel(team) {
  if(self.team == team) {
    function_62d7554f9f5e5e6f(0, undefined, undefined, "Cancel");
  }
}

function intel_playerremoved(player) {
  if(player.team == self.team) {
    filter = br_contract_manager::function_42827c79f1968770(player, level.contractmanager.defaultfilter);

    if(!br_quest_util::isteamvalid(self.team, filter)) {
      function_62d7554f9f5e5e6f(0, undefined, undefined, "Killed");
    }
  }
}

function quest_onplayerteardown(player, oldteam, newteam) {
  if(oldteam == self.team) {
    if(isDefined(self.domflag)) {
      self.domflag disablescriptableplayeruse(player);
    }

    if(isDefined(self.objidnum) && self.objidnum != -1) {
      objective_removeclientfrommask(self.objidnum, player);
    }

    player br_contract_manager::uiobjectivehide();

    if(!br_quest_util::isteamvalid(self.team, level.contractmanager.defaultfilter)) {
      playersonteam = teams::getteamdata(self.team, "players");
      namespace_521b355ce75f6eac::function_d1b64cc585b2c96d(playersonteam);

      foreach(player in playersonteam) {
        self.domflag disablescriptableplayeruse(player);
      }

      thread quest_complete(0, undefined, "Assimilation");
    }
  }
}

function quest_onplayerassimilated(player, oldteam, newteam) {
  if(newteam == self.team) {
    player br_contract_manager::uiobjectiveshow("intel_upload");

    if(isDefined(self.domflag) && !self.uploading) {
      self.domflag enablescriptableplayeruse(player);
    }

    player setclientomnvar("ui_br_objective_countdown_timer", self.missiontime);

    if(isDefined(self.objidnum) && self.objidnum != -1) {
      objective_addclienttomask(self.objidnum, player);
    }
  }
}

function function_70034271e970d006(dangercircleorigin, var_1bdc861911b3625e) {
  if(self.var_b6c5eeeebd9383f5) {
    return;
  }

  if(isDefined(self.var_cffdd9da0431123b)) {
    if(!self.uploading || !self.var_cffdd9da0431123b.domflag.playersintrigger.size > 0) {
      if(!br_circle_util::ispointindangercircle(self.var_cffdd9da0431123b.origin)) {
        self.var_b6c5eeeebd9383f5 = 1;
        function_62d7554f9f5e5e6f(1, "br_intel_quest_obj_circle", "mission_obj_circle_fail", "Circle");
      }
    }
  }
}

function function_67b529e129462fe2() {
  self.var_cffdd9da0431123b.tasks = arrayremove(self.var_cffdd9da0431123b.tasks, self);
  self.var_cffdd9da0431123b = undefined;
  return quest_oninit();
}

function function_62d7554f9f5e5e6f(var_267793167a94cafb, splashref, voiceref, endstate, prefixoverride) {
  teamname = self.team;
  playersonteam = teams::getteamdata(teamname, "players");
  namespace_521b355ce75f6eac::function_d1b64cc585b2c96d(playersonteam);

  foreach(player in playersonteam) {
    self.domflag disablescriptableplayeruse(player);
  }

  if(var_267793167a94cafb) {
    params = spawnStruct();
    params.intvar = 0;
    br_contract_manager::function_5c7e547ccc13711b(splashref, params);
    level thread br_public::brleaderdialogteam(voiceref, teamname, 1, 2, undefined, prefixoverride);
  }

  thread quest_complete(0, undefined, endstate);
}

function function_dd72e973244442d1(teamname) {
  if(self.ended) {
    return;
  }

  self.ended = 1;
  missionid = br_contract_manager::getquestindex("intel_upload");
  br_contract_manager::function_ba80ad6a1d946b85(8, missionid, self.capturingplayer, teamname);

  if(game_utility::getgametype() == "plunder") {
    level thread br_public::brleaderdialogteam("mission_intel_success_generic", teamname, 1, 2, undefined);
  } else {
    level thread br_public::brleaderdialogteam("mission_intel_success", teamname, 1, 2, undefined, "dx_br_jpbm_");
  }

  forwardvector = anglesToForward(self.var_cffdd9da0431123b.angles);
  self.rewardorigin = self.var_cffdd9da0431123b.origin + forwardvector * 20;
  self.rewardangles = self.var_cffdd9da0431123b.angles + (0, -100, 0);
  self.result = "success";

  if(getdvarint(@ "hash_8c8552d204629dda", 1)) {
    var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_quest_intel");

    if(isDefined(var_f67995529827f79.spawnlistname) && isDefined(var_f67995529827f79.spawncount)) {
      var_172c0b3fd116d7df = var_f67995529827f79.spawnlistname;
      spawncount = var_f67995529827f79.spawncount;
      spawnoptions = common_item::function_65c7b093a7001815(self.rewardorigin, self.rewardangles);
      common_item::function_38cde6a6acb68ea6(var_172c0b3fd116d7df, spawncount, spawnoptions);
    }
  }

  br_contract_manager::function_7864d8f2e3f3454b(self, undefined, teamname);
}

function function_1be7c59a593161bc(contract, instance, team) {
  playersonteam = teams::getteamdata(team, "players");
  contract namespace_521b355ce75f6eac::function_d1b64cc585b2c96d(playersonteam);

  foreach(player in playersonteam) {
    contract.domflag disablescriptableplayeruse(player);
  }

  rewards = contract br_contract_manager::function_7d7e225a8f9c9222("intel", self.var_cffdd9da0431123b, team, contract, contract.capturingplayer.sessionsquadid);

  if(isDefined(rewards["plunder"])) {
    splashref = br_contract_manager::function_7c9586992cf68ed1("br_intel_quest_complete");
    contract br_contract_manager::function_1f816e3c3465df7e(splashref, br_contract_manager::function_e01c7810f3c75f0b("intel"), rewards["plunder"]);
  }

  waitframe();
  contract thread quest_complete(1, rewards, "Win");
}

function quest_complete(success, rewards, endstate) {
  self notify(#"hash_b34b1493e2094a8f");
  self.ended = 1;
  wait 1;
  self.objectiveiconid = self.objidnum;
  br_contract_manager::deletequestobjicon();
  br_contract_manager::endcontract(success, rewards, undefined, undefined, endstate);
}

function function_88679453542a90b3() {
  if(self.uploading && self.var_cffdd9da0431123b.domflag.playersintrigger.size > 0) {
    wait 5;
    br_contract_manager::function_a21d0af31443edfc();
    return;
  }

  function_62d7554f9f5e5e6f(1, "br_intel_quest_timer_expired", "mission_intel_time_expired", "Time", "dx_br_jpbm_");
}

function intel_start() {
  uploadstruct = self.var_cffdd9da0431123b;
  teamname = self.team;
  self.curorigin = uploadstruct.domflag.origin;
  self.offset3d = (0, 0, 50);
  gameobjects::requestid(1, 1, undefined, 1);
  uploadstruct.curorigin = uploadstruct.domflag.origin;
  uploadstruct.offset3d = (0, 0, 50);
  uploadstruct gameobjects::requestid(1, 1, undefined, 1);
  self.icon = uploadstruct.objidnum;
  iconposition = self.var_cffdd9da0431123b.domflag.origin + (0, 0, 70);
  function_cfe556c3aff74830(teamname, iconposition, self);
  uploadstruct function_cfe556c3aff74830(teamname, iconposition, self);
  objective_removeallfrommask(self.objidnum);
  thread br_contract_manager::function_b6def068f44f04c9(self.objidnum, teamname);
  objidpoolmanager::function_eb808b97701a4793(self.icon);
  thread br_contract_manager::function_d2646c7b2b23ae4b("secure_intel_assigned", teamname, self.squadindex);
  splashref = br_contract_manager::function_7c9586992cf68ed1("br_intel_quest_start_team");
  level thread br::teamsplashbr(splashref, self.var_fe0156f1cf4e5f41, teamname);
  players = teams::getteamdata(teamname, "players");

  foreach(player in players) {
    uploadstruct.domflag enablescriptableplayeruse(player);
  }
}

function function_6b36963acf6ab2f0(f_delay) {
  level endon(#"game_ended");

  if(f_delay > 0) {
    wait f_delay;
  }

  if(isDefined(self.harddrive)) {
    self.harddrive freescriptable();
  }

  self freescriptable();
}

function function_cfe556c3aff74830(teamname, pos, contract) {
  if(isDefined(self.objidnum) && self.objidnum != -1) {
    objective_icon(self.objidnum, "ui_map_icon_obj_intel");
    objective_position(self.objidnum, pos);
    util_addteamtomask(teamname, self.objidnum);
    objective_showtoplayersinmask(self.objidnum);
    function_59c2c5d8363fbea0(self.objidnum, 1);
    br_contract_manager::function_9b8e4487dc719615(self.objidnum, contract);
  }
}

function function_c00010b72e1e86e(var_b7aa92c3b872e5e0) {
  var_5b2484ad2b78df1e = [];

  foreach(domnode in level.var_64e0d23b779b74bd.var_6634648543763933) {
    if(utility::is_origin_in_area_swap(domnode.origin, var_b7aa92c3b872e5e0.swapname, var_b7aa92c3b872e5e0.swapstate)) {
      if(isDefined(domnode.tasks)) {
        foreach(task in domnode.tasks) {
          if(isDefined(task.tablet)) {
            task.tablet thread br_contract_manager::tablethide(1);
          }
        }
      }

      continue;
    }

    var_5b2484ad2b78df1e[var_5b2484ad2b78df1e.size] = domnode;
  }

  level.var_64e0d23b779b74bd.var_6634648543763933 = var_5b2484ad2b78df1e;
}

function function_90c10eb47a505c3d() {
  domflag = self;

  if(isDefined(domflag.tasks)) {
    foreach(task in domflag.tasks) {
      if(isDefined(task)) {
        task function_62d7554f9f5e5e6f(0, undefined, "mission_gen_fail", "AreaSwap");
      }
    }
  }

  return true;
}

function util_addteamtomask(team, objidnum) {
  players = teams::getteamdata(team, "players");

  foreach(player in players) {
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
}

function function_770592421419b1f8() {
  if(utility::issharedfuncdefined(#"hash_97364f01729b3a1b", #"hash_b385c494c79a3518")) {
    return utility::callsharedfunc(#"hash_97364f01729b3a1b", #"hash_b385c494c79a3518");
  }

  var_140fa937a2babda9 = [];

  if(getdvarint(@ "hash_1e2961625b57e559", 1)) {
    var_140fa937a2babda9 = utility::getStructArray("intel_upload_station", "targetname");
  }

  return var_140fa937a2babda9;
}

function function_b868b993c32b1cdc(origin, angles) {
  s_domnode = spawnStruct();
  s_domnode.origin = origin;
  s_domnode.angles = angles;
  return s_domnode;
}

function function_a9ecaaeb2d35b0de() {
  flags::gameflagwait("prematch_fade_done");

  foreach(domnode in level.var_64e0d23b779b74bd.var_6634648543763933) {
    v_origin = getgroundposition(domnode.origin, 1);
    var_2a21be5f74f73c3d = domnode.angles ?? (0, 0, 0);
    domnode.angles = var_2a21be5f74f73c3d;

    if(!isDefined(domnode.domflag)) {
      domnode.domflag = spawnscriptable("dmz_upload_station", v_origin, var_2a21be5f74f73c3d);
    }

    foreach(player in level.players) {
      domnode.domflag disablescriptableplayeruse(player);
    }

    domnode.domflag utility::function_8a74027bdea84771(&function_90c10eb47a505c3d);
  }
}

function function_2512abe0a6251425(params) {
  foreach(node in level.var_64e0d23b779b74bd.var_6634648543763933) {
    node.circletimeline = undefined;
  }
}

function function_69684449e1be07f1() {
  if(utility::issharedfuncdefined(#"hash_97364f01729b3a1b", #"hash_feb98380111c186f")) {
    return utility::callsharedfunc(#"hash_97364f01729b3a1b", #"hash_feb98380111c186f");
  }

  level.var_64e0d23b779b74bd.var_6634648543763933 = arrayrandomize(level.var_64e0d23b779b74bd.var_6634648543763933);
  bestnode = undefined;
  bestdist = level.var_64e0d23b779b74bd.uploadmaxdist;

  foreach(node in level.var_64e0d23b779b74bd.var_6634648543763933) {
    dist = distance2d(node.origin, self.origin);

    if(dist > level.var_64e0d23b779b74bd.uploadmaxdist) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_e34b2a712c85d8c6 = 0;
      var_baa7342c2419df11 = br_circle_util::function_472c93858e491e0a(self.origin);
      var_b5eefdf655fda772 = br_circle_util::function_b880c0f9998fdd69(var_baa7342c2419df11);

      if(!isDefined(node.circletimeline)) {
        node.circletimeline = br_circle_util::function_472c93858e491e0a(node.origin);
      }

      var_e34b2a712c85d8c6 = br_circle_util::function_b880c0f9998fdd69(node.circletimeline);

      if(var_e34b2a712c85d8c6 < var_b5eefdf655fda772) {
        continue;
      }

      traveltime = dist / 190;
      var_e34b2a712c85d8c6 -= traveltime;

      if(var_e34b2a712c85d8c6 < level.var_64e0d23b779b74bd.var_540b35ff024488bc) {
        continue;
      }
    }

    var_ac99ac222f6bbc72 = 0;

    if(dist < level.var_64e0d23b779b74bd.var_eb723a22c7cf137a) {
      if(dist < level.var_64e0d23b779b74bd.var_9936158482814194) {
        var_ac99ac222f6bbc72 = level.var_64e0d23b779b74bd.var_9936158482814194 - dist;
      }
    } else {
      var_ac99ac222f6bbc72 = dist - level.var_64e0d23b779b74bd.var_eb723a22c7cf137a;
    }

    if(var_ac99ac222f6bbc72 < bestdist) {
      bestdist = var_ac99ac222f6bbc72;
      bestnode = node;

      if(var_ac99ac222f6bbc72 <= 0) {
        break;
      }
    }
  }

  return bestnode;
}

function function_4cf1fce206ba178d(instance, part, state, useplayer, bautouse, usestring) {
  thread namespace_521b355ce75f6eac::function_4e8dc6340f8b0f35(instance, part, state, useplayer, bautouse, usestring);
}

function intel_resetusability(instance, interactingteam) {
  foreach(player in level.players) {
    instance disablescriptableplayeruse(player);
  }

  foreach(task in instance.tasks) {
    if(isDefined(interactingteam)) {
      if(task.team == interactingteam) {
        continue;
      }
    }

    var_35c88b61b980ff6f = teams::getteamdata(task.team, "players");

    foreach(player in var_35c88b61b980ff6f) {
      instance enablescriptableplayeruse(player);
    }
  }
}

function function_de65d168129f33b1(team, domflag, objidnum, var_26bed3ffa847916f) {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  objidpoolmanager::objective_set_play_intro(objidnum, 0);

  while(true) {
    playersonteam = teams::getteamdata(team, "players");

    foreach(player in playersonteam) {
      if(!player player::isreallyalive()) {
        continue;
      }

      if(player br_public::isplayerinorgoingtogulag()) {
        continue;
      }

      if(isDefined(objidnum) && objidnum != -1) {
        objidpoolmanager::objective_playermask_addshowplayer(objidnum, player);
        objective_disableping(var_26bed3ffa847916f, 0);
      }
    }

    foreach(player in domflag.playersintrigger) {
      if(!isDefined(player)) {
        continue;
      }

      if(player.team == team) {
        objidpoolmanager::objective_playermask_hidefrom(objidnum, player);
        objective_disableping(var_26bed3ffa847916f, 1);
        calloutmarkerping::function_73084f64fa34a5a8(objidnum);
      }
    }

    waitframe();
  }
}

function function_c2e3a06957dae2bd(instance, testteam) {
  playersonteam = teams::getteamdata(testteam, "<dev string:x2b>");
  useplayer = undefined;

  foreach(player in playersonteam) {
    if(isbot(player)) {
      useplayer = player;
    }
  }

  wait 2;
  namespace_521b355ce75f6eac::function_4e8dc6340f8b0f35(instance, "<dev string:x33>", "<dev string:x46>", useplayer, 1, undefined);
}

function function_a73abbf701ed0ec5() {
  waitframe();

  foreach(domnode in level.var_64e0d23b779b74bd.var_6634648543763933) {
    domnode thread function_f0186e6cdb726a71();
  }
}

function function_f0186e6cdb726a71() {
  level endon(#"game_ended");
  game_utility::questcircle_create("<dev string:x4d>", self.origin, 1000);
  game_utility::questcircle_showtoall();

  while(true) {
    print3d(self.origin, "<dev string:x58>", (1, 1, 1), 1, 1, 1, 1);
    waitframe();
  }
}

# /