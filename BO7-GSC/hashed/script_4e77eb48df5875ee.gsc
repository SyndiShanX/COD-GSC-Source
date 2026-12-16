/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_4e77eb48df5875ee.gsc
**********************************************/

#using script_15cfcb3ef3b9c20b;
#using script_58fe895fd0fbe620;
#using scripts\common\scriptable;
#using scripts\common\utility;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\dmz_task_utils;
#using scripts\mp\hud_message;
#using scripts\mp\music_and_dialog;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\teams;

#namespace namespace_a931d21c1ce06e44;

function getcontractdata(data) {
  level.demoprops = spawnStruct();
  level.demoprops.contracttime = getdvarint(@ "hash_fde84813012bba7d", 300);
  level.demoprops.explodetime = getdvarint(@ "hash_8d4d8d285e849ccb", 45);
  level.demoprops.planttime = getdvarint(@ "hash_e64f2457394ee5fb", 5);
  level.demoprops.defusetime = getdvarint(@ "hash_6802c4a92950d2e6", 5);
  assert(isDefined(game["<dev string:x24>"]));
  game["dialog"]["mission_dom_accept"] = "mission_mission_dom_accept_secure";
  game["dialog"]["mission_dom_success"] = "mission_mission_dom_success";
  level._effect["samsite_bomb_explosion"] = loadfxasset("vfx_iw8_mp_gamemode_search_bombsite_destroy");
  potentialnodes = utility::array_randomize(utility::getStructArray("dmz_supply_site", "script_noteworthy"));
  var_ac8d3d93754630a = [];

  foreach(node in potentialnodes) {
    if(!isDefined(var_ac8d3d93754630a[node.script_poi])) {
      var_ac8d3d93754630a[node.script_poi] = [];
    }

    var_ac8d3d93754630a[node.script_poi][var_ac8d3d93754630a[node.script_poi].size] = node;
  }

  level.var_6e4e8935bb1a0162 = [];

  foreach(arr in var_ac8d3d93754630a) {
    foreach(node in arr) {
      if(node.inuse) {
        continue;
      }

      foreach(othernode in arr) {
        if(node == othernode) {
          continue;
        }

        if(othernode.inuse) {
          continue;
        }

        distance = distancesquared(node.origin, othernode.origin);

        if(distance < 4000000 || distance > 144000000) {
          continue;
        }

        node.end = othernode;
        node.inuse = 1;
        othernode.inuse = 1;
        level.var_6e4e8935bb1a0162[level.var_6e4e8935bb1a0162.size] = node;
      }
    }
  }

  scriptable::scriptable_addusedcallback(&function_f4070b023a4709ce);
  data.funcs["onInit"] = &demo_oninit;
  data.funcs["onTeamAssigned"] = &demo_onteamassigned;
}

function function_d9ab036c7851235c(node) {
  self.node = node;
  self.end = self.node.end;
  self.node.task = self;
  self.end.task = self;
  level.var_6e4e8935bb1a0162 = arrayremove(level.var_6e4e8935bb1a0162, self.node);
  self.node namespace_996bfb64308a48f2::function_bea22afc0c03cf03();
  self.end namespace_996bfb64308a48f2::function_bea22afc0c03cf03();
}

function demo_oninit() {
  placement = self.tablet function_36c9758737e0c0b4();
  self.bombsplanted = 0;
  self.bombsexploded = 0;

  if(!isDefined(placement)) {
    return false;
  }

  function_d9ab036c7851235c(placement);
  return true;
}

