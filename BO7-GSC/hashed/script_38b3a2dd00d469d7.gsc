/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_38b3a2dd00d469d7.gsc
**********************************************/

#using script_11083f13727030d8;
#using script_194f8050b4a6d3a1;
#using script_37a945f9ae16cee7;
#using script_3c8ea7f78632414c;
#using script_49ad4836e54c2e6b;
#using script_596b87215f1ff115;
#using script_691d79163b791604;
#using script_7c4db7d2697593e7;
#using scripts\common\devgui;
#using scripts\common\utility;
#using scripts\mp\flags;
#using scripts\mp\gamescore;
#using scripts\mp\hud_message;

#namespace namespace_65703d98c062a7d0;

function function_ed593bc5a05a19eb() {
  if(level.var_1304fc1c8fb51e7b) {
    return;
  }

  level.var_1304fc1c8fb51e7b = {
    #var_612b971b8b1c862f: undefined, #var_553aab4d2c8eb9f3: level.var_4e147a96a4a5740d.var_553aab4d2c8eb9f3 ?? 1, #var_9677e94dfea80783: level.var_4e147a96a4a5740d.var_9677e94dfea80783 ?? 1, #var_924db0d59654bc47: level.var_4e147a96a4a5740d.var_924db0d59654bc47 ?? 120, #active: undefined, #var_4b15be3c28955f3d: [], #pool: [], #tasks: []
  };
}

function function_2a85d7cbd3e7f496(player, var_248ed9bc63655911) {
  if(!player || !isPlayer(player)) {
    return;
  }

  player setclientomnvar(o "ui_clash_ops_active_task_index", var_248ed9bc63655911 ?? 0);
  player setclientomnvar("ui_clash_ops_task_completed", 0);
  player setclientomnvar("ui_clash_ops_task_failed", 0);
}

