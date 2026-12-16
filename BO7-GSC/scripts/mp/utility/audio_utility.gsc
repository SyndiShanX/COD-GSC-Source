/************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\utility\audio_utility.gsc
************************************************/

#using scripts\common\utility;

#namespace audio_utility;

function snd_init() {
  if(!isDefined(level.snd)) {
    level.snd = spawnStruct();
    level.snd.objects = [];
    level.snd.unlinkedobjects = [];
    level.snd.fnplaysoundonmovingent = &playsoundonmovingent;
  }

  utility::registersharedfunc(#"snd", #"transient_load", &snd_transient_load);
  utility::registersharedfunc(#"snd", #"transient_unload", &snd_transient_unload);
}

function snd_init_obj(obj) {
  assert(obj == level || isstruct(obj) || isent(obj));

  if(!isstruct(obj.snd)) {
    obj.snd = spawnStruct();
  }

  assert(isstruct(obj.snd), "<dev string:x24>");
}

function function_c64c973cd58408be() {
  if(isstruct(level.snd)) {
    return true;
  }

  return false;
}

function function_f5e2f5e858025dee() {
  while(function_c64c973cd58408be() == 0) {
    waitframe();
  }
}

function private function_ef3c5476f9c6c24e(team_name) {
  players = [];

  if(isarray(level.teamdata) && isarray(level.teamdata[team_name]) && isarray(level.teamdata[team_name]["players"])) {
    players = level.teamdata[team_name]["players"];
  }

  return players;
}

function function_82af6589c060fd56(var_fe6c867545324e40, radius, team_name) {
  origin = undefined;

  if(!isDefined(radius)) {
    radius = 240;
  }

  if(!isDefined(team_name)) {
    team_name = "";
  }

  players = [];

  if(isvector(var_fe6c867545324e40)) {
    origin = var_fe6c867545324e40;
  } else if(isent(var_fe6c867545324e40)) {
    origin = var_fe6c867545324e40.origin;
  }

  if(isvector(origin)) {
    regional_players = getentarrayinradius("player", #classname, origin, radius);

    foreach(player in regional_players) {
      if(isPlayer(player) && !isagent(player)) {
        if(team_name == "" || isstring(player.team) && player.team == team_name) {
          players[players.size] = player;
        }
      }
    }

    return players;
  } else {
    assertmsg("<dev string:x49>");
  }

  return players;
}

function function_23f0ab01b3a03ad1(gamekey, statekey, value) {
  assert(isstring(gamekey) || isxhash(gamekey), "<dev string:x84>");
  assert(isstring(statekey) || isxhash(statekey), "<dev string:xb6>");
  game[gamekey][statekey] = value;
}

function function_86fb3de3139b2346(gamekey, statekey) {
  function_23f0ab01b3a03ad1(gamekey, statekey, undefined);
}

function function_72015cb5d5677cad(gamekey, statekey) {
  assert(isstring(gamekey) || isxhash(gamekey), "<dev string:xe9>");
  assert(isstring(statekey) || isxhash(statekey), "<dev string:x11b>");
  data = game[gamekey][statekey];
  return data;
}

function function_221c1b3a4c4236fa(gamekey, statekey) {
  value = function_72015cb5d5677cad(gamekey, statekey);

  if(isarray(value)) {
    index = 0;

    if(value.size > 1) {
      index = randomintrange(0, value.size);
      assert(index >= 0 && index < value.size, "<dev string:x14e>" + index);
    }

    value = value[index];
  }

  return value;
}

function function_63bf1584c79c055(players = [], soundalias = "") {
  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && !isagent(player)) {
        player playlocalsound(soundalias);
      }
    }

    return;
  }

  assertmsg("<dev string:x17c>");
}

function function_ecb33978891157d3(players = [], soundalias = "") {
  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && !isagent(player)) {
        player stoplocalsound(soundalias);
      }
    }

    return;
  }

  assertmsg("<dev string:x1ae>");
}

function function_7b72e563ad80e020(players = [], zonename = "", fadetime = 1) {
  if(isarray(players)) {
    assert(isstring(zonename), "<dev string:x1e0>");
    assert(isnumber(fadetime), "<dev string:x21a>");

    foreach(player in players) {
      if(isPlayer(player) && !isagent(player)) {
        player setclienttriggeraudiozone(zonename, fadetime);
      }
    }

    return;
  }

  assertmsg("<dev string:x254>");
}

function function_5f0fd96a39f569a1(players = [], fadetime = 1) {
  if(isarray(players)) {
    assert(isnumber(fadetime), "<dev string:x28e>");

    foreach(player in players) {
      if(isPlayer(player) && !isagent(player)) {
        player clearclienttriggeraudiozone(fadetime);
      }
    }

    return;
  }

  assertmsg("<dev string:x2ca>");
}

function setmusicset(musicset, value) {
  function_23f0ab01b3a03ad1("music", musicset, value);
}

function getmusicset(musicset) {
  state = function_72015cb5d5677cad("music", musicset);

  if(isarray(state)) {
    if(state.size == 0) {
      state = undefined;
    } else {
      state = state[0];
    }
  } else if(!isstring(state)) {
    state = undefined;
  }

  if(!isDefined(state)) {
    return "";
  }

  return state;
}