function demo_onteamassigned() {
  br_contract_manager::function_87e10a6e85d45d58("br_demo_first");
  time = br_contract_manager::function_2f14979bf83bc3db(level.demoprops.contracttime);

  if(!isDefined(self.node)) {
    placement = self.tablet function_36c9758737e0c0b4();

    if(!isDefined(placement)) {
      return;
    }

    function_d9ab036c7851235c(placement);
  }

  self.curorigin = self.node.origin;
  self.offset3d = (0, 0, 100);
  gameobjects::requestid(1, 1, undefined, 1);
  objidpoolmanager::update_objective_icon(self.objidnum, "ui_map_icon_obj_bomb_collect");
  var_cb34383eb0b8e0a6 = sortbydistance([self.node, self.end], self.tablet.origin)[0];
  objective_position(self.objidnum, var_cb34383eb0b8e0a6.origin + self.offset3d);
  function_b2dd044fb8b02ec6();
  thread function_97c744a041998ce(time);
  self.node dmz_task_utils::function_ca73a4f7b8d7aacb("Hostage_Dmz", self.node.origin, 1000);
  self.end dmz_task_utils::function_ca73a4f7b8d7aacb("Hostage_Dmz", self.end.origin, 1000);
  playersonteam = teams::getteamdata(self.team, "players");
  br_contract_manager::function_87e10a6e85d45d58("br_demo_first");

  foreach(player in playersonteam) {
    player thread hud_message::showsplash("br_demolition_quest_start_team");
    self.node dmz_task_utils::function_6277bd2a0d5a28b9(player);
    self.end dmz_task_utils::function_6277bd2a0d5a28b9(player);
  }

  level thread br_public::brleaderdialogteam("mission_dom_accept", self.team, 1);
  self.node thread function_b2dcf4717db32886();
  self.end thread function_b2dcf4717db32886();
}

