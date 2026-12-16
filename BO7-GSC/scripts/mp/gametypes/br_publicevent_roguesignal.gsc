/***************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\gametypes\br_publicevent_roguesignal.gsc
***************************************************************/

#using scripts\mp\interaction.gsc;
#using script_32d93a194074fa6a;
#using scripts\mp\loot\common_cache.gsc;
#using script_6981400abfcd765c;
#using scripts\common\callbacks;
#using scripts\common\debug;
#using scripts\common\devgui;
#using scripts\common\script;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\common\vehicle;
#using scripts\common\vehicle_occupancy;
#using scripts\mp\calloutmarkerping;
#using scripts\mp\challenges;
#using scripts\mp\gametypes\br_circle;
#using scripts\mp\gametypes\br_circle_util;
#using scripts\mp\gametypes\br_plunder;
#using scripts\mp\gametypes\br_public;
#using scripts\mp\gametypes\br_publicevents;
#using scripts\mp\hud_message;
#using scripts\mp\objidpoolmanager;
#using scripts\mp\utility\game_utility;
#using scripts\mp\utility\player;
#using scripts\mp\utility\points;
#using scripts\mp\utility\teams;
#using scripts\mp\utility\weapon_utility;

#namespace br_publicevent_roguesignal;

function autoexec main() {
  br_publicevents::function_54d95495df246a2b(%"roguesignal", &init);
}

function init(event_info) {
  if(!getdvarint(@ "hash_89b60b73bfd9d3d0", 1)) {
    return;
  }

  event_info.waitfunc = &event_wait;
  event_info.activatefunc = &event_activate;
  event_info.postinitfunc = &function_7c9778b535f2fb94;
  event_info.deactivatefunc = &event_deactivate;

  if(!isDefined(level.var_d4105546205a684c)) {
    level.var_d4105546205a684c = spawnStruct();
  }

  level.var_d4105546205a684c.currenteventtype = 0;
  level.var_d4105546205a684c.scoreboard = [];
  level.var_d4105546205a684c.eventlength = int(getdvarint(@ "hash_e21294ff91f57b89", 90) * getmatchrulesdata("brData", "circleTimeScale"));
  level.var_d4105546205a684c.eventtypes = [1, 2, 3, 4];
  level.var_d4105546205a684c.overrideeventtype = getdvarint(@ "hash_c6da18effb6c4994", 0);
  level.var_d4105546205a684c.var_c21beddc31c1000d = getDvar(@ "hash_861d51c9341fe8f9", "");

  if(getdvarint(@ "hash_5f4c8ff726eb8e87", 0)) {
    level.var_d4105546205a684c.eventtypes[level.var_d4105546205a684c.eventtypes.size] = 5;
  }

  if(level.var_d4105546205a684c.var_c21beddc31c1000d.size > 0) {
    types = strtok(level.var_d4105546205a684c.var_c21beddc31c1000d, " ");

    foreach(type in types) {
      level.var_d4105546205a684c.eventtypes = arrayremove(level.var_d4105546205a684c.eventtypes, int(type));
    }
  }

  level.var_d4105546205a684c.reward_cache = getDvar(@ "hash_876e11a369398181", "br_loot_cache_roguesignal");
  level.var_d4105546205a684c.var_6422b98a4e22e1d2 = getdvarint(@ "hash_f88e4c4cbda6bc29", 30);
  level.var_d4105546205a684c.var_90478ae18206c270 = getdvarint(@ "hash_f32e42c626fbdc2b", 1);
  level.var_d4105546205a684c.var_20b0b11854b50073 = getdvarint(@ "hash_50a6b11ae660d67a", 125);
  level.var_d4105546205a684c.use_quest_circle = getdvarint(@ "hash_ff3f8dd3d8aa4cec", 0);
  level.var_d4105546205a684c.start_buffer = getdvarfloat(@ "hash_7aaccb68b2e12714", 4.5);
  level.var_d4105546205a684c.var_d704d3a7b1e60666 = getdvarint(@ "hash_6c52f2d632e0f977", 1);
  level.var_d4105546205a684c.var_d704d3a7b1e60666 = getdvarint(@ "hash_64e3c0caa0d0a267", 0);

  if(!isDefined(level.var_d4e1d6e51b37f60b)) {
    level.var_d4e1d6e51b37f60b = [];
  }

  initdebug();
}

function function_7c9778b535f2fb94() {
  level thread function_598333d8b7b07c49();
}