function function_d4d265f3dcd0a13c(musicset) {
  state = function_221c1b3a4c4236fa("music", musicset);

  if(!isstring(state)) {
    return "";
  }

  return state;
}

function function_b18891463b81a036(style) {
  if(isstring(style) && isstring(level.music_style) && level.music_style == style) {
    return true;
  }

  return false;
}

function function_6a0ed3b9fb942369(players = [], music_state_name = "", trackarray, except, var_a4bb2ed9f0316f79 = "") {
  if(!level.musicenabled) {
    return;
  }

  if(isDefined(level.var_dde95b8965b386f9)) {
    level thread[[level.var_dde95b8965b386f9]](players, music_state_name, trackarray);
    return;
  }

  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && !isagent(player)) {
        if(music_state_name == "" && isDefined(except)) {
          player function_c39c02dd1b7aac5f(except);
          continue;
        }

        if(isarray(trackarray)) {
          player setplayermusicstate(music_state_name, trackarray);
          continue;
        }

        if(player.musicpack == 1) {
          player setplayermusicstate(var_a4bb2ed9f0316f79);
          continue;
        }

        player setplayermusicstate(music_state_name);
      }
    }

    return;
  }

  assertmsg("<dev string:x306>");
}

function function_bbf712dc44d33e6c(team_name = "", music_state_name = "", trackarray, var_a4bb2ed9f0316f79 = "") {
  players = function_ef3c5476f9c6c24e(team_name);
  function_6a0ed3b9fb942369(players, music_state_name, trackarray, undefined, var_a4bb2ed9f0316f79);
}

function function_1012cb0220d80268(var_fe6c867545324e40, radius, music_state_name = "", team_name, trackarray, var_a4bb2ed9f0316f79 = "") {
  players = function_82af6589c060fd56(var_fe6c867545324e40, radius, team_name);
  function_6a0ed3b9fb942369(players, music_state_name, trackarray, undefined, var_a4bb2ed9f0316f79);
}

function function_f8fa1bfbdb18edb5(players = [], submix_name = "", fadetime = -1, scale = 1) {
  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && !isagent(player)) {
        player setsoundsubmix(submix_name, fadetime, scale);
      }
    }

    return;
  }

  assertmsg("<dev string:x338>");
}

function function_5249e37b222313c8(team_name = "", submix_name = "", fadetime, scale) {
  players = function_ef3c5476f9c6c24e(team_name);
  function_f8fa1bfbdb18edb5(players, submix_name, fadetime, scale);
}

function function_5b885ff87a1180d4(players = [], submix_name = "", fadetime = -1) {
  if(isarray(players)) {
    foreach(player in players) {
      player clearsoundsubmix(submix_name, fadetime);
    }

    return;
  }

  assertmsg("<dev string:x338>");
}

function function_f422d3bdd1837d2f(team_name = "", submix_name = "", fadetime, scale) {
  players = function_ef3c5476f9c6c24e(team_name);
  function_5b885ff87a1180d4(players, submix_name, fadetime);
}

function function_7f0598ead7b592(condition, alerttext) {
  if(condition) {
    println(alerttext);
  }

  return condition;
}

function private function_c0fe6710e92f0cde() {
  function_f5e2f5e858025dee();

  if(!isarray(level.snd.transient_banks)) {
    level.snd.transient_banks = [];
  }

  if(!isent(level.snd.var_ac6fbf0d4160ba9d)) {
    level.snd.var_ac6fbf0d4160ba9d = spawn("sound_transient_soundbanks", (0, 0, 0));
  }
}

function function_aa5a5fc1b55dbdb7(name) {
  if(isDefined(level.snd.transient_banks[name]) && isstruct(level.snd)) {
    return true;
  }

  return false;
}

function snd_transient_load(name) {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") != 0 || getdvarint(@ "g_connectpaths") != 0) {
    return;
  }

  function_c0fe6710e92f0cde();
  assert(function_c64c973cd58408be());
  assert(isent(level.snd.var_ac6fbf0d4160ba9d));
  assert(isarray(level.snd.transient_banks));
  assert(isstring(name), "<dev string:x366>");
  isloaded = function_aa5a5fc1b55dbdb7(name);

  if(function_7f0598ead7b592(isloaded, "snd_transient_load loaded '" + name + "'")) {
    return;
  }

  level.snd.var_ac6fbf0d4160ba9d settransientsoundbank(name + ".all", 1);
  level.snd.transient_banks[name] = level.snd.transient_banks.size;
}

function snd_transient_unload(name) {
  if(getdvarint(@ "hash_e6afce2cf5cf7515") != 0 || getdvarint(@ "g_connectpaths") != 0) {
    return;
  }

  function_c0fe6710e92f0cde();
  assert(function_c64c973cd58408be());
  assert(isent(level.snd.var_ac6fbf0d4160ba9d));
  assert(isarray(level.snd.transient_banks));
  assert(isstring(name), "<dev string:x392>");
  isloaded = function_aa5a5fc1b55dbdb7(name);

  if(function_7f0598ead7b592(!isloaded, "snd_transient_unload '" + name + "' not loaded")) {
    return;
  }

  level.snd.var_ac6fbf0d4160ba9d settransientsoundbank(name + ".all", 0);
  level.snd.transient_banks[name] = undefined;
}