function function_e2df64b463ccd208(var_248ed9bc63655911) {
  foreach(player in level.players) {
    function_2a85d7cbd3e7f496(player, var_248ed9bc63655911);

    if(var_248ed9bc63655911 && var_248ed9bc63655911 > 0) {
      player thread hud_message::showsplash(#"hash_c24aef19e19686e9");
    }
  }
}

function function_b6c9a99e105db370(team, task = level.var_1304fc1c8fb51e7b.active) {
  if(team == "allies") {
    var_9c50b221a89eddb8 = o "ui_clash_ops_ally_progress_count";
  } else if(team == "axis") {
    var_9c50b221a89eddb8 = o "ui_clash_ops_axis_progress_count";
  }

  if(!var_9c50b221a89eddb8) {
    return;
  }

  progress = task.teamprogress[team] ?? 0;
  setomnvar(var_9c50b221a89eddb8, progress);
}

function function_773a5696d51dd0f1(var_3c364bd0237b3818, settings) {
  function_ed593bc5a05a19eb();
  assert(var_3c364bd0237b3818, "<dev string:x24>");
  assert(settings, "<dev string:x56>");

  if(level.var_1304fc1c8fb51e7b.tasks[var_3c364bd0237b3818]) {
    assertmsg("<dev string:x82>");
    return;
  }

  var_ef9fa638adec5dee = {
    #var_35984ea168f26cc6: settings.var_a0b28827c4a84871 ?? 500, #var_f793fa4df05a759d: settings.var_f793fa4df05a759d, #var_2da83546fe01d8b: settings.var_2da83546fe01d8b, #description: settings.description, #title: settings.title, #weight: settings.var_d510f1926ab220cf ?? 1, #timelimit: settings.defaulttimelimit ?? level.var_1304fc1c8fb51e7b.var_924db0d59654bc47, #var_d43a28988249f8e5: settings.var_a689daceff70fb12 ?? 25, #callbacks: settings.callbacks, #var_3c364bd0237b3818: var_3c364bd0237b3818
  };
  level.var_1304fc1c8fb51e7b.tasks[var_3c364bd0237b3818] = var_ef9fa638adec5dee;
}

function start() {
  function_ed593bc5a05a19eb();
  function_5de471df1944c450();

  if(level.var_1304fc1c8fb51e7b.pool.size == 0) {
    assertmsg("<dev string:xbd>");
    return;
  }

  level thread function_923ba1180ef69e02();

  level thread function_411096c8573fee3c();
}

function function_5de471df1944c450() {
  level.var_1304fc1c8fb51e7b.pool = [];

  if(level.var_4e147a96a4a5740d.tasklist) {
    var_248ed9bc63655911 = 1;

    foreach(entry in level.var_4e147a96a4a5740d.tasklist) {
      var_ef9fa638adec5dee = level.var_1304fc1c8fb51e7b.tasks[entry.var_3c364bd0237b3818];
      assert(var_ef9fa638adec5dee, "<dev string:x11c>" + entry.var_3c364bd0237b3818);
      var_9fd2d90b25fb5ca8 = {
        #var_f793fa4df05a759d: entry.var_f793fa4df05a759d ?? var_ef9fa638adec5dee.var_f793fa4df05a759d, #var_2da83546fe01d8b: entry.var_2da83546fe01d8b ?? var_ef9fa638adec5dee.var_2da83546fe01d8b, #description: entry.descriptionstring ?? var_ef9fa638adec5dee.description, #title: entry.titlestring ?? var_ef9fa638adec5dee.title, #var_248ed9bc63655911: var_248ed9bc63655911, #weight: entry.weight ?? var_ef9fa638adec5dee.weight, #timelimit: entry.timelimitoverride ?? var_ef9fa638adec5dee.timelimit, #var_35984ea168f26cc6: entry.var_35984ea168f26cc6 ?? var_ef9fa638adec5dee.var_35984ea168f26cc6, #var_d43a28988249f8e5: entry.var_d43a28988249f8e5 ?? var_ef9fa638adec5dee.var_d43a28988249f8e5, #callbacks: var_ef9fa638adec5dee.callbacks, #var_3c364bd0237b3818: var_ef9fa638adec5dee.var_3c364bd0237b3818
      };
      level.var_1304fc1c8fb51e7b.pool[level.var_1304fc1c8fb51e7b.pool.size] = var_9fd2d90b25fb5ca8;
      var_248ed9bc63655911++;
    }
  }
}

function function_6016e687fa78e592(var_248ed9bc63655911) {
  foreach(entry in level.var_1304fc1c8fb51e7b.pool) {
    if(entry.var_248ed9bc63655911 == var_248ed9bc63655911) {
      return entry;
    }
  }
}

function function_411096c8573fee3c() {
  level endon(#"game_ended");
  flags::gameflagwait("prematch_values_reset");
  level.dogtagsenabled = undefined;

  while(!level.gameended) {
    function_7513e89d91b57aac();

    task = function_c68f7b5aca9c375a();

    if(!task) {
      break;
    }

    function_7923e6db55b12da2(task);
  }
}

function function_c68f7b5aca9c375a() {
  var_baca61f6f72a45be = function_6016e687fa78e592(level.var_1304fc1c8fb51e7b.var_e5f5d49ac1e3f0fe);

  if(var_baca61f6f72a45be) {
    level.var_1304fc1c8fb51e7b.var_e5f5d49ac1e3f0fe = undefined;
    level.var_1304fc1c8fb51e7b.var_4b15be3c28955f3d[level.var_1304fc1c8fb51e7b.var_4b15be3c28955f3d.size] = var_baca61f6f72a45be.var_248ed9bc63655911;
    function_e2df64b463ccd208(var_baca61f6f72a45be.var_248ed9bc63655911);
    return var_baca61f6f72a45be;
  }

  candidates = [];
  weights = [];

  foreach(entry in level.var_1304fc1c8fb51e7b.pool) {
    if(entry.weight == 0) {
      continue;
    }

    if(arraycontains(level.var_1304fc1c8fb51e7b.var_4b15be3c28955f3d, entry.var_248ed9bc63655911)) {
      continue;
    }

    candidates[candidates.size] = entry;
    weights[weights.size] = entry.weight;
  }

  if(candidates.size == 0) {
    foreach(entry in level.var_1304fc1c8fb51e7b.pool) {
      if(entry.weight == 0) {
        continue;
      }

      if(entry.var_248ed9bc63655911 == utility::function_f1933af772476229(level.var_1304fc1c8fb51e7b.var_4b15be3c28955f3d)) {
        continue;
      }

      candidates[candidates.size] = entry;
      weights[weights.size] = entry.weight;
    }

    level.var_1304fc1c8fb51e7b.var_4b15be3c28955f3d = [];
  }

  if(candidates.size == 0) {
    return;
  }

  chosen = utility::random_weighted(candidates, weights);
  level.var_1304fc1c8fb51e7b.var_4b15be3c28955f3d[level.var_1304fc1c8fb51e7b.var_4b15be3c28955f3d.size] = chosen.var_248ed9bc63655911;
  function_e2df64b463ccd208(chosen.var_248ed9bc63655911);
  return chosen;
}

function function_7923e6db55b12da2(task) {
  level.var_1304fc1c8fb51e7b.active = task;
  task.teamprogress = [];

  foreach(team in level.teamnamelist) {
    task.teamprogress[team] = 0;
    function_b6c9a99e105db370(team, task);
  }

  task.starttime = gettime();
  var_888b8b48dc27260a = utility::function_4b74c15943231980(task.timelimit);
  setomnvar(o "ui_clash_ops_active_task_time", task.starttime + int(var_888b8b48dc27260a));

  if(task.callbacks.begin) {
    [[task.callbacks.begin]](task);
  }

  namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_2c095264500886f5", level.players);
  level childthread function_3bf5c5d2a5598bd(task);
  level utility::waittill_notify_or_timeout(#"hash_974fecacc94e1b75", task.timelimit);

  if(task.callbacks.end) {
    [[task.callbacks.end]](task);
  }

  level notify(#"hash_974fecacc94e1b75");
  winner = function_fa09a5d8a33e7dd1(task);
  function_482dde0fe223455(task, winner);
  wait 0.5;
  function_e2df64b463ccd208(0);
  setomnvar(o "ui_clash_ops_active_task_time", 0);
  level.var_1304fc1c8fb51e7b.active = undefined;
}

function function_3bf5c5d2a5598bd(task) {
  level endon(#"hash_974fecacc94e1b75", #"game_ended");
  assert(task.timelimit - 30 > 0, "<dev string:x155>");
  wait task.timelimit - 30;
  dialog::leaderdialogonplayers(#"hash_aad402724ea6b034", level.players);
}

function function_3e454447aae37e67(team, amount = 1) {
  if(!level.var_1304fc1c8fb51e7b.active || !team) {
    return;
  }

  if(isPlayer(self)) {
    if(!(istrue(game["practiceRound"]) || istrue(level.disablestattracking) || isagent(self))) {
      if(isDefined(self.leaderboarddata["trialPoints"])) {
        self.leaderboarddata["trialPoints"] = self.leaderboarddata["trialPoints"] + 1;
      }

      if(isDefined(level.leaderboardfunc["trialPoints"])) {
        [[level.leaderboardfunc["trialPoints"]]](self, 1);
      }

      assert(isint(1) || isfloat(1), "<dev string:x199>");

      if(isDefined(self.pers["trialPoints"])) {
        self.pers["trialPoints"] = self.pers["trialPoints"] + 1;
      }
    }

    stats::setextrascore0(self.pers["trialPoints"], "trialPoints");
    namespace_26d230c726563961::playlocalsoundfx(#"hash_fd6947a198eb2093");
    thread points::doscoreevent(level.var_4e147a96a4a5740d.var_c9888cb81b4e2b8d);
  }

  newscore = (level.var_1304fc1c8fb51e7b.active.teamprogress[team] ?? 0) + amount;
  level.var_1304fc1c8fb51e7b.active.teamprogress[team] = min(level.var_1304fc1c8fb51e7b.active.var_d43a28988249f8e5, newscore);
  function_b6c9a99e105db370(team, level.var_1304fc1c8fb51e7b.active);

  if(level.var_1304fc1c8fb51e7b.active.teamprogress[team] >= level.var_1304fc1c8fb51e7b.active.var_d43a28988249f8e5) {
    level notify(#"hash_974fecacc94e1b75");
  }

  gamescore::giveteamscoreforobjective(team, amount, 0);
}

function function_fa09a5d8a33e7dd1(task) {
  bestteam = undefined;
  bestvalue = -1;
  TIE = 0;

  foreach(team in level.teamnamelist) {
    value = task.teamprogress[team] ?? 0;

    if(value > bestvalue) {
      bestvalue = value;
      bestteam = team;
      TIE = 0;
      continue;
    }

    if(value == bestvalue) {
      TIE = 1;
    }
  }

  if(TIE || bestvalue <= 0) {
    return;
  }

  return bestteam;
}

function function_482dde0fe223455(task, winner) {
  namespace_cbd0b0bbeaeb9c83::function_fbb68e9710fe5fae();

  if(winner) {
    winnerplayers = teams::getteamdata(winner, "players");
    dialog::leaderdialogonplayers(#"hash_e51c65a9e77dddaf", winnerplayers);
    namespace_cbd0b0bbeaeb9c83::function_1abc637181e4ab6c(winner, task);
    namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_1c98b2ac83635710", winnerplayers);

    foreach(player in winnerplayers) {
      player thread hud_message::showsplash(#"hash_5d42f653d75c5dcc");
      player setclientomnvar("ui_clash_ops_task_completed", 1);
    }

    loser = team_utility::getotherteam(winner);

    if(loser) {
      var_ad0559f894b430a7 = teams::getteamdata(loser, "players");
      namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_e323d123a6f386", var_ad0559f894b430a7);
      dialog::leaderdialogonplayers(#"hash_f17fbaaf41a81c8e", var_ad0559f894b430a7);

      foreach(player in var_ad0559f894b430a7) {
        player thread hud_message::showsplash(#"hash_7022d24ad49b1b7d");
        player setclientomnvar("ui_clash_ops_task_failed", 1);
      }

      namespace_af3606d8beaf91b8::function_c44cb6c83f836405(loser);
      level.var_1304fc1c8fb51e7b.var_612b971b8b1c862f = loser;
    }

    return;
  }

  foreach(team in level.teamnamelist) {
    gamescore::giveteamscoreforobjective(team, level.var_1304fc1c8fb51e7b.var_553aab4d2c8eb9f3, 1);
    namespace_cbd0b0bbeaeb9c83::function_1abc637181e4ab6c(team, task);
  }

  if(level.var_1304fc1c8fb51e7b.var_612b971b8b1c862f) {
    namespace_af3606d8beaf91b8::function_c44cb6c83f836405(level.var_1304fc1c8fb51e7b.var_612b971b8b1c862f);
  }

  namespace_26d230c726563961::function_e319dc8e16c85fcb(#"hash_34d42ac7541fb6e", level.players);
}

function function_8f24e9de882ebe79() {
  return level.var_1304fc1c8fb51e7b.active;
}

function function_33744750fdce2ce(player) {
  if(!player.pers["trialPoints"]) {
    if(!isDefined(player.pers["trialPoints"])) {
      player.pers["trialPoints"] = 0;
    }
  }

  if(!function_8f24e9de882ebe79()) {
    return;
  }

  namespace_cbd0b0bbeaeb9c83::onplayerconnect(player);
  function_2a85d7cbd3e7f496(player, level.var_1304fc1c8fb51e7b.active.var_248ed9bc63655911);
}

function function_44ac26ccf8918a7(player, spawndata) {
  if(!function_8f24e9de882ebe79()) {
    return;
  }

  namespace_cbd0b0bbeaeb9c83::onplayerspawn(player);
  function_2a85d7cbd3e7f496(player, level.var_1304fc1c8fb51e7b.active.var_248ed9bc63655911);
  function_b6c9a99e105db370("allies", level.var_1304fc1c8fb51e7b.active);
  function_b6c9a99e105db370("axis", level.var_1304fc1c8fb51e7b.active);
  callbacks = level.var_1304fc1c8fb51e7b.active.callbacks;

  if(callbacks.onspawn && player) {
    player thread[[callbacks.onspawn]](spawndata);
  }
}

function function_bff624d5c128c599(deathdata) {
  if(!function_8f24e9de882ebe79()) {
    return;
  }

  callbacks = level.var_1304fc1c8fb51e7b.active.callbacks;

  if(callbacks.onkilled && deathdata.victim) {
    deathdata.victim thread[[callbacks.onkilled]](deathdata);
  }
}

function function_58ed6f42d666abc7(player, damagedata) {
  if(!function_8f24e9de882ebe79()) {
    return;
  }

  callbacks = level.var_1304fc1c8fb51e7b.active.callbacks;

  if(callbacks.ondamaged && player) {
    player thread[[callbacks.ondamaged]](damagedata);
  }
}

function function_658cc6d2c8ec3d2(player, var_c7eaf33350cac458) {
  if(!function_8f24e9de882ebe79()) {
    return;
  }

  callbacks = level.var_1304fc1c8fb51e7b.active.callbacks;

  if(callbacks.ondisconnect && player) {
    player thread[[callbacks.ondisconnect]](var_c7eaf33350cac458);
  }
}

function function_923ba1180ef69e02() {
  level endon(#"game_ended");
  wait 0.5;
  devgui::function_9082edeb5db93280("<dev string:x1bf>");
  devgui::function_502a7d5e4d9dfa5b("<dev string:x1e0>", "<dev string:x1f1>", &function_e4fe13cbfec396ff);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x20a>", "<dev string:x21d>", &function_c53c0cb2fd6e96fc);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x238>", "<dev string:x251>", &function_e708e623dad233e0);
  devgui::function_502a7d5e4d9dfa5b("<dev string:x272>", "<dev string:x289>", &function_8b5efa0720db9bad);
  devgui::function_77df7fe7dd273e10();
  devgui::function_9082edeb5db93280("<dev string:x2a8>");

  foreach(task in level.var_1304fc1c8fb51e7b.pool) {
    devgui::function_cd4e263c1f3018ae(function_255ceaf2f2644789(task), "<dev string:x2ca>" + task.var_248ed9bc63655911, &function_6fd13f78f02673b1, 0, task.var_248ed9bc63655911);
  }

  devgui::function_77df7fe7dd273e10();
}

function function_255ceaf2f2644789(task) {
  if(isxhash(task.var_3c364bd0237b3818)) {
    return ("<dev string:x2e0>" + task.var_248ed9bc63655911 + "<dev string:x2e2>" + getxhashsourcename(task.var_3c364bd0237b3818) + "<dev string:x2e5>" + (task.var_2da83546fe01d8b ? getxhashsourcename(task.var_2da83546fe01d8b) : "<dev string:x2e9>"));
  }

  return "<dev string:x2ed>" + task.var_248ed9bc63655911;
}

function function_7513e89d91b57aac() {
  var_e5f5d49ac1e3f0fe = getdvarint(@ "hash_f4c058fa5c0668ab", 0);

  if(var_e5f5d49ac1e3f0fe <= 0) {
    return;
  }

  if(!function_6016e687fa78e592(var_e5f5d49ac1e3f0fe)) {
    return;
  }

  level.var_1304fc1c8fb51e7b.var_e5f5d49ac1e3f0fe = var_e5f5d49ac1e3f0fe;
  setDvar(@ "hash_f4c058fa5c0668ab", 0);
}

function function_e4fe13cbfec396ff() {
  function_57f1fb9dc50f71db("<dev string:x2f3>");
}

function function_c53c0cb2fd6e96fc() {
  function_57f1fb9dc50f71db("<dev string:x2f8>");
}

function function_e708e623dad233e0() {
  gamescore::giveteamscoreforobjective("<dev string:x2f8>", 20, 0);
}

function function_8b5efa0720db9bad() {
  gamescore::giveteamscoreforobjective("<dev string:x2f3>", 20, 0);
}

function function_57f1fb9dc50f71db(team) {
  if(!level.var_1304fc1c8fb51e7b.active) {
    return;
  }

  foreach(teamname in level.teamnamelist) {
    if(teamname == team) {
      level.var_1304fc1c8fb51e7b.active.teamprogress[teamname] = level.var_1304fc1c8fb51e7b.active.var_d43a28988249f8e5;
      continue;
    }

    level.var_1304fc1c8fb51e7b.active.teamprogress[teamname] = 0;
  }

  level notify(#"hash_974fecacc94e1b75");
}

function function_6fd13f78f02673b1(params) {
  var_248ed9bc63655911 = int(params[0]);
  task = function_6016e687fa78e592(var_248ed9bc63655911);

  if(!task) {
    return;
  }

  level.var_1304fc1c8fb51e7b.var_e5f5d49ac1e3f0fe = var_248ed9bc63655911;

  if(!level.var_1304fc1c8fb51e7b.active) {
    return;
  }

  level notify(#"hash_974fecacc94e1b75");
}

# /