function private function_598333d8b7b07c49() {
  utility::flag_wait("items_database_init");
  var_f67995529827f79 = common_cache::function_73fc13f2febd3a2("br_publicevent_roguesignal");
  var_3a99eb2f186ea940 = var_f67995529827f79.spawnlistname ?? "wz_br_spawn_list_publicevent_roguesignal";
  rewardcount = var_f67995529827f79.spawncount ?? 8;
  level.var_d4105546205a684c.var_8e92de79d1f80b82 = getDvar(@ "hash_770d1c5e79a1715", var_3a99eb2f186ea940);
  level.var_d4105546205a684c.reward_count = getdvarint(@ "hash_efdfaac9a0448588", rewardcount);
  level.var_d4105546205a684c.var_119af86901a589eb = 1;
}

function event_wait() {}

function event_activate() {
  if(!level.var_d4105546205a684c.var_119af86901a589eb) {
    script::demoforcesre("Rogue Signal public event was activated before it finished setup. This is not allowed. Is the Battle Royale circle enabled?");
    return;
  }

  event = utility::array_random(level.var_d4105546205a684c.eventtypes);

  if(level.var_d4105546205a684c.overrideeventtype > 0) {
    event = level.var_d4105546205a684c.overrideeventtype;
  }

  dialog = undefined;

  switch (event) {
    case 1:
      dialog = "rogue_signal_" + "event_type_cash";
      break;
    case 3:
      dialog = "rogue_signal_" + "event_type_damage";
      break;
    case 2:
      dialog = "rogue_signal_" + "event_type_kills";
      break;
    case 4:
      dialog = "rogue_signal_" + "event_type_caches";
      break;
    case 5:
      dialog = "rogue_signal_" + "event_type_powerups";
      break;
  }

  if(isDefined(dialog)) {
    br_public::brleaderdialog(dialog, 1, undefined, undefined, level.var_d4105546205a684c.start_buffer, undefined, "dx_br_smis_");
  }

  br_public::brleaderdialog("rogue_signal_" + "event_starting", 1, undefined, undefined, 0.5, undefined, "dx_br_smis_");
  startevent(event);
  level thread br_publicevents::function_a1af4e372c2ecc3(%"roguesignal");
}

