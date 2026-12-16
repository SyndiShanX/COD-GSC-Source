/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_241ff3c86d02a28d.gsc
**********************************************/

#using script_1069786fefca321e;
#using scripts\mp\agents\agent_utils.gsc;
#using script_5c65d346ac65390c;
#using scripts\anim\dialogue;
#using scripts\common\anim;
#using scripts\common\cap;
#using scripts\common\elevator;
#using scripts\common\script;
#using scripts\common\scriptable;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\common\vehicle_paths;
#using scripts\mp\ai_behavior;
#using scripts\mp\ai_fortress;
#using scripts\mp\ai_mp_controller;
#using scripts\mp\anim;
#using scripts\mp\gameobjects;
#using scripts\mp\gametypes\activity_manager;
#using scripts\mp\gametypes\br_contract_manager;
#using scripts\mp\gametypes\br_dmz_extract;
#using scripts\mp\gametypes\common;
#using scripts\mp\gametypes\dmz_audio;
#using scripts\mp\gametypes\dmz_logging;
#using scripts\mp\gametypes\dmz_task_utils;
#using scripts\mp\gametypes\rescue;
#using scripts\mp\hud_message;
#using scripts\mp\juggernaut;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\outofbounds;
#using scripts\mp\poi;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\inventory;
#using scripts\mp\utility\inventory_utility;
#using scripts\mp\utility\killstreak;
#using scripts\mp\utility\killstreak_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\teams;

#namespace namespace_87e5a35991b973ad;

function dmztask_getspawndata(data) {
  level.var_36fa653c46fe3937 = spawnStruct();
  level.var_36fa653c46fe3937.circleradius = getdvarint(@ "hash_d2585ec2c64a9f34", 300);
  level.var_36fa653c46fe3937.var_c02f826e26b0d217 = getdvarint(@ "hash_1d6b7e1f5eab0397", 700);
  level.var_36fa653c46fe3937.bombtimer = getdvarfloat(@ "hash_5670ae3dc42b22ff", 50);
  level.var_36fa653c46fe3937.disarmtime = getdvarfloat(@ "hash_11c996694ec6bc7d", 3);
  level.var_36fa653c46fe3937.blockplayerdamage = getdvarint(@ "hash_152094cca50e086", 1);
  level.var_36fa653c46fe3937.var_dc17b34507b46909 = getdvarfloat(@ "hash_4f66fa15a2fb52a5", 750);
  initanims();
  level._effect["hostage_bomb_explosion"] = loadfxasset("vfx_iw8_mp_gamemode_search_bombsite_destroy");
  scriptable::scriptable_addusedcallbackbypart("dmz_hostage", &function_8c08a3b490c17a5c);
  activity_manager::function_f61a1f535aab4194(data, &function_337729b0af92543, function_1c864efef16c49da());
}

function function_746bdfc760ec9b18() {
  return utility::getStructArray("<dev string:x24>", "<dev string:x32>");
}

function function_337729b0af92543(mission, node) {
  task = dmz_task_utils::task_create(mission);
  task.funcs["onInit"] = &function_43b993eacaa3b5d9;
  task.funcs["onPlayerJoined"] = &function_104afe24050f8db;
  task.funcs["onPlayerRemoved"] = &function_a4f4949986ba3cfa;
  task.funcs["onTeamAssigned"] = &function_36ef053a1f11efe6;
  task.funcs["onTeamStart"] = &function_9ec8962c0cc2104e;
  task.funcs["onCancel"] = &function_df6b643c7a591ed9;
  task.ref = "dmz_hostage";
  task.refindex = br_contract_manager::getquesttableindex(task.ref);
  task.node = node;
  fort = ai_fortress::function_a342bb675c7cb16e(node.origin, "hostage_forts");
  ai_fortress::function_d9f4f0632c1968e(fort, "hostage_door");
  ai_fortress::function_a40880395f853edc(fort, 0, 1, 0, 0, undefined, undefined, undefined, undefined, 1, 0);
  task.fort = fort;
  task.helinode = node.helinode;
  node.helinode.info = br_dmz_extract::function_bdfb03bd8abf37a1(node.helinode, 0);
  return task;
}

function function_43b993eacaa3b5d9() {
  self.activity.origin = self.node.origin;
  self.node.inuse = 1;
  circlelocation = dmz_task_utils::function_c7ccd46fc59f189d(self.fort.origin, level.var_36fa653c46fe3937.circleradius);
  dmz_task_utils::function_13fe84cb824c72a8("Hostage_Dmz", [circlelocation], level.var_36fa653c46fe3937.circleradius + level.var_36fa653c46fe3937.var_c02f826e26b0d217);
  self.curorigin = circlelocation;
  self.offset3d = (0, 0, 750);
  dmz_task_utils::function_b3476f99a8e21fa2(self.curorigin + self.offset3d, "rescue");
  objidpoolmanager::objective_set_play_intro(self.icon, 1);
  objidpoolmanager::objective_set_play_outro(self.icon, 0);
  self.door_opened = 0;
  self.activitykey = "hostage" + gettime();
  dmztask_lockdoors();
  function_318298d49322cf35();

  if(!isDefined(self.hostage)) {
    dmztask_cleanup();
    dmz_task_utils::task_ended();
    return;
  }

  function_be1cf3944aef242a();

  thread debughostage();
}

function function_104afe24050f8db(player) {
  player.activitykey = self.activitykey;
  players = teams::getteamdata(player.team, "players");

  if(!isDefined(self.bombexploded)) {
    self.instance enablescriptableplayeruse(player);
    return;
  }

  if(isDefined(self.carryingplayer)) {
    self.instance disablescriptableplayeruse(player);
    return;
  }

  self.instance enablescriptableplayeruse(player);
}

function function_a4f4949986ba3cfa(player) {
  player.activitykey = undefined;

  if(self.carryingplayer == player) {
    drophostage(1);
  }

  self.instance disablescriptableplayeruse(player);
}

function function_36ef053a1f11efe6(teamname) {
  dmz_task_utils::task_showsplashtoteam("dmz_hostage_assigned", teamname);
  dmz_task_utils::function_18b83232055b1325(teamname);
  dmz_task_utils::function_44b2bf42bbc07d05(teamname);
  players = teams::getteamdata(teamname, "players");
  self.instance setscriptablepartstate("dmz_hostage", "usable", 0);

  foreach(player in level.players) {
    self.instance disablescriptableplayeruse(player);
  }

  foreach(player in players) {
    self.instance enablescriptableplayeruse(player);
  }

  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_ca007b31cbd9eb83", teamname);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_hostage_start", 1.5, "dmz_hostage_start_classic");
  thread function_a77a72a914195a57(teamname);

  if(getdvarint(@ "hash_74041777d8dfea42", 0) == 1) {
    function_b348f2db945fff04();
  }
}

function function_9ec8962c0cc2104e(teamname) {
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_d373f2a7a46945c3", teamname, 2);
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_hostage_approach", 0);
}

function function_df6b643c7a591ed9(teamname) {
  self.failure = 1;
  dmztask_cleanup();

  if(isDefined(self.carryingplayer)) {
    thread drophostage(1);
  }

  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_hostage_rescue_failed", 1, "dmz_hostage_rescue_failed_classic");
  dmz_task_utils::task_ended();
}

function dmztask_cleanup() {
  if(self.completed) {
    return;
  }

  self.completed = 1;

  if(!self.skipcontract) {
    if(isDefined(self.shownplayers)) {
      foreach(player in self.shownplayers) {
        objidpoolmanager::function_6ac40386d1cd0d9a(self.icon, player);
      }
    }

    dmz_task_utils::function_e23cad864e9e2023();
    dmz_task_utils::function_3ff46488beb193c7();
  }

  if(isDefined(self.instance)) {
    self.instance freescriptable();
  }

  if(isDefined(self.heli) && isDefined(self.heli.var_77f46a6090b89414)) {
    foreach(player in self.heli.var_77f46a6090b89414) {
      player br_dmz_extract::function_ef11b325984b4fa0();
    }
  }

  if(!self.skipcontract) {
    dmz_task_utils::function_2f96219ec7ea4fe9(self.teams[0]);
  }
}

function function_18ab4afb1d91eacc(teamname) {
  dmztask_cleanup();

  if(!self.skipcontract) {
    if(isDefined(teamname)) {
      utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_46caca1c723e65f3", teamname, 2);
      dmz_task_utils::function_c64a66646904bc1("dmz_hostage_exfilled", "hostage", self.activity.cashreward, teamname);
      dmz_task_utils::function_e533421ccebd7d79(teamname);
      dmz_audio::function_32ff837bc21a4833(teamname, "", 0);
    } else if(isDefined(self.teams[0])) {
      dmz_audio::function_32ff837bc21a4833(self.teams[0], "dmz_hostage_rescue_failed", 0, "dmz_hostage_rescue_failed_classic");
    }

    dmz_task_utils::task_ended(teamname);
  }
}

function dmztask_lockdoors() {
  foreach(door in self.fort.lockeddoors) {
    door.task = self;
    door scriptabledoorclose();
    door.activitykey = self.activitykey;
    door.var_fd6a9fa1008c262 = 1;

    dmz_logging::function_da3c97d1c3fcb277("<dev string:x3d>", self.activity.name, undefined, undefined, undefined, undefined, self.activity.script_poi, door.origin);
  }

  ai_fortress::function_39b5f3f3ab7d820b(self.fort, undefined, &function_1007c638ae97eff9);
}

function function_1007c638ae97eff9(door, player) {
  if(isDefined(door.task)) {
    if(door.node.script_noteworthy == "lockMe") {
      door thread function_ac12d70d53dad798();
    }
  }
}

