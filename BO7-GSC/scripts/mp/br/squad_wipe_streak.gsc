/***********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\squad_wipe_streak.gsc
***********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\mp\br\gametypes\br_contract_manager.gsc;
#using scripts\mp\br\gametypes\br_public.gsc;
#using scripts\mp\br\gametypes\br_gametype_resurgence.gsc;
#using script_56e2519a4d33f9a2;
#using scripts\common\callbacks;
#using scripts\common\devgui;
#using scripts\common\system;
#using scripts\common\trace;
#using scripts\common\utility;
#using scripts\mp\challenges;

#namespace squad_wipe_streak;

function private autoexec __init__system__() {
  system::register(#"hash_3c259d18b5ab05c4", undefined, undefined, &function_469c137708429f82);
}

function function_469c137708429f82() {
  if(getdvarint(@ "hash_ed2161e847be7d53", 0)) {
    return;
  }

  if(level.gametypebundle.var_3ced6f0a7db412d5) {
    level callback::add(#"register_team_data", &register_team_data);
    level callback::add(#"on_squad_wiped", &on_squad_wiped);
  }

  if(level.gametypebundle.var_5db5bae60ad1d589) {
    level callback::add(#"on_squad_eliminated", &on_squad_eliminated_count);
    register_dialog();
  }

  debug_init();
}

function private register_dialog() {
  game["dialog"]["squad_wipe_streak_" + "leader"] = "rsec_wzan_rwsl_01";
  game["dialog"]["squad_wipe_streak_" + "kill_leader"] = "rsec_wzan_rwsk";
  game["dialog"]["squad_wipe_streak_" + "fun_killer"] = "rses_wzan_rwsf";
  game["dialog"]["squad_wipe_streak_" + "milestone"] = "rses_wzan_rwsm";
  game["dialog"]["squad_count_" + "ten_squads"] = "rsre_wzan_rtsr";
  game["dialog"]["squad_count_" + "five_squads"] = "rsre_wzan_rfsr";
  game["dialog"]["squad_count_" + "three_squads"] = "rsre_wzan_rtss";
}

function private on_squad_wiped(params) {
  attackers = params.attackers;
  victim = params.victim;

  if(!isDefined(victim)) {
    if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
      logstring("[SQUAD WIPE] There was no victim.");
    }

    return;
  }

  if(!isDefined(victim.attacker)) {
    if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
      logstring("[SQUAD WIPE] There was no attacker on the victim.");
    }

    return;
  }

  if(!isDefined(attackers) || attackers.size == 0) {
    if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
      logstring("[SQUAD WIPE] There were no attackers for the victim.");
    }

    return;
  }

  if(!isPlayer(victim.attacker)) {
    if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
      logstring("[SQUAD WIPE] Attacker wasn't a player it was: " + (victim.attacker.classname ?? "undefined"));
    }

    return;
  }

  if(victim.attacker == victim) {
    if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
      logstring("[SQUAD WIPE] Attacker was the victim, it was a suicide? Player: " + victim.name + " Team: " + victim.team);
    }

    return;
  }

  found_attacker = arraycontains(attackers, victim.attacker);

  if(!found_attacker) {
    attackersprint = "";

    if(isDefined(attackers)) {
      attackersprint += "Attackers size " + attackers.size + "Attackers: ";

      foreach(attacker in attackers) {
        attackersprint += " ";
        attackersprint += isDefined(attacker) ? attacker.name : "undefined";
      }
    } else {
      attackersprint = "Undefined attackers list";
    }

    assert(0, "<dev string:x24>" + "<dev string:x46>" + attackersprint);
  }

  params = {
    #notification: "team_wiped", #victim: victim, #attacker: victim.attacker, #var_1b23ddc8ce97801a: "squad_wipes"};
  level function_b2d210efe2b507de(params);
  attacker_streak = level teams::getteamdata(victim.attacker.team, "squad_wipes");

  if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
    logstring("[SQUAD WIPE] Attacker: " + victim.attacker.name + " | Victim: " + victim.name + " | Attacker Wipe Count: " + attacker_streak);
  }
}

function private on_squad_eliminated_count(params) {
  switch (params.var_8fa408a4f116e242) {
    case 10:
      dialog = "squad_count_" + "ten_squads";
      break;
    case 5:
      dialog = "squad_count_" + "five_squads";
      break;
    case 3:
      dialog = "squad_count_" + "three_squads";
      break;
    default:
      dialog = undefined;
      break;
  }

  if(isDefined(dialog)) {
    br_public::brleaderdialog(dialog, 1, undefined, undefined, 1, undefined, "dx_br_smis_");
  }
}

function private function_b2d210efe2b507de(params) {
  var_1b23ddc8ce97801a = params.var_1b23ddc8ce97801a;
  attacker = params.attacker;
  victim = params.victim;
  notification = params.notification;
  dialogues = [];
  level teams::modifyteamdata(attacker.team, var_1b23ddc8ce97801a, 1);
  victim_streak = level teams::getteamdata(victim.team, "curr_" + var_1b23ddc8ce97801a);

  if(victim_streak > 0) {
    dialogues[dialogues.size] = {
      #priority: 50, #dialog: "fun_killer"};

    if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
      logstring("[SQUAD WIPE COMMON] " + attacker.team + " stopped team " + victim.team + " that was on a streak of " + victim_streak);
    }
  }

  best_team = function_586d3f997c420117(var_1b23ddc8ce97801a);

  if(isDefined(best_team)) {
    if(best_team.team == victim.team) {
      dialogues[dialogues.size] = {
        #priority: 75, #dialog: "kill_leader"};

      if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
        logstring("[SQUAD WIPE COMMON] " + attacker.team + " eliminated the best team " + victim.team);
      }
    }
  }

  level teams::setteamdata(victim.team, "curr_" + var_1b23ddc8ce97801a, 0);
  level teams::modifyteamdata(attacker.team, "curr_" + var_1b23ddc8ce97801a, 1);
  attacker_streak = level teams::getteamdata(attacker.team, "curr_" + var_1b23ddc8ce97801a);
  var_f0c1e0599a56bfad = level teams::getteamdata(attacker.team, "best_" + var_1b23ddc8ce97801a);

  if(attacker_streak > var_f0c1e0599a56bfad) {
    level teams::setteamdata(attacker.team, "best_" + var_1b23ddc8ce97801a, attacker_streak);
  }

  level function_dcd63c991ad449e(attacker.team, attacker_streak, var_1b23ddc8ce97801a, notification);
  level notify(notification + "_" + victim.team);
  prev_best = best_team;
  best_team = function_586d3f997c420117(var_1b23ddc8ce97801a);

  if(isDefined(best_team)) {
    if(!isDefined(prev_best) || isDefined(prev_best) && prev_best.team != best_team.team) {
      dialogues[dialogues.size] = {
        #priority: 100, #dialog: "leader"};

      if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
        logstring("[SQUAD WIPE COMMON] " + best_team.team + " became the best team beating team " + (!isDefined(prev_best) ? "none" : prev_best.team) + " with count of " + best_team.streak);
      }
    }
  }

  if(attacker_streak > 1 && attacker_streak % 2 == 1) {
    dialogues[dialogues.size] = {
      #priority: 25, #dialog: "milestone"};

    if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
      logstring("[SQUAD WIPE COMMON] " + attacker.team + " is on a consecutive streak at " + attacker_streak);
    }
  }

  if(dialogues.size > 0) {
    selected_entry = dialogues[0];

    if(dialogues.size > 1) {
      foreach(entry in dialogues) {
        if(entry.priority >= selected_entry.priority) {
          selected_entry = entry;
        }
      }
    }

    if(level.gametypebundle.var_c11b16e0c17d7f14) {
      br_public::brleaderdialogteam("squad_wipe_streak_" + selected_entry.dialog, attacker.team, 1, 2.5, undefined, "dx_br_smis_");

      if(getdvarint(@ "hash_30bdc56c2a2ef592", 1)) {
        logstring("[SQUAD WIPE COMMON] Playing dialog: " + selected_entry.dialog + " to " + attacker.team);
      }
    }
  }

  if(level.gametypebundle.var_5db06ed56b3edaa) {
    function_7f9f39bdef5ccab9(victim);
  }

  challenges::function_d2b9666e88748bb0(params.attacker, attacker_streak);
  function_599bd06f45ea28df(attacker_streak, victim_streak);
}

function private function_586d3f997c420117(var_1b23ddc8ce97801a) {
  best_team = {
    #team: undefined, #streak: 0
  };

  foreach(team in level.teamnamelist) {
    streak = level teams::getteamdata(team, "curr_" + var_1b23ddc8ce97801a);

    if(streak > 0 && streak > best_team.streak) {
      best_team.streak = streak;
      best_team.team = team;
    }
  }

  return best_team.streak > 0 ? best_team : undefined;
}

function function_7f9f39bdef5ccab9(victim) {
  trace_height = 5000;
  var_bfd60cc8b96329a8 = killstreak_utility::getkillstreakairstrikeheightent();

  if(isDefined(var_bfd60cc8b96329a8)) {
    trace_height = var_bfd60cc8b96329a8.origin[2];
  }

  contents = trace::create_contents(0, 1, 1);
  trace = trace::ray_trace((victim.origin[0], victim.origin[1], trace_height), victim.origin, [victim], contents);
  outpos = trace["position"] ?? victim.origin;
  utility::delaythread(0.2, &function_2d2bfe6bff0ba19f, outpos);
}

function private function_2d2bfe6bff0ba19f(outpos) {
  level endon(#"game_ended");
  br_contract_manager::utilflare_shootflare(outpos, "elimination_flare");
}

function private function_9149b1f6d6757978(a, b) {
  if(!isDefined(a.var_1780e260b7a4266)) {
    a.var_1780e260b7a4266 = -1;
  }

  if(!isDefined(b.var_1780e260b7a4266)) {
    b.var_1780e260b7a4266 = -1;
  }

  return a.var_1780e260b7a4266 <= b.var_1780e260b7a4266;
}

function private function_dcd63c991ad449e(team, streak, var_1b23ddc8ce97801a, notification) {
  level endon(#"game_ended");
  timer = function_523bd62c54c63640();

  if(level.gametypebundle.var_cef73dde709e6ce7 && streak > 1) {
    timer += function_6819f55bd5c5add4(team);
  }

  level thread function_baadcdb21b960eae(team, timer, var_1b23ddc8ce97801a, notification);
  timer = int(gettime() + timer * 1000);

  foreach(player in teams::getteamdata(team, "players")) {
    player setclientomnvar("ui_br_squad_wipe_streak_timer_end_ms", timer);
    player setclientomnvar("ui_br_squad_wipe_streak_count", streak);
  }
}

function private function_523bd62c54c63640() {
  return level.gametypebundle.var_aa6c25084772080a;
}

function private function_6819f55bd5c5add4(team) {
  timer = 0;

  foreach(player in teams::getteamdata(team, "players")) {
    timer = player getclientomnvar("ui_br_squad_wipe_streak_timer_end_ms");

    if(timer > 0) {
      timer -= gettime();
      timer *= 0.001;
      break;
    }
  }

  assert(timer > 0, "<dev string:xa7>");
  return timer;
}

function private function_baadcdb21b960eae(team, time, var_1b23ddc8ce97801a, notification) {
  level endon(#"game_ended");
  level endon(notification + "_" + team);
  level endon("wipestreak_ended_" + team);
  level notify("wipestreak_timer_" + team);
  level endon("wipestreak_timer_" + team);
  wait time;

  foreach(player in teams::getteamdata(team, "players")) {
    player setclientomnvar("ui_br_squad_wipe_streak_timer_end_ms", 0);
    player setclientomnvar("ui_br_squad_wipe_streak_count", 0);
  }

  level teams::setteamdata(team, "curr_" + var_1b23ddc8ce97801a, 0);
  level notify("wipestreak_ended_" + team);
}

function private register_team_data(params) {
  foreach(team in level.teamnamelist) {
    level.teamdata[team]["squad_wipes"] = 0;
    level.teamdata[team]["curr_squad_wipes"] = 0;
    level.teamdata[team]["best_squad_wipes"] = 0;
  }
}

function private function_599bd06f45ea28df(attacker_streak, victim_streak) {
  dlog_recordevent("dlog_event_br_squad_wipe", ["attacker_streak", attacker_streak, "victim_streak", victim_streak]);
}

function debug_init() {
  setdvarifuninitialized(@ "hash_980df9696fd73176", function_523bd62c54c63640());
  devgui::function_9082edeb5db93280("<dev string:xdf>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:xee>", "<dev string:x106>", &function_26472d97f393cdab);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x122>", "<dev string:x13a>", &function_368da4e3f892abda);
  devgui::function_581b7f2e243b8ae4("<dev string:x14e>", "<dev string:x15f>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x17f>", "<dev string:x18f>", &br_gametype_resurgence::disablerespawn);
  devgui::function_77df7fe7dd273e10();
}

function function_26472d97f393cdab() {
  shoot_pos = level.players[0].origin + anglesToForward(level.players[0].angles) * 240;
  br_contract_manager::utilflare_shootflare(shoot_pos, "<dev string:x1a6>");
}

function function_368da4e3f892abda() {
  if(!isDefined(level.teamdata[level.players[0].team]["<dev string:x1b8>"])) {
    setDvar(@ "hash_6ffa7b0113bccfb7", 0);
    register_team_data();
  }

  player = level.players[0];

  foreach(player in level.players) {
    if(!player ishost()) {
      break;
    }
  }

  assert(!player ishost(), "<dev string:x1c4>");
  player.attacker = level.players[0];
  params = {
    #victim: player, #attackers: [level.players[0]]
  };
  on_squad_wiped(params);
}

# /