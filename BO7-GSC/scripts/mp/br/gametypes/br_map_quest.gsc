/****************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_map_quest.gsc
****************************************************/

#using script_21a04df18edbd7c9;
#using scripts\mp\br\gametypes\br_circle.gsc;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\challenges;

#namespace br_map_quest;

function private autoexec __init__system__() {
  system::register(#"br_map_quest", undefined, &pre_main, &post_main);
}

function private pre_main() {
  if(!isDefined(level.br_map_quest)) {
    level.br_map_quest = {};
  }

  if(!isDefined(level.br_map_quest.quests)) {
    level.br_map_quest.quests = [];
  }

  level.br_map_quest.enabled = utility::function_edc4cc03e9e60b3e(@ "hash_6e133268c202c41", 1, level.gametypebundle.var_38c6187f2a0545b7);
}

function private post_main() {
  if(isofflinetoolrun(31)) {
    return;
  }

  if(!isbrgamemode()) {
    return;
  }

  if(level.br_map_quest.quests.size == 0) {
    return;
  }

  level thread state_watcher();

  if(function_9d276ad89d790b2f()) {
    return;
  }

  callback::add(#"game_ended", &on_game_ended);
  callback::add(#"player_connect", &on_player_connect);
  callback::add(#"player_disconnect", &on_player_disconnect);
  callback::add(#"player_death", &on_player_death);
  rejoin_utility::function_70467cdf042579e5(&function_540ebfa562a2777b);
}

function register(quest) {
  assert(isDefined(quest));

  if(!isstring(quest.name)) {
    assertmsg("<dev string:x24>" + "<dev string:x34>");
    return;
  }

  if(!isfunction(quest.on_init)) {
    assertmsg("<dev string:x24>" + "<dev string:x6b>" + quest.name + "<dev string:x72>");
    return;
  }

  if(!isDefined(level.br_map_quest)) {
    level.br_map_quest = {};
  }

  if(!isDefined(level.br_map_quest.quests)) {
    level.br_map_quest.quests = [];
  }

  quest.is_enabled = getdvarint(hashcat(@ "hash_f7f04738de3ddc40", quest.name + "_" + "enabled"), 1);
  quest.is_completed = 0;
  quest.is_successful = 0;
  quest.completed_by = [];
  quest.settings = [];
  level.br_map_quest.quests[quest.name] = quest;
}

function add_setting(setting, default_value) {
  assert(isDefined(setting) && isDefined(default_value), "<dev string:xa1>" + "<dev string:xbb>");
  assert(!(isDefined(self.settings[setting]) && isDefined("<dev string:xa1>" + "<dev string:xe1>" + setting + "<dev string:xeb>")));
  value = undefined;

  if(isstring(default_value)) {
    value = getDvar(hashcat(@ "hash_f7f04738de3ddc40", self.name + "_" + setting), default_value);
  } else if(isint(default_value)) {
    value = getdvarint(hashcat(@ "hash_f7f04738de3ddc40", self.name + "_" + setting), default_value);
  } else if(isfloat(default_value)) {
    value = getdvarfloat(hashcat(@ "hash_f7f04738de3ddc40", self.name + "_" + setting), default_value);
  } else if(isvector(default_value)) {
    value = getdvarvector(hashcat(@ "hash_f7f04738de3ddc40", self.name + "_" + setting), default_value);
  }

  if(!isDefined(value)) {
    assertmsg("<dev string:x24>" + "<dev string:xfc>" + default_value + "<dev string:x11e>");
    return;
  }

  self.settings[setting] = value;
}

function get_setting(setting) {
  assert(isDefined(self.settings[setting]), "<dev string:x131>" + self.name + "<dev string:x146>" + setting + "<dev string:x151>");
  return self.settings[setting] ?? undefined;
}

function function_9d276ad89d790b2f() {
  return !level.br_map_quest.enabled || level.var_309e3d9dac389de6;
}

function private state_watcher() {
  level endon(#"game_ended");

  if(!function_9d276ad89d790b2f()) {
    execute("precache");
  }

  utility::flag_wait("create_script_initialized");

  if(function_9d276ad89d790b2f()) {
    utility::flag_wait("onStartGameTypeFinished");
    execute("bmq_disabled");
    level.br_map_quest = undefined;
    return;
  }

  execute("init");
  utility::flag_wait("onStartGameTypeFinished");
  execute("prematch_started");

  while(true) {
    msg = level utility::waittill_any_return("prematch_done", "prematch_fade_done", "infil_animatic_complete", "br_ready_to_jump");

    if(isDefined(msg)) {
      if(msg == "prematch_done") {
        continue;
      }

      if(level.br_infils_disabled && msg == "<dev string:x168>") {
        msg = "<dev string:x179>";
      }

      execute(msg);

      if(msg == "infil_animatic_complete") {
        br_circle::registercirclecallbacks(18, undefined, &function_1afbf0bb0015ade8);
        return;
      }
    }
  }
}

function private execute(state) {
  var_c6f09a75255332fe = state;
  var_75eaa76a51484ed8 = function_9d276ad89d790b2f();

  foreach(key, quest in level.br_map_quest.quests) {
    if(state == "init" && !quest.is_enabled) {
      state = "bmq_disabled";
    } else {
      state = var_c6f09a75255332fe;
    }

    if(state != "bmq_disabled" && !quest.is_enabled) {
      continue;
    }

    func = function_6b2623cffabae926(quest, state);

    if(!quest.is_completed && isfunction(func)) {
      if(state == "bmq_disabled" && !var_75eaa76a51484ed8) {
        quest thread function_d06781b9f8dda78f(func);
      } else {
        profilestart();
        quest[[func]]();
        profilestop();
      }
    }

    println("<dev string:x24>" + "<dev string:x191>" + key + "<dev string:x19f>" + state);
  }
}

function private function_6b2623cffabae926(quest, state) {
  switch (state) {
    case #"hash_658c924e81437bd3":
      return quest.on_init;
    case #"hash_7de1b0a4ac44da44":
      return quest.on_precache;
    case #"hash_6070cfe1a7230efd":
      return quest.on_start;
    case #"hash_cf939cfe79a5c027":
      return quest.on_prematch_end;
    case #"hash_7ac381ef66a87050":
      return quest.on_infil;
    case #"hash_9ce50f01b8206d24":
      return quest.var_a5353bec6759e310;
    case #"hash_3b247e63b885f221":
      return quest.on_player_connect;
    case #"hash_12ed06ef7e132d3":
      return quest.on_player_disconnect;
    case #"hash_8c210d1f8f0d7928":
      return quest.var_540ebfa562a2777b;
    case #"hash_3bdc47f2a9a60e34":
      return quest.on_game_ended;
    default:
      return;
  }
}

function private function_d06781b9f8dda78f(func) {
  utility::flag_wait("onStartGameTypeFinished");
  profilestart();
  self[[func]]();
  profilestop();
  level.br_map_quest.quests[self.name] = undefined;
}

function on_game_ended(params) {
  function_9ac22ecb2230f46("game_ended");
}

function private on_player_connect(params) {
  function_9ac22ecb2230f46("player_connect");
}

function private on_player_disconnect(params) {
  function_a1d138681434c722("player_disconnect");
}

function private on_player_death(params) {
  player = params.victim;
  player function_a1d138681434c722("player_death");
}

function private function_540ebfa562a2777b(player) {
  player function_a1d138681434c722("player_rejoin");
}

function function_9ac22ecb2230f46(state) {
  foreach(questname, quest in level.br_map_quest.quests) {
    if(!quest.is_enabled) {
      continue;
    }

    func = function_6b2623cffabae926(quest, state);

    if(!isfunction(func)) {
      continue;
    }

    profilestart();
    quest[[func]]();
    profilestop();
    println("<dev string:x24>" + "<dev string:x1aa>" + state + "<dev string:x1bc>" + questname);
  }
}

function function_a1d138681434c722(state) {
  foreach(questname, quest in level.br_map_quest.quests) {
    if(!quest.is_enabled) {
      continue;
    }

    func = function_6b2623cffabae926(quest, state);

    if(!isfunction(func)) {
      continue;
    }

    profilestart();
    self[[func]]();
    profilestop();
    println("<dev string:x24>" + "<dev string:x1aa>" + state + "<dev string:x1bc>" + questname);
  }
}

function function_1afbf0bb0015ade8() {
  foreach(quest in level.br_map_quest.quests) {
    if(!quest.is_enabled) {
      continue;
    }

    if(!isDefined(quest.var_8ab8c8cd0330d540)) {
      continue;
    }

    profilestart();
    quest[[quest.var_8ab8c8cd0330d540]]();
    profilestop();
  }
}

function on_completed(params) {
  level endon(#"game_ended");
  quest = self;
  quest.is_completed = 1;
  quest.is_successful = params.is_successful;
  quest.completed_by = params.completed_by;
  function_d488650900a18b71(quest.name, params.is_successful);

  if(params.is_successful) {
    foreach(player in params.completed_by) {
      player thread function_b9a448679daeb22f(quest.name);
    }
  }

  level notify("map_quest_completed_" + quest.name);
  quest notify(#"hash_46a2d474e4b820fb");
}

function is_registered(name, is_enabled = 0) {
  if(is_enabled) {
    return (isDefined(level.br_map_quest.quests[name]) && level.br_map_quest.quests[name].is_enabled);
  }

  return isDefined(level.br_map_quest.quests[name]);
}

function get_quest(name) {
  assert(is_registered(name), "<dev string:x24>" + "<dev string:x1c9>" + name);
  return level.br_map_quest.quests[name];
}

function private function_b9a448679daeb22f(quest_ref) {
  challenge = undefined;

  if(utility::issharedfuncdefined(#"br_map_quest", #"hash_5a326518d59401de")) {
    challenge = [[utility::getsharedfunc(#"br_map_quest", #"hash_5a326518d59401de")]]();
  } else {
    println("<dev string:x24>" + "<dev string:x1fd>");
    return;
  }

  if(!isDefined(challenge)) {
    return;
  }

  challenges::function_37e945722d6497f3(self, challenge + quest_ref, 1);
}

function private function_d488650900a18b71(quest_ref, is_successful) {
  dlog_recordevent("dlog_event_br_quest_completed", ["quest_name", quest_ref, "is_successful", is_successful]);
}

function function_17901e42c60d4a5e(key, data) {
  assert(isstring(key));
  assert(isarray(data));
  dlog_recordevent("dlog_event_br_map_quest_" + self.name + "_" + key, data);
}

function function_bcff1e4dd70594f4(player, key, data) {
  assert(isPlayer(player));
  assert(isstring(key));
  assert(isarray(data));
  player dlog_recordplayerevent("dlog_event_br_map_quest_" + self.name + "_" + key, data);
}