function function_ac12d70d53dad798() {
  while(self scriptabledoorisclosed()) {
    waitframe();
  }

  self.task.door_opened = 1;
}

function function_a77a72a914195a57(teamname) {
  self endon(#"task_ended");
  self endon(#"hash_8556e1de64342ce1");

  while(!self.door_opened) {
    waitframe();
  }

  self.hostage.invulnerable = undefined;
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_8d29b19472df6acf", teamname);
  self.state = "player_entered_building";
  thread function_20020bc336f5fabf(teamname);
}

function private function_20020bc336f5fabf(teamname) {
  if(self.aborttimer || isDefined(self.bombexploded) && !self.bombexploded) {
    return;
  }

  self endon(#"task_ended");
  self endon(#"hash_8556e1de64342ce1");

  if(self.var_932865855e26e3b4) {
    return;
  }

  self.var_932865855e26e3b4 = 1;
  timer = level.var_36fa653c46fe3937.bombtimer;
  dmz_audio::function_32ff837bc21a4833(teamname, "dmz_hostage_breach", 1, "dmz_hostage_breach_classic");
  thread function_c8b15501849a4f19(timer);
  objidpoolmanager::objective_set_show_progress(self.icon, 1);
  bombexploded = explode_bomb(timer);

  if(isDefined(bombexploded)) {
    self.bombexploded = bombexploded;
  }

  foreach(player in self.shownplayers) {
    objidpoolmanager::function_6ac40386d1cd0d9a(self.icon, player);
    objidpoolmanager::objective_unpin_player(self.icon, player);
  }

  if(self.bombexploded == 0) {
    objidpoolmanager::objective_set_show_progress(self.icon, 0);
  }

  if(self.bombexploded) {
    self notify(#"bomb_exploded");

    if(isDefined(self.hostage) && self.hostage.health > 0) {
      self.hostage dodamage(1000, self.hostage.origin);
    }

    effect = "hostage_bomb_explosion";
    explosionpos = self.c4.origin + (0, 0, 50);
    explosioneffect = spawnfx(level._effect[effect], explosionpos);
    explosioneffect thread utility::function_439f7faeb95d2028(10);
    triggerfx(explosioneffect);
    physicsexplosionsphere(explosionpos, 200, 100, 3);
    playrumbleonposition("grenade_rumble", self.c4.origin);
    earthquake(0.25, 0.5, self.c4.origin, 500);
    playsoundatpos(explosionpos, "exp_bombsite_lr");
    radiusdamage(self.c4.origin + (0, 0, 50), 200, 500, 10, undefined, "MOD_EXPLOSIVE", "bomb_site_mp");
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_e7808f612abb0be8", self.teams[0], 2);
  }

  if(isDefined(self.c4)) {
    self.c4 delete();
  }
}

function function_c8b15501849a4f19(timer) {
  level endon(#"game_ended");
  self endon(#"task_ended");
  self endon(#"bomb_defused");
  wait timer;
  self.instance setscriptablepartstate("dmz_hostage", "unusable", 0);
}

function explode_bomb(timer) {
  level endon(#"game_ended");
  self endon(#"task_ended");
  self endon(#"bomb_defused");
  self endon(#"hash_8556e1de64342ce1");
  self.shownplayers = [];
  currenttime = gettime();
  offset = 1000 * level.var_36fa653c46fe3937.disarmtime;
  bombendtime = int(currenttime + 1000 * timer + offset);
  var_f4f3f0356fef8102 = bombendtime - currenttime;
  thread function_5f5a4f76a8ab7073(bombendtime, offset);

  while(var_f4f3f0356fef8102 > 0) {
    currenttime = gettime();
    var_f4f3f0356fef8102 = bombendtime - currenttime;

    if(var_f4f3f0356fef8102 < 0) {
      break;
    }

    self.nearbyplayers = [];
    playersonteam = teams::getteamdata(self.teams[0], "players");

    foreach(player in playersonteam) {
      if(distance2dsquared(player.origin, self.fort.origin) < 1048576) {
        self.nearbyplayers[self.nearbyplayers.size] = player;
      }
    }

    progress = (var_f4f3f0356fef8102 - offset) / timer * 1000;

    if(progress > 0) {
      self.shownplayers = function_ec6036aef78df06(self.nearbyplayers, self.shownplayers);
      objidpoolmanager::objective_set_progress(self.icon, progress);
    } else {
      objidpoolmanager::function_a55b645deb36be18(self.icon);
      self.objectivehidden = 1;
    }

    waitframe();
  }

  return true;
}

function function_5f5a4f76a8ab7073(bombendtime, offset) {
  level endon(#"game_ended");
  self endon(#"task_ended");
  self endon(#"hash_8556e1de64342ce1");
  self endon(#"bomb_exploded");
  self endon(#"bomb_defused");
  currenttime = gettime();
  var_f4f3f0356fef8102 = bombendtime - currenttime;

  while(var_f4f3f0356fef8102 > 0) {
    currenttime = gettime();
    var_f4f3f0356fef8102 = bombendtime - currenttime;

    if(var_f4f3f0356fef8102 <= 0 + offset) {
      if(var_f4f3f0356fef8102 <= 250) {
        if(soundexists("hostage_warning_beep_05")) {
          self.c4 playSound("hostage_warning_beep_05");
        }
      } else if(var_f4f3f0356fef8102 <= 750) {
        if(soundexists("hostage_warning_beep_04")) {
          self.c4 playSound("hostage_warning_beep_04");
        }
      } else if(var_f4f3f0356fef8102 <= 1500) {
        if(soundexists("hostage_warning_beep_03")) {
          self.c4 playSound("hostage_warning_beep_03");
        }
      } else if(soundexists("hostage_warning_beep_02")) {
        self.c4 playSound("hostage_warning_beep_02");
      }

      wait 0.25;
      continue;
    }

    if(var_f4f3f0356fef8102 <= 10000 + offset) {
      if(soundexists("hostage_warning_beep_02")) {
        self.c4 playSound("hostage_warning_beep_02");
      }

      wait 0.5;
      continue;
    }

    if(soundexists("hostage_warning_beep_01")) {
      self.c4 playSound("hostage_warning_beep_01");
    }

    wait 1;
  }
}

function function_ec6036aef78df06(nearbyplayers, shownplayers) {
  allplayers = arraycombine(nearbyplayers, shownplayers);
  var_153d7595b0bea5fd = shownplayers;

  foreach(player in allplayers) {
    if(!isDefined(player)) {
      continue;
    }

    if(!arraycontains(shownplayers, player) && arraycontains(nearbyplayers, player)) {
      if(objidpoolmanager::function_72efeaceb614613a(self.icon, player, 2, 2, &"mp_dmz_missions/hostage_bar_title")) {
        objidpoolmanager::objective_pin_player(self.icon, player);
        objidpoolmanager::objective_playermask_addshowplayer(self.icon, player);
        var_153d7595b0bea5fd[var_153d7595b0bea5fd.size] = player;
      }

      continue;
    }

    if(arraycontains(shownplayers, player) && !arraycontains(nearbyplayers, player)) {
      objidpoolmanager::objective_unpin_player(self.icon, player);
      objidpoolmanager::function_6ac40386d1cd0d9a(self.icon, player);
      var_153d7595b0bea5fd = arrayremove(var_153d7595b0bea5fd, player);
    }
  }

  return var_153d7595b0bea5fd;
}

function private function_6f837c6db7488e59() {
  self endon(#"task_ended");
  self.hostage thread function_9989defe1f5947f4();

  while(isDefined(self.hostage) && self.hostage.health > 0 && !self.bombexploded) {
    waitframe();
  }

  if(self.failure) {
    return;
  }

  self.failure = 1;

  if(isDefined(self.var_5d3b7b3c41fa80f0)) {
    self.var_5d3b7b3c41fa80f0 delete();
  }

  if(!self.skipcontract) {
    dmz_task_utils::function_c64a66646904bc1("dmz_hostage_failure", "hostage", 0, self.teams[0]);

    if(isDefined(self.teams[0]) && !self.bombexploded) {
      utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_e70593232709d5ab", self.teams[0], 1.5);
    }

    if(isDefined(self.shownplayers)) {
      foreach(player in self.shownplayers) {
        objidpoolmanager::function_6ac40386d1cd0d9a(self.icon, player);
        objidpoolmanager::objective_unpin_player(self.icon, player);
      }
    }

    objidpoolmanager::objective_playermask_hidefromall(self.icon);
    objidpoolmanager::objective_set_show_progress(self.icon, 0);
    self.questcircles[0] game_utility::questcircle_hidefromall();
  }

  thread function_18ab4afb1d91eacc();
}

function private function_8c08a3b490c17a5c(instance, part, state, player, bautouse, usestring) {
  if(part != "dmz_hostage") {
    return;
  }

  if(!isDefined(instance.task)) {
    return;
  }

  if(!instance.task.skipcontract && (!isDefined(instance.task.teams[0]) || player.team != instance.task.teams[0])) {
    assertmsg("<dev string:x47>");
    return;
  }

  if(state == "usable" && isDefined(instance.hostage)) {
    if(isDefined(instance.task.task_ended)) {
      return;
    }

    instance setscriptablepartstate("dmz_hostage", "unusable");
    task = instance.task;
    task.c4 hide();
    bomb = task function_183e57e00b1d1dd0(player);
    thread dmz_task_utils::task_watchcancel(instance, task, player);
    buttontime = 0;

    while(buttontime < level.var_36fa653c46fe3937.disarmtime) {
      if(!isDefined(instance) || instance.cancel || task.failure || !player::isaliveandnotinlaststand(player)) {
        if(isDefined(player)) {
          player notifyonplayercommandremove("cancel", "+weapnext");
        }

        task function_915debdf87f515ac(player, bomb);
        task.c4 show();

        if(!task.failure && isDefined(instance)) {
          instance setscriptablepartstate("dmz_hostage", "usable");

          foreach(otherplayer in level.players) {
            instance disablescriptableplayeruse(otherplayer);
          }

          teammates = teams::getteamdata(instance.task.teams[0], "players");

          foreach(teammate in teammates) {
            instance enablescriptableplayeruse(teammate);
          }
        }

        return 0;
      }

      buttontime += level.framedurationseconds;
      waitframe();
    }

    if(isDefined(player)) {
      player notifyonplayercommandremove("cancel", "+weapnext");
    }

    if(instance.task.failure) {
      instance.task function_915debdf87f515ac(player, bomb);

      if(isDefined(task.c4)) {
        task.c4 delete();
      }

      return;
    }

    instance.task.state = "rescued";
    instance.hostage notify(#"play_dialog");
    instance.task.bombexploded = 0;
    instance.task notify(#"bomb_defused");

    if(isDefined(instance.task.shownplayers)) {
      foreach(shownplayer in instance.task.shownplayers) {
        objidpoolmanager::function_6ac40386d1cd0d9a(instance.task.icon, shownplayer);
        objidpoolmanager::objective_unpin_player(instance.task.icon, player);
      }
    }

    objidpoolmanager::function_daf59ee8ea2cb071(instance.task.icon);
    instance.task function_915debdf87f515ac(player, bomb);

    if(isDefined(task.c4)) {
      task.c4 delete();
    }

    if(task.failure) {
      return;
    }

    player playSound("mp_dmz_hostage_unzip");
    instance.task.dropposition = instance.position;
    instance setscriptablepartstate("dmz_hostage", "remaining");

    foreach(guy in level.players) {
      instance disablescriptableplayeruse(guy);
    }

    teammates = teams::getteamdata(instance.task.teams[0], "players");

    foreach(teammate in teammates) {
      instance enablescriptableplayeruse(teammate);
    }

    objidpoolmanager::update_objective_position(instance.task.icon, instance.task.hostage.origin + (0, 0, 30));
    instance.task.questcircles[0] game_utility::questcircle_hidefromall();
    instance.task.questcircles[0] game_utility::questcircle_move(instance.task.helinode.origin);
    instance.task dmz_task_utils::task_showsplashtoteam("dmz_hostage_success", instance.task.teams[0]);
    utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_ee44163cc4c7962b", instance.task.teams[0], 2);
    instance.task thread function_442607e8d0062d3b();
    dmz_audio::function_32ff837bc21a4833(instance.task.teams[0], "dmz_hostage_rescue", 1, "dmz_hostage_rescue_classic");
    return;
  }

  if(state == "remaining" && isDefined(instance.hostage)) {
    instance setscriptablepartstate("dmz_hostage", "unusable");
    instance.task pickuphostage(player, instance.hostage);
    return;
  }

  if(state == "following" && isDefined(instance.hostage)) {
    instance.task drophostage();
  }
}

#using_animtree("script_model");

function initanims() {
  level.scr_animtree["player_pickup_hostage"] = #animtree;
  level.scr_anim["player_pickup_hostage"]["pickup_front_crouch"] = % iw9_mp_hostage_pickup_crouch_8;
  level.scr_eventanim["player_pickup_hostage"]["pickup_front_crouch"] = % "pickup_front_crouch";
  level.scr_anim["player_pickup_hostage"]["pickup_front_stand"] = % iw9_mp_hostage_pickup_stand_8;
  level.scr_eventanim["player_pickup_hostage"]["pickup_front_stand"] = % "pickup_front_stand";
  level.scr_anim["player_pickup_hostage"]["pickup_back_crouch"] = % iw9_mp_hostage_pickup_crouch_2;
  level.scr_eventanim["player_pickup_hostage"]["pickup_back_crouch"] = % "pickup_back_crouch";
  level.scr_anim["player_pickup_hostage"]["pickup_back_stand"] = % iw9_mp_hostage_pickup_stand_2;
  level.scr_eventanim["player_pickup_hostage"]["pickup_back_stand"] = % "pickup_back_stand";
  level.scr_anim["player_pickup_hostage"]["pickup_right_crouch"] = % iw9_mp_hostage_pickup_crouch_6;
  level.scr_eventanim["player_pickup_hostage"]["pickup_right_crouch"] = % "pickup_right_crouch";
  level.scr_anim["player_pickup_hostage"]["pickup_right_stand"] = % iw9_mp_hostage_pickup_stand_6;
  level.scr_eventanim["player_pickup_hostage"]["pickup_right_stand"] = % "pickup_right_stand";
  level.scr_anim["player_pickup_hostage"]["pickup_left_crouch"] = % iw9_mp_hostage_pickup_crouch_4;
  level.scr_eventanim["player_pickup_hostage"]["pickup_left_crouch"] = % "pickup_left_crouch";
  level.scr_anim["player_pickup_hostage"]["pickup_left_stand"] = % iw9_mp_hostage_pickup_stand_4;
  level.scr_eventanim["player_pickup_hostage"]["pickup_left_stand"] = % "pickup_left_stand";
  level.scr_anim["player_pickup_hostage"]["pickup_front_crouch_vm"] = % iw9_mp_hostage_vm_pickup_crouch_8;
  level.scr_eventanim["player_pickup_hostage"]["pickup_front_crouch_vm"] = % "pickup_front_crouch_vm";
  level.scr_anim["player_pickup_hostage"]["pickup_front_stand_vm"] = % iw9_mp_hostage_vm_pickup_stand_8;
  level.scr_eventanim["player_pickup_hostage"]["pickup_front_stand_vm"] = % "pickup_front_stand_vm";
  level.scr_anim["player_pickup_hostage"]["pickup_back_crouch_vm"] = % iw9_mp_hostage_vm_pickup_crouch_2;
  level.scr_eventanim["player_pickup_hostage"]["pickup_back_crouch_vm"] = % "pickup_back_crouch_vm";
  level.scr_anim["player_pickup_hostage"]["pickup_back_stand_vm"] = % iw9_mp_hostage_vm_pickup_stand_2;
  level.scr_eventanim["player_pickup_hostage"]["pickup_back_stand_vm"] = % "pickup_back_stand_vm";
  level.scr_anim["player_pickup_hostage"]["pickup_right_crouch_vm"] = % iw9_mp_hostage_vm_pickup_crouch_6;
  level.scr_eventanim["player_pickup_hostage"]["pickup_right_crouch_vm"] = % "pickup_right_crouch_vm";
  level.scr_anim["player_pickup_hostage"]["pickup_right_stand_vm"] = % iw9_mp_hostage_vm_pickup_stand_6;
  level.scr_eventanim["player_pickup_hostage"]["pickup_right_stand_vm"] = % "pickup_right_stand_vm";
  level.scr_anim["player_pickup_hostage"]["pickup_left_crouch_vm"] = % iw9_mp_hostage_vm_pickup_crouch_4;
  level.scr_eventanim["player_pickup_hostage"]["pickup_left_crouch_vm"] = % "pickup_left_crouch_vm";
  level.scr_anim["player_pickup_hostage"]["pickup_left_stand_vm"] = % iw9_mp_hostage_vm_pickup_stand_4;
  level.scr_eventanim["player_pickup_hostage"]["pickup_left_stand_vm"] = % "pickup_left_stand_vm";
  level.scr_animtree["hostage_pickup"] = #animtree;
  level.scr_anim["hostage_pickup"]["pickup_front_crouch"] = % iw9_mp_hostage_pickedup_crouch_8;
  level.scr_eventanim["hostage_pickup"]["pickup_front_crouch"] = % "hostage_pickup_front_crouch";
  level.scr_anim["hostage_pickup"]["pickup_front_stand"] = % iw9_mp_hostage_pickedup_stand_8;
  level.scr_eventanim["hostage_pickup"]["pickup_front_stand"] = % "hostage_pickup_front_stand";
  level.scr_anim["hostage_pickup"]["pickup_back_crouch"] = % iw9_mp_hostage_pickedup_crouch_2;
  level.scr_eventanim["hostage_pickup"]["pickup_back_crouch"] = % "hostage_pickup_back_crouch";
  level.scr_anim["hostage_pickup"]["pickup_back_stand"] = % iw9_mp_hostage_pickedup_stand_2;
  level.scr_eventanim["hostage_pickup"]["pickup_back_stand"] = % "hostage_pickup_back_stand";
  level.scr_anim["hostage_pickup"]["pickup_right_crouch"] = % iw9_mp_hostage_pickedup_crouch_6;
  level.scr_eventanim["hostage_pickup"]["pickup_right_crouch"] = % "hostage_pickup_right_crouch";
  level.scr_anim["hostage_pickup"]["pickup_right_stand"] = % iw9_mp_hostage_pickedup_stand_6;
  level.scr_eventanim["hostage_pickup"]["pickup_right_stand"] = % "hostage_pickup_right_stand";
  level.scr_anim["hostage_pickup"]["pickup_left_crouch"] = % iw9_mp_hostage_pickedup_crouch_4;
  level.scr_eventanim["hostage_pickup"]["pickup_left_crouch"] = % "hostage_pickup_left_crouch";
  level.scr_anim["hostage_pickup"]["pickup_left_stand"] = % iw9_mp_hostage_pickedup_stand_4;
  level.scr_eventanim["hostage_pickup"]["pickup_left_stand"] = % "hostage_pickup_left_stand";
  level.scr_animtree["hostage_pickup_sm"] = #animtree;
  level.scr_anim["hostage_pickup_sm"]["pickup_front_crouch_vm"] = % iw9_mp_hostage_vm_pickedup_crouch_8;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_front_crouch_vm"] = % "hostage_pickup_front_crouch_vm";
  level.scr_anim["hostage_pickup_sm"]["pickup_front_stand_vm"] = % iw9_mp_hostage_vm_pickedup_stand_8;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_front_stand_vm"] = % "hostage_pickup_front_stand_vm";
  level.scr_anim["hostage_pickup_sm"]["pickup_back_crouch_vm"] = % iw9_mp_hostage_vm_pickedup_crouch_2;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_back_crouch_vm"] = % "hostage_pickup_back_crouch_vm";
  level.scr_anim["hostage_pickup_sm"]["pickup_back_stand_vm"] = % iw9_mp_hostage_vm_pickedup_stand_2;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_back_stand_vm"] = % "hostage_pickup_back_stand_vm";
  level.scr_anim["hostage_pickup_sm"]["pickup_right_crouch_vm"] = % iw9_mp_hostage_vm_pickedup_crouch_6;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_right_crouch_vm"] = % "hostage_pickup_right_crouch_vm";
  level.scr_anim["hostage_pickup_sm"]["pickup_right_stand_vm"] = % iw9_mp_hostage_vm_pickedup_stand_6;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_right_stand_vm"] = % "hostage_pickup_right_stand_vm";
  level.scr_anim["hostage_pickup_sm"]["pickup_left_crouch_vm"] = % iw9_mp_hostage_vm_pickedup_crouch_4;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_left_crouch_vm"] = % "hostage_pickup_left_crouch_vm";
  level.scr_anim["hostage_pickup_sm"]["pickup_left_stand_vm"] = % iw9_mp_hostage_vm_pickedup_stand_4;
  level.scr_eventanim["hostage_pickup_sm"]["pickup_left_stand_vm"] = % "hostage_pickup_left_stand_vm";
}

function pickuphostage(player, hostage) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player endon(#"last_stand_enter");
  level endon(#"game_ended");
  self.hostage endon(#"death");
  self endon(#"task_ended");

  if(!self.completed) {
    self.carryingplayer = player;
    thread function_5792ee7eb78e6fe2(player);
    player.var_7d8f815745a82164 = 1;
    hostage unlink();
    self.instance scriptableclearparententity();
    hostage function_175cde2852ec54e6(player);
    player notify(#"hash_3fa3d67db40471f2");
  }

  if(!self.completed) {
    hostage hide();
    hostage.origin += (0, 0, 100000);
    hostage.invulnerable = 1;
    self.carryingplayer setcarryobject(function_ba0b4afc35e922ac(hostage.model));
    function_955ade66b8e7de35(self.carryingplayer);

    if(!self.skipcontract) {
      players = teams::getteamdata(self.teams[0], "players");

      foreach(teammate in players) {
        self.questcircles[0] game_utility::questcircle_showtoplayer(teammate);
      }

      objidpoolmanager::update_objective_position(self.icon, self.helinode.origin);
    }

    self.instance setscriptablepartstate("dmz_hostage", "following");

    foreach(otherplayer in level.players) {
      self.instance disablescriptableplayeruse(otherplayer);
    }

    self.instance enablescriptableplayeruse(self.carryingplayer);
    thread function_55bb69dad8ef89cc();
  }
}

function function_ba0b4afc35e922ac(model) {
  if(!isDefined(model)) {
    return "hostage_rescue";
  }

  switch (model) {
    case #"hash_e1b1040264d1aa90":
      return "hostage_civ_male_3_1";
    case #"hash_7c27bd492fe216bd":
      return "hostage_civ_male_3_2";
    case #"hash_2dc1b9fc9dd2ecc6":
      return "hostage_civ_male_3_3";
    default:
      return "hostage_rescue";
  }
}

function function_e4f8725d97b86233(animname, spawnpos, spawnang, bodymodel, headmodel) {
  self.animname = animname;

  if(!isDefined(spawnpos)) {
    spawnpos = (0, 0, 0);
  }

  if(!isDefined(spawnang)) {
    spawnang = (0, 0, 0);
  }

  var_d9ba43512ce0b0aa = spawn("script_model", spawnpos);
  var_d9ba43512ce0b0aa.angles = spawnang;
  var_d9ba43512ce0b0aa setModel(bodymodel);
  var_d9ba43512ce0b0aa notsolid();
  self.var_d9ba43512ce0b0aa = var_d9ba43512ce0b0aa;
  self.var_d9ba43512ce0b0aa.animname = animname;
  self.var_d9ba43512ce0b0aa useanimtree(#animtree);
  self.var_d9ba43512ce0b0aa.updatedversion = 1;
  head = spawn("script_model", spawnpos);
  head setModel(headmodel);
  head notsolid();
  self.var_d9ba43512ce0b0aa.head = head;
  self notify(#"rig_created");
  utility::waittill_any("remove_rig", "player_free_spot");

  if(level.gameended) {
    return;
  }

  if(isDefined(head)) {
    head unlink();
    head delete();
  }

  if(isDefined(var_d9ba43512ce0b0aa)) {
    var_d9ba43512ce0b0aa delete();
  }
}

function create_player_rig_third(animname, spawnpos, spawnang) {
  self.animname = animname;

  if(!isDefined(spawnpos)) {
    spawnpos = (0, 0, 0);
  }

  if(!isDefined(spawnang)) {
    spawnang = (0, 0, 0);
  }

  if(isPlayer(self)) {
    self function_e19ccf4da1a61ba7(spawnpos);
  }

  player_rig_third = spawn("script_arms", spawnpos, 0, 0, self);
  player_rig_third.angles = spawnang;
  player_rig_third.player = self;
  self.player_rig_third = player_rig_third;
  self.player_rig_third.animname = animname;
  self.player_rig_third useanimtree(#animtree);
  self.player_rig_third.updatedversion = 1;
  self playerlinktoabsolute(self.player_rig_third, "tag_player", 1, 0, 0, 0, 0, 1);
  self notify(#"rig_created");
  utility::waittill_any("remove_rig", "player_free_spot");

  if(level.gameended) {
    return;
  }

  if(isDefined(self)) {
    self unlink();
    thread inventory_utility::takegunlessweapon();
  }

  if(isDefined(player_rig_third)) {
    player_rig_third delete();
  }
}

function create_player_rig_first(animname, spawnpos, spawnang) {
  self.animname = animname;

  if(!isDefined(spawnpos)) {
    spawnpos = (0, 0, 0);
  }

  if(!isDefined(spawnang)) {
    spawnang = (0, 0, 0);
  }

  if(isPlayer(self)) {
    self function_e19ccf4da1a61ba7(spawnpos);
  }

  player_rig_first = spawn("script_arms", spawnpos, 0, 0, self);
  player_rig_first.angles = spawnang;
  player_rig_first.player = self;
  self.player_rig_first = player_rig_first;
  self.player_rig_first.animname = animname;
  self.player_rig_first useanimtree(#animtree);
  self.player_rig_first.updatedversion = 1;
  self playerlinktoabsolute(self.player_rig_first, "tag_player", 1, 0, 0, 0, 0, 1);
  self notify(#"rig_created");
  utility::waittill_any("remove_rig", "player_free_spot");

  if(level.gameended) {
    return;
  }

  if(isDefined(self)) {
    self unlink();
    thread inventory_utility::takegunlessweapon();
  }

  if(isDefined(player_rig_first)) {
    player_rig_first delete();
  }
}

function function_175cde2852ec54e6(player) {
  self.var_272223053fde7 = 1;
  player val::set("carry", "vehicle_use", 0);
  player val::set("carry", "melee", 0);
  player val::set("carry", "weapon_switch", 0);
  player val::set("carry", "sprint", 0);
  player val::set("carry", "fire", 0);
  player val::set("carry", "reload", 0);
  player val::set("carry", "weapon_pickup", 0);
  player val::set("carry", "weapon_switch", 0);
  player val::set("carry", "allow_jump", 0);
  player val::set("carry", "gesture", 0);
  player function_60e112d2e106b00a();
  player val::set("move_disable", "allow_movement", 0);

  if(player.insertingarmorplate) {
    player notify(#"try_armor_cancel");

    while(isDefined(player.currentweapon) && player.currentweapon.basename == "iw9_armor_plate_deploy_mp") {
      waitframe();
    }

    waitframe();
  }

  stance = player getstance();

  if(stance == "prone") {
    player setstance("crouch", 1, 1);
    stance = "crouch";
  }

  player.switchweapon = player getcurrentweapon();
  fists = makeweapon("iw9_gunless_mp");
  player giveweapon(fists);
  player.var_1141aebc55cd55aa = fists;
  result = player inventory_utility::domonitoredweaponswitch(fists, 1, 1);

  if(!result) {
    player inventory_utility::domonitoredweaponswitch(fists, 1, 1);
  }

  player val::reset_all("move_disable");
  tmporigin = (self.origin[0], self.origin[1], player.origin[2]);
  directionvector = vectorNormalize(player.origin - tmporigin);
  var_bc3404c69133b0b7 = vectordot(directionvector, anglesToForward(self.angles));
  var_bc6014c691643a4d = vectordot(directionvector, anglestoright(self.angles));
  self.origin = player.origin + anglesToForward(player.angles) * 34.672;
  self.animstance = stance;
  self.animdir = undefined;
  anime = "pickup_back_stand";
  var_a54191f8d21a9dd = "pickup_back_stand_vm";
  var_a21dce04dcaeb0eb = undefined;

  if(var_bc3404c69133b0b7 >= 0.707) {
    self.animdir = "front";
    anime = "pickup_front_" + stance;
    var_a54191f8d21a9dd = "pickup_front_" + stance + "_vm";
    directiontoplayer = vectorNormalize(player.origin - self.origin);
    var_a21dce04dcaeb0eb = script::vectortoanglessafe(directiontoplayer, anglestoup(self.angles));
    self.angles = var_a21dce04dcaeb0eb;
  } else if(var_bc3404c69133b0b7 <= -0.707) {
    self.animdir = "back";
    anime = "pickup_back_" + stance;
    var_a54191f8d21a9dd = "pickup_back_" + stance + "_vm";
    var_23391d7249fd3 = vectorNormalize(self.origin - player.origin);
    var_a21dce04dcaeb0eb = script::vectortoanglessafe(var_23391d7249fd3, anglestoup(self.angles));
    self.angles = var_a21dce04dcaeb0eb;
  } else if(var_bc6014c691643a4d >= 0.707) {
    self.animdir = "right";
    anime = "pickup_right_" + stance;
    var_a54191f8d21a9dd = "pickup_right_" + stance + "_vm";
    var_23391d7249fd3 = vectorcross(vectorNormalize(self.origin - player.origin), anglestoup(self.angles));
    var_a21dce04dcaeb0eb = script::vectortoanglessafe(var_23391d7249fd3, anglestoup(self.angles));
    self.angles = var_a21dce04dcaeb0eb;
  } else if(var_bc6014c691643a4d <= -0.707) {
    self.animdir = "left";
    anime = "pickup_left_" + stance;
    var_a54191f8d21a9dd = "pickup_left_" + stance + "_vm";
    directiontoplayer = vectorcross(vectorNormalize(player.origin - self.origin), anglestoup(self.angles));
    var_a21dce04dcaeb0eb = script::vectortoanglessafe(directiontoplayer, anglestoup(self.angles));
    self.angles = var_a21dce04dcaeb0eb;
  }

  if(isDefined(var_a21dce04dcaeb0eb)) {
    self orientmode("face angle 3d", var_a21dce04dcaeb0eb);
  }

  player thread create_player_rig_third("player_pickup_hostage", player.origin, player.angles);
  player.player_rig_third hide();
  player thread create_player_rig_first("player_pickup_hostage", player.origin, player.angles);

  if(player getcamerathirdperson()) {
    player.player_rig_first hide();
  } else {
    player.player_rig_first showonlytoplayer(player);
  }

  var_8d2b284ad7521ddb = spawnStruct();
  var_8d2b284ad7521ddb thread function_e4f8725d97b86233("hostage_pickup_sm", self.origin, self.angles, self.model, self.headmodel);
  var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa hide();
  var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa showonlytoplayer(player);

  if(isDefined(var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa.head)) {
    var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa.head hide();
    var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa.head showonlytoplayer(player);
    var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa.head linkTo(var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa, "j_neck", (-9, 1, 0), (0, 0, 0));
  }

  self.var_8d2b284ad7521ddb = var_8d2b284ad7521ddb;
  player.var_2a47213b6022150b = var_8d2b284ad7521ddb;
  self hidefromplayer(player);
  self.animname = "hostage_pickup";
  self useanimtree(level.scr_animtree["hostage_pickup"]);
  self._blackboard.bseqphase = "getting_picked_up";
  animstruct = spawnStruct();
  animstruct.origin = player.origin;
  animstruct.angles = player.angles;
  var_ff0fdae5011244b1 = player getmovingplatformparent();

  if(isDefined(var_ff0fdae5011244b1) && killstreak_utility::function_1b5a5947da36bea(var_ff0fdae5011244b1)) {
    var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa linkTo(var_ff0fdae5011244b1);
    player.player_rig_first linkTo(var_ff0fdae5011244b1);
    player playerlinkedoffsetenable();
  }

  animstruct thread anim_mp::anim_player_solo(player, player.player_rig_third, anime);
  animstruct thread animation::anim_single_solo(player.player_rig_first, var_a54191f8d21a9dd);
  var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa thread animation::anim_single_solo(var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa, var_a54191f8d21a9dd);
  wait getanimlength(level.scr_anim["player_pickup_hostage"][var_a54191f8d21a9dd]);
  var_ff0fdae5011244b1 = player getmovingplatformparent();

  if(isDefined(var_ff0fdae5011244b1) && killstreak_utility::function_1b5a5947da36bea(var_ff0fdae5011244b1)) {
    var_8d2b284ad7521ddb.var_d9ba43512ce0b0aa unlink();
    player.player_rig_first unlink();
    player playerlinkedoffsetdisable();
  }

  player notify(#"remove_rig");
  var_8d2b284ad7521ddb notify(#"remove_rig");
  player.var_1141aebc55cd55aa = undefined;
  player.var_2a47213b6022150b = undefined;
  player takeweapon(fists);
  rescue::function_9ea322aa54e2016c(player);
  self.var_272223053fde7 = undefined;
}

function function_dc6bd8f197afb272(player) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  function_1c41a3669d6ae91(player);
  gunless = makeweapon("iw9_gunless_mp");
  player giveweapon(gunless);
  player inventory_utility::domonitoredweaponswitch(gunless);

  if(isDefined(player.givenweapon)) {
    player takeweapon(player.givenweapon);
    player.givenweapon = undefined;
    player inventory_utility::domonitoredweaponswitch(player.switchweapon);
  } else {
    player inventory_utility::domonitoredweaponswitch(player.switchweapon);
  }

  if(isDefined(player.switchweapon)) {
    player.switchweapon = undefined;
  }

  player takeweapon(gunless);
  player resetcarryobject();
}

function drophostage(forcedrop) {
  droporigin = undefined;
  dropangles = undefined;
  dropstance = undefined;

  if(!(isDefined(self.carryingplayer) && isDefined(self.carryingplayer.origin) && isDefined(self.carryingplayer.angles))) {
    droporigin = self.carryorigin;
    dropangles = self.carryangles;
    dropstance = self.carrystance;
  } else {
    droporigin = self.carryingplayer.origin;
    dropangles = self.carryingplayer.angles;
    dropstance = self.carryingplayer getstance();
  }

  var_c6109a2bba6f37fd = undefined;
  var_a9081ea1cca27050 = undefined;
  watercontents = physics_createcontents(["physicscontents_water"]);
  castresult = physics_getclosestpointtosphere(droporigin, 16, 0, watercontents, [], "physicsquery_any");

  if(castresult) {
    var_c6109a2bba6f37fd = 1;
  }

  contents = physics_createcontents(["physicscontents_playerclip", "physicscontents_glass"]);
  caststart = droporigin;
  castdir = (0, 0, -1);
  castdist = 60;
  castend = caststart + castdir * castdist;
  ignorelist = [self.hostage, self.carryingplayer];
  castresult = physics_capsulecast(caststart + (0, 0, 24), castend, 4, 40, (0, 0, 90), contents, ignorelist, "physicsquery_closest");

  if(!isDefined(castresult) || castresult.size <= 0) {
    function_3152ebeb45cce47a(forcedrop);
    return;
  }

  hitent = castresult[0]["entity"];

  if(isDefined(hitent) && hitent.var_c3fd56dc418429f) {
    var_a9081ea1cca27050 = 1;
  }

  if(isDefined(hitent) && !function_f705c7516e342867(hitent, droporigin) || var_c6109a2bba6f37fd && !var_a9081ea1cca27050) {
    function_3152ebeb45cce47a(forcedrop);
    return;
  }

  var_59f28bc546c68ddc = function_1fdf128eeb720cb(hitent);

  if(!isDefined(var_59f28bc546c68ddc) && elevator::function_193f6a2bf2851074(self.carryingplayer getmovingplatformparent())) {
    var_59f28bc546c68ddc = self.carryingplayer getmovingplatformparent();
  }

  if(isDefined(var_59f28bc546c68ddc)) {
    self.hostage.origin = droporigin;
    self.hostage.angles = dropangles;
    self.hostage.animstance = dropstance;
    localoffset = coordtransformtranspose(droporigin, var_59f28bc546c68ddc.origin, var_59f28bc546c68ddc.angles);
    localangles = combineanglesinverted(dropangles, var_59f28bc546c68ddc.angles);

    if(!isDefined(self.var_5d3b7b3c41fa80f0)) {
      self.var_5d3b7b3c41fa80f0 = spawn("script_origin", droporigin);
    }

    self.var_5d3b7b3c41fa80f0.origin = droporigin;
    ismovingplatform = killstreak_utility::function_947e7b15331fd6e3(var_59f28bc546c68ddc);

    if(ismovingplatform) {
      self.var_5d3b7b3c41fa80f0 linkTo(var_59f28bc546c68ddc);
    } else {
      self.var_5d3b7b3c41fa80f0 linkTo(var_59f28bc546c68ddc, "tag_origin", localoffset, localangles);
    }

    self.hostage linkTo(self.var_5d3b7b3c41fa80f0);
    thread watchformovingentdeath(var_59f28bc546c68ddc);
  } else {
    self.hostage.origin = droporigin;
    self.hostage.angles = dropangles;
    self.hostage.animstance = dropstance;
  }

  self.hostage show();
  self.hostage.invulnerable = 0;
  function_8f0393098cddc44d(self.carryingplayer);
  animlength = undefined;

  if(isDefined(self.hostage) && self.hostage.var_272223053fde7 || !isDefined(self.carryingplayer)) {
    self.var_272223053fde7 = undefined;

    if(isDefined(self.carryingplayer) && isDefined(self.carryingplayer.var_1141aebc55cd55aa)) {
      self.carryingplayer takeweapon(self.carryingplayer.var_1141aebc55cd55aa);
    }

    waitframe();
  }

  self.hostage._blackboard.bseqphase = "getting_dropped";
  animlength = getanimlength(%iw9_mp_hostage_dropped_stand);

  if(!self.failure) {
    self.instance setscriptablepartstate("dmz_hostage", "unusable");
  }

  if(isDefined(animlength)) {
    wait animlength;
  }

  if(!self.failure) {
    self.instance setscriptablepartstate("dmz_hostage", "remaining");

    if(self.skipcontract) {
      foreach(player in level.players) {
        self.instance enablescriptableplayeruse(player);
      }
    } else {
      foreach(player in level.players) {
        self.instance disablescriptableplayeruse(player);
      }

      teammates = teams::getteamdata(self.teams[0], "players");

      foreach(teammate in teammates) {
        self.instance enablescriptableplayeruse(teammate);
      }
    }

    self.hostage._blackboard.bseqphase = "dropped";
    self.instance.origin = self.hostage.origin;
    self.instance scriptablesetparententity(self.hostage, (0, 0, 15), (0, 0, 0));

    if(!self.skipcontract) {
      objidpoolmanager::update_objective_setzoffset(self.icon, 30);
      objidpoolmanager::update_objective_onentity(self.icon, self.hostage);
      self.questcircles[0] game_utility::questcircle_hidefromall();
    }

    self.carryingplayer = undefined;

    if(isent(var_59f28bc546c68ddc) && var_59f28bc546c68ddc vehicle::is_vehicle() && var_59f28bc546c68ddc vehicle::get_ref() == % "hash_1dd941f8f4026e3") {
      function_91f82f9795e46875(var_59f28bc546c68ddc);
    }
  }
}

function function_f5c34e060eb3f73f() {
  self.carryingplayer endon(#"hash_3fa3d67db40471f2");
  thread function_5fe54d480e1ae093();

  while(true) {
    self.instance.origin = self.hostage.origin;

    if(!self.skipcontract) {
      objidpoolmanager::update_objective_position(self.objidnum, self.hostage.origin + (0, 0, 30));
    }

    wait 0.05;
  }
}

function function_5fe54d480e1ae093() {
  level endon(#"disconnect");
  self.carryingplayer waittill(#"hash_3fa3d67db40471f2");
  self.var_5d3b7b3c41fa80f0 unlink();
  self.hostage unlink();
}

function function_3152ebeb45cce47a(forcedrop) {
  if(forcedrop) {
    self.hostage show();
    self.hostage.invulnerable = 0;
    function_8f0393098cddc44d(self.carryingplayer);
    self.hostage kill();
    return;
  }

  self.carryingplayer hud_message::showerrormessage("MP_DMZ_MISSIONS/HOSTAGE_PLACE_ERR");
}

function function_8f0393098cddc44d(player) {
  if(player::isreallyalive(player) && !player::isinlaststand(player)) {
    player.playerstreakspeedscale = 0;

    if(player common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
      player common::function_d85a92c557ea5a52("playerStreakSpeedScale");
      player common::function_65276d8c156b2ec9(2);
    }

    player setmovespeedscale(1);
    thread rescue::function_dc6bd8f197afb272(player);
    player skydive_setdeploymentstatus(1);
    player skydive_setbasejumpingstatus(1);
  } else {
    function_1c41a3669d6ae91(player);

    if(isDefined(player.givenweapon)) {
      player takeweapon(player.givenweapon);
      player.givenweapon = undefined;
    }

    if(isDefined(player.switchweapon)) {
      if(player::isinlaststand(player)) {
        player.laststandoldweaponobj = player.switchweapon;
      }

      player.switchweapon = undefined;
    }

    player resetcarryobject();
  }

  player.var_7d8f815745a82164 = 0;
  player stopanimscriptsceneevent();
  player notify(#"remove_rig");

  if(isDefined(self.hostage) && isDefined(self.hostage.var_8d2b284ad7521ddb)) {
    self.hostage.var_8d2b284ad7521ddb notify(#"remove_rig");
  }

  if(isDefined(player)) {
    player notify(#"hash_ad363842f222bf02");
  }
}

function function_f705c7516e342867(ent, origin) {
  if(isPlayer(ent)) {
    return false;
  }

  if(ent getnonstick()) {
    return false;
  }

  if(ent.mountmantlemodel) {
    return false;
  }

  if(isDefined(ent.cover) && ent.cover.equipmentref == "equip_tac_cover") {
    return false;
  }

  if(ent.classname == "misc_turret") {
    return false;
  }

  if(ent.classname == "script_vehicle") {
    if(isDefined(ent vehicle::get_ref()) && ent vehicle::get_ref() == % "hash_3886456ee4e8c04a") {
      return false;
    }

    if(ent vehicle_occupancy::function_63c6c86801e0685c()) {
      foreach(point in [origin, origin + (0, 0, -10), origin + (0, 0, -20)]) {
        if(ent vehicle_occupancy::function_6b3a6137e14e34e2(point)) {
          return true;
        }
      }

      return false;
    }

    return true;
  }

  return true;
}

function function_1fdf128eeb720cb(hitent) {
  if(isDefined(hitent)) {
    if(killstreak_utility::function_947e7b15331fd6e3(hitent) || hitent vehicle::is_vehicle()) {
      return hitent;
    }

    return 0;
  }
}

function function_55bb69dad8ef89cc() {
  self.carryingplayer endon(#"hash_ad363842f222bf02");

  while(true) {
    if(!isDefined(self.instance)) {
      return;
    }

    if(!isDefined(self.carryingplayer)) {
      return;
    }

    start = self.carryingplayer getEye();
    ignore = [self.carryingplayer];

    if(isDefined(self.heli)) {
      ignore[ignore.size] = self.heli;
    }

    passed = trace::sphere_trace_passed(start, start + (0, 0, -25), 25, ignore);

    if(self.carryingplayer isonground() && passed) {
      state = self.instance getscriptablepartstate("dmz_hostage");

      if(isDefined(state) && state != "following") {
        self.instance setscriptablepartstate("dmz_hostage", "following");

        foreach(player in level.players) {
          self.instance disablescriptableplayeruse(player);
        }

        self.instance enablescriptableplayeruse(self.carryingplayer);
      }

      forward = 5 * anglesToForward(self.carryingplayer getplayerangles());
      self.instance.origin = start + forward * 0.1;
    } else {
      self.instance setscriptablepartstate("dmz_hostage", "unusable");
    }

    waitframe();
  }
}

function function_7d949fe0e3b08e65(player) {
  level endon(#"game_ended");
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player endon(#"hash_ad363842f222bf02");
  self endon(#"task_ended");

  while(true) {
    self.carryorigin = player.origin;
    self.carryangles = player.angles;
    self.carrystance = player getstance();
    waitframe();
  }
}

function watchformovingentdeath(ent) {
  self endon(#"hash_3fa3d67db40471f2");
  self.hostage endon(#"death");
  self notify(#"watchformovingentdeath");
  self endon(#"watchformovingentdeath");
  ent waittill(#"death");
  self.hostage kill(self.hostage.origin);
}

function watchforplayerdeath(player) {
  player endon(#"hash_ad363842f222bf02");
  player utility::waittill_any("death_or_disconnect", "enter_live_ragdoll", "last_stand_enter");
  player stopanimscriptsceneevent();
  player notify(#"remove_rig");
  thread drophostage(1);
}

function function_5f07030955e11e1d(player) {
  player endon(#"death_or_disconnect");
  player endon(#"enter_live_ragdoll");
  player endon(#"hash_ad363842f222bf02");
  self.hostage waittill(#"death");
  player stopanimscriptsceneevent();
  player notify(#"remove_rig");

  if(isDefined(player.var_2a47213b6022150b)) {
    player.var_2a47213b6022150b notify(#"remove_rig");
    player.var_2a47213b6022150b = undefined;
  }

  function_8f0393098cddc44d(self.carryingplayer);
}

function function_5792ee7eb78e6fe2(player) {
  player endon(#"hash_ad363842f222bf02");
  player endon(#"hash_3fa3d67db40471f2");
  thread function_7d949fe0e3b08e65(player);
  thread function_5f07030955e11e1d(player);
  thread watchforplayerdeath(player);
}

function function_955ade66b8e7de35(player) {
  player val::reset_all("carry");
  player val::set("carry", "prone", 0);
  player val::set("carry", "slide", 0);
  player val::set("carry", "supersprint", 0);
  player val::set("carry", "mount_side", 0);
  player val::set("carry", "mount_top", 0);
  player val::set("carry", "mantle", 0);
  player val::set("carry", "equipment_secondary", 0);
  player val::set("carry", "equipment_primary", 0);
  player val::set("carry", "supers", 0);
  player val::set("carry", "melee", 0);
  player val::set("carry", "weapon_switch", 0);
  player val::set("carry", "swimming_underwater", 0);
  player val::set("carry", "dtp", 0);
  player val::set("carry", "ladder", 0);
  player val::set("carry", "weapon_pickup", 0);
  player val::set("carry", "weapon_switch_clip", 0);
  player val::set("carry", "killstreaks", 0);
  player val::set("carry", "execution_attack", 0);
  player val::set("carry", "vehicle_use", 0);
  player val::set("carry", "ascender_use", 0);
  player val::set("carry", "ads", 1);
  player skydive_setdeploymentstatus(0);
  player skydive_setbasejumpingstatus(0);
  player.playerstreakspeedscale = -0.25;

  if(!player common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
    player common::function_ac4bf3256b2545e3("playerStreakSpeedScale", player.playerstreakspeedscale);
    player common::function_a6a0ecdb12c8e351(2);
  }

  player setmovespeedscale(0.75);
}

function function_1c41a3669d6ae91(player) {
  player val::reset_all("carry");
  player skydive_setdeploymentstatus(1);
  player skydive_setbasejumpingstatus(1);
  player.playerstreakspeedscale = 0;

  if(player common::function_8ff835bf23198a0("playerStreakSpeedScale")) {
    player common::function_d85a92c557ea5a52("playerStreakSpeedScale");
    player common::function_65276d8c156b2ec9(2);
  }

  player setmovespeedscale(1);
}

function private function_183e57e00b1d1dd0(player) {
  self.defusingplayer = player;
  bomb = makeweapon("briefcase_bomb_mp");
  player inventory_utility::_giveweapon(bomb, undefined, undefined, 0);
  player setweaponammostock(bomb, 0);
  player setweaponammoclip(bomb, 0);
  player thread gameobjects::switchtouseweapon(bomb, 1, 1);
  player function_5531e6d8f26f905f(0);
  return bomb;
}

function private function_915debdf87f515ac(player, bomb) {
  lastweaponobj = player inventory::getlastweapon();

  if(player killstreak::isjuggernaut()) {
    lastweaponobj = juggernaut::jugg_getminigunweapon();
  } else if(!player hasweapon(lastweaponobj)) {
    lastweaponobj = player inventory::getfirstprimaryweapon();
  }

  player inventory_utility::domonitoredweaponswitch(lastweaponobj, 0, 1);
  player takeweapon(bomb);
  player function_5531e6d8f26f905f(1);
  self.defusingplayer = undefined;
}

function private function_5531e6d8f26f905f(isallowed) {
  val::set("hostage_holding_bomb", "allow_movement", isallowed);
  val::set("hostage_holding_bomb", "script_weapon_switch", !isallowed);
  val::set("hostage_holding_bomb", "sprint", isallowed);
  val::set("hostage_holding_bomb", "fire", isallowed);
  val::set("hostage_holding_bomb", "reload", isallowed);
  val::set("hostage_holding_bomb", "weapon_pickup", isallowed);
  val::set("hostage_holding_bomb", "weapon_switch", isallowed);
  val::set("hostage_holding_bomb", "allow_jump", isallowed);
  val::set("hostage_holding_bomb", "gesture", isallowed);
  self function_60e112d2e106b00a();

  if(isallowed) {
    utility::waittill_any_timeout(0.8, "bomb_allow_offhands");
  }

  val::set("hostage_holding_bomb", "melee", isallowed);
  val::set("hostage_holding_bomb", "mantle", isallowed);
  val::set("hostage_holding_bomb", "offhand_weapons", isallowed);

  if(isallowed) {
    val::reset_all("hostage_holding_bomb");
    self function_7d73d6786e51ae1f();
  }
}

function function_318298d49322cf35() {
  spawnlocs = utility::getStructArray(self.node.target, "targetname");
  spawnlocs = utility::array_randomize(spawnlocs);
  self.hostage = undefined;

  foreach(spawnloc in spawnlocs) {
    if(spawnloc.script_noteworthy != "hostage") {
      continue;
    }

    poiname = poi::poi_findpoioriginisin(spawnloc.origin);
    ai = ai_mp_controller::ai_mp_requestspawnagent("civilian_mp_dmz_hostage", getclosestpointonnavmesh(spawnloc.origin), spawnloc.angles, "absolute", "mission", undefined, "civs", "civilian", undefined, poiname, 1, undefined, 0);

    if(!isDefined(ai)) {
      return;
    }

    ai.var_4f8a92ebabf37ee = 0;
    ai.ignoreme = 1;
    ai.health = 250;
    ai.maxhealth = 250;
    ai setcanusecover(0);
    ai function_2bb28ccf461c72ce("script", 1);
    ai.callbackdamaged = &function_5d87d9ef54f94b55;
    ai cap::cap_start("cap_hostage", "civilian_dmz_hostage");
    ai.ishostage = 1;
    ai.task = self;
    self.hostage = ai;
    level.agent_funcs[ai.agent_type]["on_damaged"] = &ai_mp_controller::function_6cd3090858f1d8d9;
    ai.invulnerable = 1;
    break;
  }

  if(!isDefined(self.hostage)) {
    return;
  }

  self.instance = spawnscriptable("dmz_hostage", self.hostage.origin, (0, 0, 0));
  self.instance.hostage = self.hostage;
  self.hostage.instance = self.instance;
  self.instance.task = self;
  self.instance setscriptablepartstate("dmz_hostage", "unusable", 0);

  if(!self.skipcontract) {
    bombspawnloc = self.hostage.origin + anglestoright(self.hostage.angles) * -20;
    self.c4 = spawn("script_model", bombspawnloc);
    self.c4 setModel("offhand_2h_wm_briefcase_bomb_v0");
    self.c4.issuper = 0;
  }

  thread function_6f837c6db7488e59();
}

function function_5d87d9ef54f94b55(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon) {
  isplayerdamage = isDefined(eattacker) && (isPlayer(eattacker) || isPlayer(eattacker.owner));

  if(isplayerdamage && level.var_36fa653c46fe3937.blockplayerdamage) {
    return;
  }

  namespace_3d78262d89dbe647::common_callbacksoldieragentdamaged(einflictor, eattacker, idamage, idflags, smeansofdeath, sweapon, vpoint, vdir, shitloc, timeoffset, modelindex, partname, objweapon);
}

function private function_b348f2db945fff04() {
  self.hostage.origin = level.players[0].origin;
  self.hostage.instance.origin = level.players[0].origin;
}

function private function_be1cf3944aef242a() {
  spawnlocs = utility::getStructArray(self.fort.target, "targetname");
  self.guards = [];

  if(isDefined(self.hostage) && isDefined(self.hostage.origin)) {
    spawnlocs = sortbydistance(spawnlocs, self.hostage.origin);
  }

  for(i = 0; i < spawnlocs.size; i++) {
    if(self.guards.size >= 8) {
      break;
    }

    spawnloc = spawnlocs[i];

    if(!isDefined(spawnloc.script_noteworthy) || !issubstr(spawnloc.script_noteworthy, "guard")) {
      continue;
    }

    aitype = ai_mp_controller::function_b86341658788836c(undefined, undefined, undefined, undefined, "ar", 3);
    enemy = ai_mp_controller::ai_mp_requestspawnagent(aitype, spawnloc.origin, spawnloc.angles, "high", "mission", "hostageGuard", undefined, undefined, undefined, self.node.script_poi, 0, undefined, 0);

    if(isDefined(enemy)) {
      function_db260b3aaa30882(enemy, 1);
      enemy ai_behavior::function_4a3c03bb49dd5d76(enemy.origin, 16);
      enemy.var_4f8a92ebabf37ee = 0;
      self.guards[self.guards.size] = enemy;

      if(issubstr(aitype, "shotgun")) {
        if(!isDefined(self.shotgun_guard)) {
          self.shotgun_guard = enemy;
        }
      }

      thread ai_behavior::behavior_GuardStationary(enemy);
    }
  }
}

function function_db260b3aaa30882(agent, noweaponchange) {
  grenade_type = utility::array_random(["concussion_grenade_mp", "smoke_grenade_mp", "flash_grenade_mp"]);
  grenadeammo = getdvarint(@ "hash_537fa443ce212a8a", 4);
  agent agent_utils::function_9275172816b38166(undefined, undefined, undefined, grenade_type, grenadeammo, undefined, undefined);
}

function function_9989defe1f5947f4() {
  self.task endon(#"task_ended");
  self endon(#"death");
  level endon(#"game_ended");

  while(true) {
    if(!isDefined(self)) {
      return;
    }

    state = self.task.state;

    if(!isDefined(state)) {
      state = "";
    }

    dialogprefix = level.var_938ecdea82f1c946 ?? "dmzc";
    alias = function_8686ded1413c5c40(state, dialogprefix);
    thread dialogue::play_dialogue_sound(alias);

    if(state == "rescued") {
      return;
    }

    length = lookupsoundlength(alias);
    utility::waittill_notify_or_timeout("play_dialog", length / 1000 + 4);
  }
}

function function_8686ded1413c5c40(state, prefix) {
  nationality = level.var_5f7560a3d7dad26b ?? "cvm3";
  var_86b70522db4edff9 = undefined;

  switch (state) {
    case #"hash_56049e7ee0845631":
      var_86b70522db4edff9 = "_creb";
      break;
    case #"hash_5548a62ed50ac006":
      var_86b70522db4edff9 = "_crec";
      break;
    case #"hash_a152dd6f2d4b9918":
      var_86b70522db4edff9 = "_cref";
      break;
    default:
      var_86b70522db4edff9 = "_cire";
      break;
  }

  alias = "dx_br_" + prefix + "_hore_" + nationality + var_86b70522db4edff9;
  return alias;
}

function function_442607e8d0062d3b() {
  dmz_task_utils::function_844c661c74b52ce3("dmz_hostage_transport");
  utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_d7cb5bfafd89a90", self.teams[0], 5);
  wait 5;

  if(!self.failure) {
    path = namespace_258bbdad74becc8::function_649b43835fd02e64(self.helinode, self.helinode.origin);

    if(!isDefined(path)) {
      if(!self.failure) {
        thread function_18ab4afb1d91eacc(self.teams[0]);
      }

      return;
    }

    ownerplayer = undefined;
    players = teams::getteamdata(self.teams[0], "players");

    if(!isDefined(players)) {
      function_18ab4afb1d91eacc();
      return;
    }

    for(i = 0; i < players.size && !isDefined(ownerplayer); i++) {
      ownerplayer = players[i];
    }

    if(!isDefined(ownerplayer)) {
      function_18ab4afb1d91eacc();
      return;
    }

    team = ownerplayer.team;
    self.heli = namespace_258bbdad74becc8::function_f99c7d4de23543cb(ownerplayer, path.origin, self.helinode.angles);
    thread namespace_258bbdad74becc8::function_4601be2c290ec75d(self.heli, self.helinode.origin);
    vehicle_occupancy::set_team(self.heli, team);
    self.heli.onstartriding = &function_4932597c1780fd4a;
    self.heli.onendriding = &function_dc76c0f5443b3b0e;
    self.heli.task = self;
    self.heli.helinode = self.helinode;
    self.heli.minwaittimer = 1;
    self.heli.exfilhelicopter = 1;
    self.heli thread function_fe26332b6e6a9ccb(path);
  } else {
    return;
  }

  if(!self.failure) {
    function_ee921bedd3148c4f();
  }

  if(!isDefined(self.hostageheli)) {
    return;
  }

  if(!self.completed) {
    objidpoolmanager::update_objective_onentity(self.icon, self.hostageheli);
  }

  if(!self.failure) {
    self.hostage.invulnerable = 1;
  }

  while(!self.hostageheli.exfilpathstarted) {
    self.hostageheli waittill(#"hash_cb066c5579020915");
  }

  thread function_30ddd294f2f9a4f5(self.hostageheli);

  if(!self.failure) {
    thread function_18ab4afb1d91eacc(self.teams[0]);
  }
}

function function_91f82f9795e46875(heli) {
  if(heli.exfilhelicopter) {
    self.instance setscriptablepartstate("dmz_hostage", "unusable");

    if(!isDefined(self.var_5d3b7b3c41fa80f0)) {
      self.var_5d3b7b3c41fa80f0 = spawn("script_origin", self.hostage.origin);
    }

    self.var_5d3b7b3c41fa80f0.origin = self.hostage.origin;
    self.var_5d3b7b3c41fa80f0 linkTo(heli);
    self.hostage linkTo(self.var_5d3b7b3c41fa80f0);
    self.hostage.invulnerable = 1;
    self.var_1abbea3134503216 = 1;
    self.hostageheli = heli;
    heli notify(#"hash_1a3c170be310be5a");
    self notify(#"dmz_hostage_inside_heli");
  }
}

function function_fe26332b6e6a9ccb(path) {
  self endon(#"death");
  vehicle_paths::vehicle_paths_helicopter(path);

  if(!self.helinode.info.land) {
    self sethoverparams(0, 0, 0);
  }

  if(!self.task.completed) {
    self.task utility::waittill_any("dmz_hostage_inside_heli", "task_ended");
  }

  if(self.task.failure) {
    function_f95a60cad2fd737b();
  }

  self.exfilpathstarted = 1;
  self notify(#"hash_cb066c5579020915");
  namespace_258bbdad74becc8::function_ade4ac55a191b81a(self);
  path = namespace_258bbdad74becc8::function_e49a3b32812fb5f4(self.helinode, self.helinode.origin, level.chopperexfil.heliheight);
  thread vehicle_paths::vehicle_paths_helicopter(path);
  wait 8;

  if(!self.failure) {
    info = namespace_258bbdad74becc8::function_2656673ab5dbdb77(self.playersinside, 0, 1, 0, 0);
    br_dmz_extract::exfilplayers(self.playersinside, info);
  }

  wait 15;
  thread namespace_258bbdad74becc8::function_a9fcff0fe86e7ff0();
}

function function_4932597c1780fd4a(player) {
  if(!isDefined(self.playersinside[player.guid])) {
    self.playersinside[player.guid] = player;
    outofbounds::enableoobimmunity(player);

    if(!self.task.var_6ba14ffe23370a0e) {
      self.task.var_6ba14ffe23370a0e = 1;
      utility::callsharedfunc(#"Overlord", #"hash_399ec4a29126e3f5", #"hash_6bd92c79a2b1735", self.task.teams[0]);
    }
  }

  if(self.task.var_1abbea3134503216 && isDefined(self.var_80c58b306173b9c3)) {
    if(!isDefined(player.var_865e05e9fa3040f9)) {
      self.var_77f46a6090b89414[self.var_77f46a6090b89414.size] = player;
      player thread br_dmz_extract::playerexfiltimer(self.origin, self.var_80c58b306173b9c3, 2000);
    }
  }
}

function function_dc76c0f5443b3b0e(player) {
  self.playersinside[player.guid] = undefined;

  if(outofbounds::isoobimmune(player)) {
    outofbounds::disableoobimmunity(player);
  }
}

function function_f8a93e78cc08032d(startnode, heliheight, reverse = 0) {
  var_5dcd37deb66bc6d3 = 10;
  contents = trace::create_contents(0, 1, 1, 1, 1, 0, 1, 1, 0);
  startpos = startnode.origin + (0, 0, heliheight + 600);
  var_18397e93d9334888 = reverse ? startnode.angles[1] + 180 : startnode.angles[1];
  yaw = 0;

  while(yaw < 360) {
    var_18397e93d9334888 += yaw;
    testangles = (0, var_18397e93d9334888, 0);
    approachstartpos = startpos;
    approachendpos = startpos + anglesToForward(testangles) * 18000;
    approachtrace = trace::sphere_trace(approachstartpos, approachendpos, 100, undefined, contents, 1);

    if(approachtrace["fraction"] == 1) {
      line(approachstartpos, approachendpos, (0, 1, 0), 1, 0, 2000);

      return approachendpos;
    }

    line(approachstartpos, approachendpos, (1, 0, 0), 1, 0, 2000);

    if(yaw % 3 == 0) {
      waitframe();
    }

    yaw += var_5dcd37deb66bc6d3;
  }
}

function function_ee921bedd3148c4f() {
  self endon(#"task_ended");

  while(!isDefined(self.hostageheli)) {
    self waittill(#"dmz_hostage_inside_heli");
  }
}

function function_f7a8b714106e97d0() {
  self.task endon(#"task_ended");

  if(!self.var_1abbea3134503216) {
    self waittill(#"hash_1a3c170be310be5a");
  }

  self.var_80c58b306173b9c3 = 5;

  foreach(player in self.playersinside) {
    if(!isDefined(player.var_865e05e9fa3040f9)) {
      self.var_77f46a6090b89414[self.var_77f46a6090b89414.size] = player;
      player thread br_dmz_extract::playerexfiltimer(self.origin, self.var_80c58b306173b9c3, 2000);
    }
  }

  while(self.var_80c58b306173b9c3 > 0) {
    self.var_80c58b306173b9c3 -= 1;
    wait 1;
  }
}

function function_f95a60cad2fd737b() {
  self endon(#"death");
  level endon(#"game_ended");
  var_e1c40ae467d4d43f = [];

  while(true) {
    wait 1;
    var_bd0c73bc205cd4ee = utility::playersincylinder(self.origin, 665, undefined, 500);

    foreach(player in var_bd0c73bc205cd4ee) {
      if(!isDefined(var_e1c40ae467d4d43f[player.guid])) {
        var_e1c40ae467d4d43f[player.guid] = gettime();
      }

      if(gettime() - var_e1c40ae467d4d43f[player.guid] > 5000) {
        player hud_message::showerrormessage(%"mp_dmz_missions/hostage_heli_msg");
        var_e1c40ae467d4d43f[player.guid] = gettime();
      }
    }

    if(var_bd0c73bc205cd4ee.size == 0) {
      break;
    }
  }
}

function function_30ddd294f2f9a4f5(heli) {
  heli waittill(#"death");

  if(isalive(self.hostage) && self.var_1abbea3134503216) {
    self.hostage ai_mp_controller::function_4e92866e05e4c204();
  }

  if(isDefined(self.var_5d3b7b3c41fa80f0)) {
    self.var_5d3b7b3c41fa80f0 delete();
  }
}

function function_1c864efef16c49da() {
  alllocations = utility::array_randomize(utility::getStructArray("hostage_setup", "targetname"));
  validlocations = [];
  helinodes = utility::array_randomize(utility::getStructArray("dmz_hostage_exfil", "script_noteworthy"));

  foreach(loc in alllocations) {
    isvalid = 1;

    if(!isDefined(loc.target)) {
      continue;
    }

    spawnlocs = utility::getStructArray(loc.target, "targetname");

    foreach(spawnloc in spawnlocs) {
      if(spawnloc.script_noteworthy == "hostage") {
        pos = getclosestpointonnavmesh(spawnloc.origin);

        if(distance(pos, spawnloc.origin) > 100) {
          isvalid = 0;
          break;
        }
      }
    }

    if(!isvalid) {
      continue;
    }

    fortress = ai_fortress::function_a342bb675c7cb16e(loc.origin, "hostage_forts");

    if(!isDefined(fortress)) {
      continue;
    }

    if(distance2dsquared(fortress.origin, loc.origin) > level.var_36fa653c46fe3937.var_dc17b34507b46909 * level.var_36fa653c46fe3937.var_dc17b34507b46909 || arraycontains(level.var_df22daa69acc2d5.chosenfortresses, fortress)) {
      continue;
    }

    mindist = 12000;

    foreach(heli in helinodes) {
      dist = distance(loc.origin, heli.origin);

      if(!heli.chosen && dist < mindist) {
        mindist = dist;
        loc.helinode = heli;
      }
    }

    if(isDefined(loc.helinode)) {
      loc.helinode.chosen = 1;
    } else {
      isvalid = 0;
    }

    if(isvalid) {
      validlocations[validlocations.size] = loc;
    }
  }

  return validlocations;
}

function debughostage() {
  while(true) {
    if(getdvarint(@ "scr_drop_hostage", 0)) {
      setDvar(@ "scr_drop_hostage", 0);

      if(isDefined(self.carryingplayer)) {
        drophostage(1);
      }
    }

    waitframe();
  }
}

# /