function startevent(eventtype) {
  level endon(#"hash_f2481bd2f8fc3f6");
  level endon(#"game_ended");
  event_ref = "";

  switch (eventtype) {
    case 1:
      event_ref = "plunder";
      level callback::add("currency_add", &function_9e55d6e64116767f);
      break;
    case 3:
      event_ref = "damage";
      level callback::add(#"player_damaged", &on_player_damaged);
      break;
    case 2:
      event_ref = "kills";
      level callback::add(#"player_death", &on_player_killed);
      break;
    case 4:
      event_ref = "loot";
      level callback::add("lootcache_looted", &function_59f98c7c985cae0a);
      break;
    case 5:
      event_ref = "powerups";
      level callback::add(#"player_powerup", &function_1b88dbde3c6640a2);
      break;
  }

  level callback::add("on_squad_eliminated", &on_squad_eliminated);

  if(level.usegulag) {
    level callback::add(#"hash_c15c682d6a5dcae0", &function_2be57911534df31f);
    level callback::add(#"br_player_respawn", &function_dea19b99ffba4d9e);
  }

  level.var_d4105546205a684c.scoreboard = [];
  level.var_d4105546205a684c.currenteventtype = eventtype;

  foreach(team in level.teamnamelist) {
    if(teams::getteamcount(team) == 0) {
      continue;
    }

    function_7ceebb35c0da1c20(team, 0);
  }

  function_f00cc42bdb2fe085();
  setomnvarforallclients("ui_br_roguesignal_active", eventtype);
  br_publicevents::showsplashtoall("br_pe_roguesignal_start_" + event_ref, "splash_list_br_pe_roguesignal");
  timer = gettime() + level.var_d4105546205a684c.eventlength * 1000;
  setomnvar("ui_minimap_pulse", 1);
  setomnvar("ui_publicevent_timer_type", 14);
  setomnvar("ui_publicevent_timer", timer);

  if(eventtype == 3 || eventtype == 1) {
    level thread function_d30a4f37efe934eb();
  }

  if(ftue_progress::ftue_enabled()) {
    foreach(player in level.players) {
      if(isalive(player)) {
        player thread ftue_play(eventtype);
      }
    }
  }

  level thread function_6959120a2cbf0b80();
  wait level.var_d4105546205a684c.eventlength;
}

function event_deactivate() {
  function_31c4c5162449ac0a();
}

function function_31c4c5162449ac0a() {
  level notify(#"hash_c92b3d8dc539800a");

  switch (level.var_d4105546205a684c.currenteventtype) {
    case 1:
      level callback::remove("currency_add", &function_9e55d6e64116767f);
      break;
    case 3:
      level callback::remove(#"player_damaged", &on_player_damaged);
      break;
    case 2:
      level callback::remove(#"player_death", &on_player_killed);
      break;
    case 4:
      level callback::remove("lootcache_looted", &function_59f98c7c985cae0a);
      break;
    case 5:
      level callback::remove(#"player_powerup", &function_1b88dbde3c6640a2);
      break;
  }

  level callback::remove("on_squad_eliminated", &on_squad_eliminated);
  level.var_d4105546205a684c.currenteventtype = 0;
  level.var_d4105546205a684c.scoreboard = arraysort(level.var_d4105546205a684c.scoreboard, undefined, &sortbyscore);
  winners = [];

  for(i = 0; i < level.var_d4105546205a684c.scoreboard.size; i++) {
    if(!(isDefined(level.var_d4105546205a684c.scoreboard[i]) && isDefined(level.var_d4105546205a684c.scoreboard[i].teamid)) || level.var_d4105546205a684c.scoreboard[i].score <= 0) {
      continue;
    }

    winners[winners.size] = level.var_d4105546205a684c.scoreboard[i].teamid;

    if(winners.size == 3) {
      break;
    }
  }

  foreach(index, team in winners) {
    dialog = index == 0 ? "event_completion_top_squad" : "event_completion_top_three";
    br_public::brleaderdialogteam("rogue_signal_" + dialog, team, 1, 0.5, undefined, "dx_br_smis_");
  }

  if(winners.size > 0) {
    level function_f396d38f9a0064f0(winners, 1);
  }

  foreach(player in level.players) {
    iswinner = arraycontains(winners, player.team);

    if(!iswinner && !level.var_d4105546205a684c.var_d704d3a7b1e60666) {
      continue;
    }

    if(player br_public::isplayerinorgoingtogulag()) {
      continue;
    }

    splashname = iswinner ? "br_pe_roguesignal_success" : "br_pe_roguesignal_fail";
    player hud_message::showsplash(splashname, undefined, undefined, undefined, undefined, "splash_list_br_pe_roguesignal");
  }

  foreach(idx, team in winners) {
    foreach(player in teams::getteamdata(team, "players")) {
      player points::doscoreevent(#"br_pe_roguesignal_success");
      player br_plunder::playerplunderpickup(level.var_d4105546205a684c.var_20b0b11854b50073 * (3 - idx), undefined, undefined, 1);
      challenges::function_37e945722d6497f3(player, "br_decay_rogue_signal_top_3", 1);
    }
  }

  setomnvarforallclients("ui_br_roguesignal_active", 0);
  setomnvar("ui_minimap_pulse", 0);
  setomnvar("ui_publicevent_timer_type", 0);
  function_5abe9f7de0ccbb4();
  level notify(#"hash_f2481bd2f8fc3f6");
}

function function_f396d38f9a0064f0(team_list, is_locked = 0) {
  caches = getunusedlootcachepoints(br_circle::getnextsafecircleorigin(), br_circle::getnextsafecircleradius(), 0, 1);

  if(caches.size == 0) {
    assertmsg("<dev string:x24>");
    return;
  }

  location = utility::array_random(caches);
  cache = spawnscriptable(level.var_d4105546205a684c.reward_cache, location.origin, location.angles);
  common_cache::fillcontentsfromlist(cache, level.var_d4105546205a684c.var_8e92de79d1f80b82, level.var_d4105546205a684c.reward_count);

  if(is_locked && level.var_d4105546205a684c.var_6422b98a4e22e1d2 > 0) {
    cache.is_unlocked = 0;
    cache thread function_aabdabbe873bfef3(team_list, level.var_d4105546205a684c.var_6422b98a4e22e1d2, 5);
  } else {
    cache setscriptablepartstate("body", "closed_usable");
    cache.is_unlocked = 1;
  }

  cache thread function_e67a7708feca21aa();
  cache.var_6e39895e14c70e34 = &function_432710eed283053e;
  cache.team_list = team_list;
  cache.var_f3c44bcff6e40cee = level.var_d4105546205a684c.var_90478ae18206c270;
  cache.var_447f5cf71b08dd83 = 1;
  cache.spawn_time = gettime();

  if(level.var_d4105546205a684c.use_quest_circle) {
    cache game_utility::questcircle_create("RogueSignal_Br", cache.origin, 512);

    foreach(team in team_list) {
      foreach(player in teams::getteamdata(team, "players")) {
        cache game_utility::questcircle_showtoplayer(player);
      }
    }
  }

  level.var_d4105546205a684c.cache = cache;
  return cache;
}

function function_eaa5e4e0f709b8a5(team_list, progress) {
  objid = objidpoolmanager::requestobjectiveid(99);
  self.objidnum = objid;
  objidpoolmanager::objective_add_objective(objid, "current", self.origin + (0, 0, 64), "hud_icon_objective_roguesignal", "icon_regular");
  objidpoolmanager::function_586b631e7bbb592a(objid, 0);
  objidpoolmanager::objective_set_play_intro(objid, 1);
  objidpoolmanager::update_objective_setbackground(objid, 12);
  objidpoolmanager::function_b525bee82d7796da(objid, &"mp_br_ingame/loot_cache_roguesignal");

  foreach(team in team_list) {
    foreach(player in teams::getteamdata(team, "players")) {
      objidpoolmanager::objective_playermask_addshowplayer(objid, player);
    }
  }
}

function function_aabdabbe873bfef3(team_list, time, buffer = level.framedurationseconds) {
  level endon(#"game_ended");
  interact = interaction::register_interact(self.origin + (0, 0, 24), 64, &function_5790d1aa26931c4f);
  interact.cache = self;
  interact setusableenabled(1);
  interact interaction::function_316e9b54139e4683(&function_d4e5f5726090f0ad);
  function_eaa5e4e0f709b8a5(team_list, 1);
  wait buffer;

  foreach(team in team_list) {
    foreach(player in teams::getteamdata(team, "alivePlayers")) {
      if(player br_public::isplayerinorgoingtogulag()) {
        continue;
      }

      player calloutmarkerping::function_5d7b7302e94b97c2(self.objidnum, self.origin);
      break;
    }
  }

  thread function_609493addea9b588(time);
  objidpoolmanager::objective_set_progress(self.objidnum, 0);
  objidpoolmanager::objective_show_progress(self.objidnum, 1);
  start_time = gettime();
  completion_rate = 0;
  var_b2cf95b1a6115d01 = self.objidnum;

  while(completion_rate < 1 && isDefined(self)) {
    elapsed_time = (gettime() - start_time) / 1000;
    completion_rate = clamp(elapsed_time / time, 0, 1);
    self.completion_rate = completion_rate;

    if(isDefined(self.objidnum)) {
      objidpoolmanager::objective_set_progress(self.objidnum, completion_rate);
    }

    wait 0.1;
  }

  interact delete();

  if(!isDefined(self)) {
    function_b4a3df7120dfdadf(var_b2cf95b1a6115d01);
    return;
  }

  if(isDefined(self.objidnum)) {
    objidpoolmanager::objective_show_progress(self.objidnum, 0);
  }

  reward_cache_enable();
}

function function_609493addea9b588(time) {
  level endon(#"game_ended");

  if(time > 30) {
    wait time - 30;
  }

  playsoundatpos(self.origin, "dx_br_smis_rspe_rfcv_rsln");
}

function function_e67a7708feca21aa() {
  level endon(#"game_ended");
  self endon(#"entitydeleted");
  self endon(#"opened");
  danger_time = br_circle_util::gettimetilldangerforpoint(self.origin) + 15;
  wait danger_time;
  self setscriptablepartstate("body", "fully_open_unusable");
  function_b4a3df7120dfdadf();
  function_138bfe45c5a41bbb("gas");
  wait 5;
  self freescriptable();
}

function function_d4e5f5726090f0ad(interact, player) {
  cache = interact.cache;

  if(!cache.is_unlocked) {
    time_in_s = int(ceil(level.var_d4105546205a684c.var_6422b98a4e22e1d2 * (1 - (cache.completion_rate ?? 0))));

    if(time_in_s > 0) {
      return {
        #params: [ &"mp_br_ingame/loot_cache_roguesignal", time_in_s], #string: &"mp_br_ingame/cache_unlocked_in_x", #type: "HINT_BUTTON"};
    }
  }

  return {
    #string: &"", #type: "HINT_NOICON"};
}

function reward_cache_enable() {
  playsoundatpos(self.origin, "br_loot_cache_chest_recharge_beep_full");
  playsoundatpos(self.origin, "dx_br_smis_rspe_rfcv_rscu");
  self.is_unlocked = 1;
  self setscriptablepartstate("body", "closed_usable");
}

function function_5ab3d18c87ca0e31(items, instance) {
  if(instance.var_447f5cf71b08dd83) {
    if(utility::issharedfuncdefined(#"hash_c42f8881eda8b161", #"hash_eae9220f7917b231")) {
      items = instance utility::callsharedfunc(#"hash_c42f8881eda8b161", #"hash_eae9220f7917b231", items);
      assert(isarray(items) && items.size > 0, "<dev string:x78>" + "<dev string:xae>");
    } else {
      weapon_str = "jup_pi_raygun_mp";
      add_items = [weapon_utility::function_d2c8356dc369d9ce(weapon_str)];
      items = arraycombine(items, add_items);
    }
  }

  return items;
}

function function_b4a3df7120dfdadf(id = self.objidnum) {
  if(level.var_d4105546205a684c.use_quest_circle && isDefined(self)) {
    game_utility::questcircle_delete();
  }

  objidpoolmanager::returnobjectiveid(id);

  if(level.usegulag) {
    level callback::remove(#"hash_c15c682d6a5dcae0", &function_2be57911534df31f);
    level callback::remove(#"br_player_respawn", &function_dea19b99ffba4d9e);
  }
}

function function_432710eed283053e(instance, player) {
  if(!instance.var_f3c44bcff6e40cee && !arraycontains(instance.team_list, player.team)) {
    playsoundatpos(instance.origin, "dx_br_smis_rspe_rfcv_rsct");
    player hud_message::showerrormessage("MP_BR_INGAME/UNAUTHORIZED_ACCESS");
    return 0;
  }

  if(!instance.is_unlocked) {
    playsoundatpos(instance.origin, "dx_br_smis_rspe_rfcv_rsct");
    player hud_message::showerrormessage("MP_DMZ_MISSIONS/GEIGER_SEARCH_GC_CACHE_ERR");
    return 0;
  }

  instance notify(#"opened");
  instance function_b4a3df7120dfdadf();
  analytics_params = {
    #opened_by_winner: arraycontains(instance.team_list, player.team), #time_since_spawn_ms: gettime() - instance.spawn_time
  };
  level thread function_a9894de62e025690(analytics_params);
}

function function_5790d1aa26931c4f(player) {
  if(self.var_b316186fa10f3e2f > gettime()) {
    return;
  }

  self.var_b316186fa10f3e2f = gettime() + 3000;
  player hud_message::showerrormessage("MP_BR_INGAME/UNAUTHORIZED_ACCESS");

  if(self.completion_rate >= 0.85) {
    return;
  }

  playsoundatpos(self.origin, "dx_br_smis_rspe_rfcv_rsct");
}

function function_d30a4f37efe934eb() {
  level endon(#"hash_f2481bd2f8fc3f6");
  level endon(#"hash_c92b3d8dc539800a");
  level endon(#"game_ended");

  while(true) {
    wait 2;
    function_f00cc42bdb2fe085();
  }
}

function function_f00cc42bdb2fe085() {
  level.var_d4105546205a684c.scoreboard = arraysort(level.var_d4105546205a684c.scoreboard, undefined, &sortbyscore);

  for(i = 0; i < level.var_d4105546205a684c.scoreboard.size; i++) {
    foreach(player in teams::getteamdata(level.var_d4105546205a684c.scoreboard[i].teamid, "players")) {
      player setclientomnvar("ui_br_roguesignal_progress", level.var_d4105546205a684c.scoreboard[i].score);
      player setclientomnvar("ui_br_roguesignal_position", i);

      if(level.var_d4105546205a684c.scoreboard.size == 1) {
        continue;
      } else if(level.var_d4105546205a684c.scoreboard.size == 2) {
        player setclientomnvar("ui_br_roguesignal_progress_enemy1", level.var_d4105546205a684c.scoreboard[i == 0 ? 1 : 0].score);
        continue;
      }

      if(i == 0) {
        player setclientomnvar("ui_br_roguesignal_progress_enemy1", level.var_d4105546205a684c.scoreboard[1].score);
        player setclientomnvar("ui_br_roguesignal_progress_enemy2", level.var_d4105546205a684c.scoreboard[2].score);
        continue;
      }

      if(i == level.var_d4105546205a684c.scoreboard.size - 1) {
        player setclientomnvar("ui_br_roguesignal_progress_enemy1", level.var_d4105546205a684c.scoreboard[i - 2].score);
        player setclientomnvar("ui_br_roguesignal_progress_enemy2", level.var_d4105546205a684c.scoreboard[i - 1].score);
        continue;
      }

      player setclientomnvar("ui_br_roguesignal_progress_enemy1", level.var_d4105546205a684c.scoreboard[i - 1].score);
      player setclientomnvar("ui_br_roguesignal_progress_enemy2", level.var_d4105546205a684c.scoreboard[i + 1].score);
    }
  }
}

function sortbyscore(lhs, rhs) {
  return lhs.score >= rhs.score;
}

function function_9e55d6e64116767f(params) {
  if(self.team == params.var_86e1dfe484f8411a) {
    return;
  }

  amount = (params.amount ?? 0) * 10;
  function_7ceebb35c0da1c20(self.team, amount);
}

function on_player_killed(deathdata) {
  if(function_a195c1defda4238(deathdata)) {
    function_7ceebb35c0da1c20(deathdata.attacker.team, 1);
    function_f00cc42bdb2fe085();
  }
}

function on_player_damaged(damagedata) {
  if(function_a195c1defda4238(damagedata)) {
    total_damage = damagedata.idamage + damagedata.lightarmordamage;

    if(isDefined(damagedata.smeansofdeath) && (damagedata.smeansofdeath == "MOD_EXECUTION" || damagedata.smeansofdeath == "MOD_MELEE_TAKEDOWN")) {
      victim = damagedata.victim;
      total_damage = victim.maxarmorhealth + victim.maxhealth;
    }

    function_7ceebb35c0da1c20(damagedata.eattacker.team, total_damage);
  }
}

function function_59f98c7c985cae0a(cachedata) {
  score = 1;

  switch (cachedata.cacheinstance.type) {
    case #"hash_417c605750c7baa5":
      score = 1;
      break;
    case #"hash_4ca1dc2e1b0de0d3":
      score = 2;
      break;
    case #"hash_19ba8d41970911ad":
      score = 3;
      break;
    default:

      iprintln("<dev string:xe5>" + cachedata.instance.type);

      break;
  }

  function_7ceebb35c0da1c20(cachedata.player.team, score);
  function_f00cc42bdb2fe085();
}

function function_1b88dbde3c6640a2(params) {
  function_7ceebb35c0da1c20(params.player.team, 1);
  function_f00cc42bdb2fe085();
}

function on_squad_eliminated(params) {
  function_7ceebb35c0da1c20(params.team, function_9aca9e879e4b5881(params.team) * -1);
  function_f00cc42bdb2fe085();
}

function function_2be57911534df31f(params) {
  if(!isDefined(level.var_d4105546205a684c.cache)) {
    return;
  }

  player = params.player;
  cache = level.var_d4105546205a684c.cache;

  if(arraycontains(cache.team_list, player.team)) {
    objidpoolmanager::objective_playermask_hidefrom(cache.objidnum, player);
  }
}

function function_dea19b99ffba4d9e(params) {
  if(!isDefined(level.var_d4105546205a684c.cache)) {
    return;
  }

  player = params.player;
  cache = level.var_d4105546205a684c.cache;

  if(arraycontains(cache.team_list, player.team)) {
    objidpoolmanager::objective_playermask_addshowplayer(cache.objidnum, player);
  }
}

function function_7ceebb35c0da1c20(teamid, delta) {
  foreach(entry in level.var_d4105546205a684c.scoreboard) {
    if(entry.teamid == teamid) {
      entry.score += delta;
      return;
    }
  }

  newteamentry = spawnStruct();
  newteamentry.teamid = teamid;
  newteamentry.score = delta;
  level.var_d4105546205a684c.scoreboard[level.var_d4105546205a684c.scoreboard.size] = newteamentry;
}

function function_9aca9e879e4b5881(teamid) {
  foreach(entry in level.var_d4105546205a684c.scoreboard) {
    if(entry.teamid == teamid) {
      return entry.score;
    }
  }

  return 0;
}

function function_a195c1defda4238(data) {
  attacker = undefined;

  if(isDefined(data.attacker)) {
    attacker = data.attacker;
  } else if(isDefined(data.eattacker)) {
    attacker = data.eattacker;
  }

  if(!(isDefined(attacker) && isDefined(data.victim))) {
    return false;
  }

  victim = data.victim;

  if(attacker vehicle::is_vehicle()) {
    driver = vehicle_occupancy::get_driver(attacker);

    if(isPlayer(driver)) {
      attacker = driver;
    } else if(attacker.owners > 0) {
      owners = function_5713d46873b29625(attacker.owners);

      if(owners.size > 0) {
        attacker = owners[0];
      }
    }

    if(attacker vehicle::is_vehicle()) {
      occupants = vehicle_occupancy::get_all_occupants(attacker, 0);

      if(isarray(occupants) && occupants.size > 0) {
        attacker = occupants[getarraykeys(occupants)[0]];
      }
    }

    if(isDefined(data.attacker)) {
      data.attacker = attacker;
    } else if(isDefined(data.eattacker)) {
      data.eattacker = attacker;
    }

    if(level.var_d4105546205a684c.currenteventtype == 3) {
      data.idamage = int(min(data.idamage, victim.maxhealth));
    }
  }

  if(level.var_d4105546205a684c.currenteventtype == 3 && data.idamage + data.lightarmordamage == 0) {
    return false;
  }

  if(!isPlayer(attacker) || !isPlayer(victim)) {
    return false;
  }

  if(attacker == victim) {
    return false;
  }

  if(attacker.team == victim.team) {
    return false;
  }

  if(level.var_d4105546205a684c.currenteventtype == 3 && player::isinlaststand(victim) && !player::function_1e7ee0fc7e70248(victim)) {
    return false;
  }

  return true;
}

function private ftue_play(index) {
  level endon(#"game_ended");
  self endon(#"death_or_disconnect");

  switch (index) {
    case 1:
      tip = #"roguesignal_plunder";
      break;
    case 3:
      tip = #"roguesignal_damage";
      break;
    case 2:
      tip = #"roguesignal_kills";
      break;
    case 4:
      tip = #"roguesignal_looting";
      break;
    case 5:
      tip = #"roguesignal_powerups";
      break;
    default:
      assertmsg("<dev string:x101>" + index);
      return;
  }

  ftue_tip::function_c9cca7ed21647155(tip);
  wait 10;
  params = {
    #duration: 10
  };
  ftue_tip::function_84dafc5c5a3f97ff(tip, 1, params);
  self notify(#"currentContextualTipCompleted");
}

function function_a9894de62e025690(params) {
  eventparams = [];
  eventparams[eventparams.size] = "time_since_spawn_ms";
  eventparams[eventparams.size] = params.time_since_spawn_ms;
  eventparams[eventparams.size] = "opened_by_winner";
  eventparams[eventparams.size] = params.opened_by_winner;
}

function function_5abe9f7de0ccbb4() {
  top_scores = [];

  for(i = 0; i < 5; i++) {
    if(isDefined(level.var_d4105546205a684c.scoreboard[i])) {
      top_scores[top_scores.size] = level.var_d4105546205a684c.scoreboard[i].score;
      continue;
    }

    top_scores[top_scores.size] = 0;
  }

  eventparams = ["event_type", level.var_d4105546205a684c.currenteventtype, "top_scores", top_scores];
}

function register_dialog() {
  assert(isDefined(game["<dev string:x11f>"]));
  game["dialog"]["rogue_signal_" + "event_starting"] = "rspe_wzan_rses";
  game["dialog"]["rogue_signal_" + "event_type_kills"] = "rspe_wzan_rsek";
  game["dialog"]["rogue_signal_" + "event_type_damage"] = "rspe_wzan_rsed";
  game["dialog"]["rogue_signal_" + "event_type_caches"] = "rspe_wzan_rset";
  game["dialog"]["rogue_signal_" + "event_type_powerups"] = "rspe_wzan_rsep";
  game["dialog"]["rogue_signal_" + "event_type_cash"] = "rspe_wzan_rsec";
  game["dialog"]["rogue_signal_" + "event_completion_top_squad"] = "rspe_wzan_sect";
  game["dialog"]["rogue_signal_" + "event_completion_top_three"] = "rspe_wzan_resq";
  game["dialog"]["rogue_signal_" + "event_failure"] = "rspe_wzan_rsef";
  game["dialog"]["rogue_signal_" + "timer_nag_lead"] = "rspe_wzan_rstn";
  game["dialog"]["rogue_signal_" + "timer_nag_top"] = "rspe_wzan_rstg";
  game["dialog"]["rogue_signal_" + "performance_nag"] = "rspe_wzan_rspn";
  game["dialog"]["rogue_signal_" + "crate_claim_friendly"] = "rspe_wzan_rscs";
  game["dialog"]["rogue_signal_" + "crate_claim_enemy"] = "rspe_wzan_rsce";
  game["dialog"]["rogue_signal_" + "crate_claim_gas"] = "rspe_wzan_rscg";
}

function function_6959120a2cbf0b80() {
  level endon(#"hash_f2481bd2f8fc3f6");
  level endon(#"game_ended");

  if(level.var_d4105546205a684c.eventlength > 45) {
    timer_reminder = level.var_d4105546205a684c.eventlength - 45;
    wait timer_reminder;

    for(i = 0; i < level.var_d4105546205a684c.scoreboard.size; i++) {
      entry = level.var_d4105546205a684c.scoreboard[i];
      team = entry.teamid;
      score = entry.score;
      dialog = "performance_nag";

      if(i < 3 && score > 0) {
        dialog = i == 0 ? "timer_nag_lead" : "timer_nag_top";
      }

      br_public::brleaderdialogteam("rogue_signal_" + dialog, team, 1, 0.5, undefined, "dx_br_smis_");
    }
  }
}

function function_138bfe45c5a41bbb(type, player) {
  if(isDefined(player) && type == "opened") {
    if(arraycontains(self.team_list, player.team)) {
      br_public::brleaderdialogteam("rogue_signal_" + "crate_claim_friendly", player.team, 1, 0.5, undefined, "dx_br_smis_");
    }

    foreach(team in self.team_list) {
      if(team != player.team) {
        br_public::brleaderdialogteam("rogue_signal_" + "crate_claim_enemy", team, 1, 0.5, undefined, "dx_br_smis_");
      }
    }

    return;
  }

  if(type == "gas") {
    foreach(team in self.team_list) {
      br_public::brleaderdialogteam("rogue_signal_" + "crate_claim_gas", team, 1, 0.5, undefined, "dx_br_smis_");
    }
  }
}

function initdebug() {
  level thread setup_devgui();
}

function setup_devgui() {
  devgui::function_9082edeb5db93280("<dev string:x126>");
  devgui::function_cd4e263c1f3018ae("<dev string:x145>", "<dev string:x158>", &function_a3b1a92a836b9dba);
  devgui::function_cd4e263c1f3018ae("<dev string:x163>", "<dev string:x177>", &function_a3b1a92a836b9dba);
  devgui::function_cd4e263c1f3018ae("<dev string:x182>", "<dev string:x197>", &function_a3b1a92a836b9dba);
  devgui::function_cd4e263c1f3018ae("<dev string:x1a2>", "<dev string:x1b7>", &function_a3b1a92a836b9dba);
  devgui::function_cd4e263c1f3018ae("<dev string:x1c2>", "<dev string:x1d9>", &function_a3b1a92a836b9dba);
  devgui::function_cd4e263c1f3018ae("<dev string:x1e4>", "<dev string:x1ee>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x1f7>", "<dev string:x209>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x212>", "<dev string:x228>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x231>", "<dev string:x24b>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x254>", "<dev string:x26c>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x275>", "<dev string:x291>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x29a>", "<dev string:x2b9>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x2c2>", "<dev string:x2d9>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x2e2>", "<dev string:x2f5>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x2fe>", "<dev string:x314>", &function_f40711239a29adb9);
  devgui::function_cd4e263c1f3018ae("<dev string:x31d>", "<dev string:x32f>", &function_f40711239a29adb9);
  devgui::function_77df7fe7dd273e10();
}

function function_a3b1a92a836b9dba(params) {
  level.var_d4105546205a684c.overrideeventtype = int(params[0]);
  level thread br_publicevents::function_3cacd19bcd0bc75b(%"roguesignal");
}

function function_f40711239a29adb9(params) {
  player = level.player;

  switch (int(params[0])) {
    case 0:
      level thread br_publicevents::function_a1af4e372c2ecc3(%"roguesignal");
      break;
    case 1:
      function_e1d2c1827615e8f1(player);
      break;
    case 2:
      tracestart = player getEye();
      forward = anglesToForward(player getplayerangles());
      traceend = tracestart + forward * 5000;
      traceresults = trace::ray_trace(tracestart, traceend, player);

      if(isDefined(traceresults["<dev string:x339>"]) && isPlayer(traceresults["<dev string:x339>"]) && isbot(traceresults["<dev string:x339>"])) {
        player = traceresults["<dev string:x339>"];
        function_e1d2c1827615e8f1(player);
      }

      break;
    case 3:
      function_7ceebb35c0da1c20(player.team, 100000);
      level thread br_publicevents::function_a1af4e372c2ecc3(%"roguesignal");
      break;
    case 4:
      function_7ceebb35c0da1c20("<dev string:x340>", 100000);
      level thread br_publicevents::function_a1af4e372c2ecc3(%"roguesignal");
      break;
    case 5:
      cache = function_f396d38f9a0064f0([player.team], 0);
      player setOrigin(cache.origin + (0, 0, 24));
      break;
    case 6:
      cache = function_f396d38f9a0064f0(["<dev string:x340>"], 1);
      player setOrigin(cache.origin + (0, 0, 24));
      break;
    case 7:
      level thread function_2adad0c7b7b5d055();
      break;
    case 8:
      player hud_message::showsplash("<dev string:x345>", undefined, undefined, undefined, undefined, "<dev string:x35c>");
      break;
    case 9:
      player hud_message::showsplash("<dev string:x37a>", undefined, undefined, undefined, undefined, "<dev string:x35c>");
      break;
    case 10:
      player function_3ba6355088da38dc();
      break;
  }
}

function function_e1d2c1827615e8f1(player) {
  switch (level.var_d4105546205a684c.currenteventtype) {
    case 1:
      function_7ceebb35c0da1c20(player.team, 750);
      function_f00cc42bdb2fe085();
      break;
    case 3:
      function_7ceebb35c0da1c20(player.team, 150);
      function_f00cc42bdb2fe085();
      break;
    case 2:
    case 4:
    case 5:
      function_7ceebb35c0da1c20(player.team, 1);
      function_f00cc42bdb2fe085();
      break;
  }
}

function function_2adad0c7b7b5d055() {
  level notify("<dev string:x394>");
  level endon("<dev string:x394>");
  caches = getunusedlootcachepoints(br_circle::getnextsafecircleorigin(), br_circle::getnextsafecircleradius(), 0, 1);

  if(!isDefined(caches)) {
    return;
  }

  foreach(cache in caches) {
    debug::line(cache.origin, cache.origin + (0, 0, 4096), (0, 1, 1), 30, "<dev string:x394>", undefined, undefined);
  }
}

function function_3ba6355088da38dc() {
  angles = self getplayerangles();
  forward = anglesToForward(angles);
  common_cache::function_9bc018c1b8aad720("<dev string:x3d6>", self.origin + forward * 100, angles);
}

# /