function function_4219d1140aa53330(success) {
  if(self.ended) {
    return;
  }

  self.ended = 1;
  self notify(#"hash_b34b1493e2094a8f");
  gameobjects::releaseid();
  self.node namespace_996bfb64308a48f2::cleanupbombsite();
  self.end namespace_996bfb64308a48f2::cleanupbombsite();
  wait level.contractmanager.var_dc52ccd301b92f4f ?? 0.3;
  br_contract_manager::endcontract(success);
}

function function_97c744a041998ce(time) {
  self endon(#"hash_b34b1493e2094a8f");
  level endon(#"game_ended");
  waitframe();
  br_contract_manager::function_3fbbc67df36be7bb(time);
  wait time;
  params = spawnStruct();
  params.intvar = 0;
  br_contract_manager::function_5c7e547ccc13711b("br_demolition_quest_timer_expired", params);
  level thread br_public::brleaderdialogteam("mission_gen_fail", self.team, 1);
  thread function_4219d1140aa53330(0);
}

function function_b2dcf4717db32886() {
  namespace_996bfb64308a48f2::function_d84ad5ba8f4cdd78();
  self waittill(#"bomb_planted");
  self.task.bombsplanted++;
  playersonteam = teams::getteamdata(self.task.team, "players");

  if(self.task.bombsplanted == 2) {
    overlord::function_be2d6dc71f97faa6("demolition_second_plant", self.plantplayer.team);
    objective_position(self.task.objidnum, self.plantedbomb.origin + (0, 0, 50));
    self.task br_contract_manager::function_9566ff59d4afcce6("br_demo_defend");
  } else if(self.task.bombsplanted == 1) {
    overlord::function_be2d6dc71f97faa6("demolition_first_plant", self.plantplayer.team);
    node = self == self.task.node ? self.task.end : self.task.node;
    objective_position(self.task.objidnum, node.origin + self.task.offset3d);
    self.task br_contract_manager::function_9566ff59d4afcce6("br_demo_second");
  }

  namespace_996bfb64308a48f2::function_f7ecfb4306cc27de();
  thread function_4fa9d4ccef306c1f();
  thread function_138f33fd69cd808a(level.demoprops.explodetime);
}

function function_4fa9d4ccef306c1f() {
  level endon(#"game_ended");
  self.task endon(#"hash_b34b1493e2094a8f");
  self endon(#"bomb_exploded");
  self waittill(#"bomb_defused");
  self.scriptable freescriptable();
  defuseteam = self.defuseplayer.team;
  defusesquad = self.defuseplayer.sessionsquadid;
  thread overlord::function_be2d6dc71f97faa6("demolition_defused_others", defuseteam, 1.5);
  thread music_and_dialog::dmz_activity_win(teams::getteamdata(defuseteam, "players"));
  planterteam = self.task.team;
  thread overlord::function_be2d6dc71f97faa6("demolition_defused", planterteam, 1.5);
  thread music_and_dialog::dmz_activity_lose(teams::getteamdata(planterteam, "players"));
  params = spawnStruct();
  missionid = br_contract_manager::getquestindex("br_demo_first");
  rewards = self.task br_contract_manager::function_7d7e225a8f9c9222("demo", undefined, defuseteam, self.task.tablet, defusesquad);

  if(isDefined(rewards[0])) {
    self.task br_contract_manager::function_1f816e3c3465df7e("br_demolition_quest_complete", br_contract_manager::function_e01c7810f3c75f0b("demo"), rewards[0], undefined, undefined, defuseteam, defusesquad);
  }

  self.task br_contract_manager::function_1f816e3c3465df7e("br_demolition_quest_failure", br_contract_manager::function_e01c7810f3c75f0b("demo"), 0);
  self.task br_contract_manager::function_ba80ad6a1d946b85(8, missionid, self.defuseplayer);
  level thread br_public::brleaderdialogteam("mission_dom_success", defuseteam, 1, 1);
  self.task thread function_4219d1140aa53330(0);
  wait 10;
  self.plantedbomb delete();
}

function private function_138f33fd69cd808a(time) {
  level endon(#"game_ended");
  self.task endon(#"hash_b34b1493e2094a8f");
  self endon(#"bomb_defused");
  namespace_996bfb64308a48f2::function_51fae156c80324e1(time);
  namespace_996bfb64308a48f2::function_631a5aeec9fb814a();
  wait 0.1;
  self.task.bombsexploded++;
  namespace_996bfb64308a48f2::cleanupbombsite();
  team = self.task.team;

  if(self.task.bombsexploded == 2) {
    thread overlord::function_be2d6dc71f97faa6("demolition_second_exploded", team, 1.5);
    thread music_and_dialog::dmz_activity_win(teams::getteamdata(team, "players"));
    missionid = br_contract_manager::getquestindex("br_demo_first");
    rewards = self.task br_contract_manager::function_7d7e225a8f9c9222("demo");

    if(isDefined(rewards[0])) {
      self.task br_contract_manager::function_1f816e3c3465df7e("dmz_demo_win", br_contract_manager::function_e01c7810f3c75f0b("demo"), rewards[0]);
    }

    self.task br_contract_manager::function_ba80ad6a1d946b85(8, missionid, self.plantplayer);
    level thread br_public::brleaderdialogteam("mission_dom_success", self.task.team, 1, 1);
    self.task thread function_4219d1140aa53330(1);
    return;
  }

  if(self.task.bombsexploded == 1) {
    thread overlord::function_be2d6dc71f97faa6("demolition_first_exploded", team, 1.5);
    self.task br_contract_manager::function_5c7e547ccc13711b("dmz_demo_first_explosion");
  }
}

function function_f4070b023a4709ce(instance, part, state, player, bautouse, usestring) {
  if(part != "dmz_supply_site") {
    return;
  }

  if(state == "usable") {
    instance setscriptablepartstate("dmz_supply_site", "unusable");
    node = instance.node;

    if(node.planting) {
      return;
    }

    node.planting = 1;
    bomb = namespace_996bfb64308a48f2::function_183e57e00b1d1dd0(player);
    thread dmz_task_utils::task_watchcancel(node, node, player);
    buttontime = 0;

    while(buttontime < level.demoprops.planttime) {
      if(node.cancel || !isalive(player) || player.fauxdeath) {
        node.planting = 0;
        namespace_996bfb64308a48f2::function_915debdf87f515ac(player, bomb);
        instance setscriptablepartstate("dmz_supply_site", "usable");
        return;
      }

      buttontime += level.framedurationseconds;
      waitframe();
    }

    namespace_996bfb64308a48f2::function_915debdf87f515ac(player, bomb);
    bombent = spawn("script_model", player.origin);
    bombent setModel("offhand_2h_wm_briefcase_bomb_v0");
    bombent.visuals = [];
    bombent.visuals[0] = spawn("script_model", player.origin);
    bombent.visuals[0] setModel("tag_origin");
    bombent.curorigin = bombent.origin;
    bombent.offset3d = (0, 0, 15);
    bombent.safeorigin = bombent.origin;
    bombent.trigger = spawnStruct();
    bombent.objidnum = -1;
    bombent gameobjects::setdropped(undefined, undefined);
    node.plantedbomb = bombent;
    node.plantedbomb.node = node;
    node.bombplanted = 1;
    node.plantplayer = player;
    node notify(#"bomb_planted");
    return;
  }

  if(state == "defusable") {
    instance setscriptablepartstate("dmz_supply_site", "unusable");
    node = instance.node;

    if(node.defusing) {
      return;
    }

    node.defusing = 1;
    node.plantedbomb hide();
    bomb = namespace_996bfb64308a48f2::function_183e57e00b1d1dd0(player);
    thread dmz_task_utils::task_watchcancel(node, node, player);
    buttontime = 0;

    while(buttontime < level.demoprops.defusetime) {
      if(node.cancel || !isalive(player) || player.fauxdeath) {
        node.defusing = 0;
        namespace_996bfb64308a48f2::function_915debdf87f515ac(player, bomb);
        node.plantedbomb show();
        instance setscriptablepartstate("dmz_supply_site", "defusable");
        return;
      }

      buttontime += level.framedurationseconds;
      waitframe();
    }

    node notify(#"bomb_defused");
    node.defuseplayer = player;
    namespace_996bfb64308a48f2::function_915debdf87f515ac(player, bomb);
    node.plantedbomb show();
  }
}

function function_36c9758737e0c0b4() {
  var_b5eefdf655fda772 = br_circle::getmintimetillpointindangercircle(self.origin);
  placement = undefined;
  bestlocindex = undefined;
  var_49bdf85b1540dcb2 = 24000;

  foreach(i, node in level.var_6e4e8935bb1a0162) {
    dist = distance2d(node.origin, self.origin);

    if(dist > var_49bdf85b1540dcb2) {
      continue;
    }

    if(!level.br_circle_disabled) {
      var_4d410ddbe3d207be = br_circle::getmintimetillpointindangercircle(node.origin);

      if(var_4d410ddbe3d207be < var_b5eefdf655fda772) {
        continue;
      }

      traveltime = dist / 190;
      var_4d410ddbe3d207be -= traveltime;

      if(var_4d410ddbe3d207be < 30) {
        continue;
      }

      var_ac99ac222f6bbc72 = 0;

      if(dist < 8000) {
        if(dist < 6000) {
          var_ac99ac222f6bbc72 = 6000 - dist;
        }
      } else {
        var_ac99ac222f6bbc72 = dist - 8000;
      }

      if(var_ac99ac222f6bbc72 < var_49bdf85b1540dcb2) {
        var_49bdf85b1540dcb2 = var_ac99ac222f6bbc72;
        bestlocindex = i;
        placement = node;

        if(var_ac99ac222f6bbc72 <= 0) {
          break;
        }
      }
    }
  }

  return placement;
}

function function_b2dd044fb8b02ec6() {
  objective_showtoplayersinmask(self.objidnum);
  objective_removeallfrommask(self.objidnum);

  foreach(player in teams::getteamdata(self.team, "players")) {
    if(!player br_public::isplayeringulag()) {
      objective_addclienttomask(self.objidnum, player);
    }
  }
}