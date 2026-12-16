/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\zm\systems\zm_music.gsc
**********************************************/

#using scripts\mp\zm\systems\zm_round_logic.gsc;
#using scripts\mp\zm\systems\zone_manager.gsc;
#using script_7c5632db7555b4f5;
#using scripts\common\callbacks;
#using scripts\common\utility;

#namespace namespace_3a4065374e79757b;

function function_cb50a31a14996e24() {
  level musicbank_utility::function_237aede9267c8f53();
  level callback::add(#"player_connect", &on_player_connect);
  level callback::add(#"player_spawned", &on_player_spawn);
  level callback::add(#"player_death", &on_player_death);
  level callback::add("on_round_ai_spawn_started", &function_cc9b07b10a9c3d15);
  level callback::add("on_round_end", &round_end_music);
  level callback::add("special_round_start", &function_8eef1392c6538f29);
  level callback::add("on_exfil_start", &function_41bc3f48a39ff911);
  level callback::add("on_player_hotjoin_spectate", &on_player_hotjoin_spectate);
}

function on_player_connect(sparams) {
  self endon(#"death_or_disconnect");
  var_1ee4c3bce9c6db21 = level.gamemodebundle.var_1ee4c3bce9c6db21;

  if(level.gametypebundle.var_319a3b8afacdacd5) {
    var_1ee4c3bce9c6db21 = level.gametypebundle.var_1ee4c3bce9c6db21;
  }

  if(!var_1ee4c3bce9c6db21) {
    self setplayermusicstate("");
  }

  musicbank_utility::function_c5abc550e9f75f30();
}

function on_player_hotjoin_spectate(params) {
  spectated_player = self getspectatingplayer();

  if(isDefined(spectated_player)) {
    var_4c4ca48f357d8cf = musicbank_utility::function_9f1344352533f3a7(spectated_player);

    if(isDefined(var_4c4ca48f357d8cf)) {
      musicbank_utility::function_5aca66c390aa347d([self], var_4c4ca48f357d8cf);
    }
  }
}

function on_player_spawn(sparams) {}

function on_player_death(sparams) {}

function function_cc9b07b10a9c3d15(params) {
  if(utility::flag("exfil_start")) {
    return;
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(!function_687c48d83d1ae5a4()) {
    if(roundnumber <= 1) {
      if(!level.var_c5b8515caacb624b) {
        musicbank_utility::function_5aca66c390aa347d(level.players, #"round_start_first");
      }

      return;
    }

    if(roundnumber > 10) {
      musicbank_utility::function_5aca66c390aa347d(level.players, #"round_start_short");
      return;
    }

    musicbank_utility::function_5aca66c390aa347d(level.players, #"round_start");
  }
}

function function_8eef1392c6538f29(params) {
  if(utility::flag("exfil_start")) {
    return;
  }

  if(params.var_3dc3592654238f63) {
    musicbank_utility::function_5aca66c390aa347d(level.players, #"specialround_loop");
    function_398bc9ee922d91fd("sndSpecialRound", 1);
    level.var_6c65aec37d0dcb9d = 1;
    return;
  }

  musicbank_utility::function_5aca66c390aa347d(level.players, #"round_start");
}

function round_end_music(params) {
  if(utility::flag("exfil_start")) {
    return;
  }

  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(function_687c48d83d1ae5a4()) {
    musicbank_utility::function_4f253fd35ec68cbc(level.players, #"specialround_loop");
    function_398bc9ee922d91fd("sndSpecialRound", 0);
    level.var_6c65aec37d0dcb9d = 0;
    return;
  }

  if(level.var_d387a7914df3c24a.var_12d1573e5e613c31) {
    musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_638ae84b7500610c");
    return;
  }

  if(roundnumber > 10) {
    musicbank_utility::function_5aca66c390aa347d(level.players, #"hash_23e0b48d4b75a8ec");
    return;
  }

  musicbank_utility::function_5aca66c390aa347d(level.players, #"round_end");
}

function function_687c48d83d1ae5a4() {
  var_5fbc1a069a428bad = 0;
  roundnumber = zm_round_logic::function_c00961f92fc28240();

  if(level.var_a009ab14ee0d3223.var_3dc3592654238f63) {
    var_d1955bb71a7d15a = level.var_a009ab14ee0d3223.specialroundspawns[roundnumber];

    if(isDefined(var_d1955bb71a7d15a)) {
      var_5fbc1a069a428bad = 1;
    }
  }

  if(level.var_6c65aec37d0dcb9d) {
    var_5fbc1a069a428bad = 1;
  }

  return var_5fbc1a069a428bad;
}

function function_41bc3f48a39ff911(params) {
  musicbank_utility::function_5aca66c390aa347d(level.players, #"exfil");
}

function function_c2dc5fbb02fcae3a(var_729ff37e18b65c50, var_3795322f46f40941, var_b49e1be260d71436) {
  if(!isDefined(var_729ff37e18b65c50) || !isDefined(var_3795322f46f40941) || !isDefined(var_b49e1be260d71436)) {
    return;
  }

  if(!isDefined(level.var_d65cbbdf8c6f3548)) {
    level.var_d65cbbdf8c6f3548 = [];
  }

  if(isDefined(level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50])) {
    return;
  }

  level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50] = spawnStruct();
  level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50].var_3795322f46f40941 = var_3795322f46f40941;
  level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50].var_b49e1be260d71436 = var_b49e1be260d71436;

  foreach(player in level.players) {
    var_e17b46fa85d01b0a = player zone_manager::get_current_zone();

    if(var_e17b46fa85d01b0a.zone_name && arraycontains(var_3795322f46f40941, var_e17b46fa85d01b0a.zone_name)) {
      level musicbank_utility::function_5aca66c390aa347d(player, var_b49e1be260d71436);
    }
  }

  if(level.var_d65cbbdf8c6f3548.size <= 1) {
    level callback::add("zone_changed", &function_8a55ac9e27337f7f);
  }
}

function function_e9fd14ede793ef0d(var_729ff37e18b65c50) {
  if(!isDefined(level.var_d65cbbdf8c6f3548)) {
    level.var_d65cbbdf8c6f3548 = [];
  }

  if(isDefined(level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50])) {
    foreach(player in level.players) {
      var_e17b46fa85d01b0a = player zone_manager::get_current_zone();

      if(var_e17b46fa85d01b0a.zone_name && arraycontains(level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50].var_3795322f46f40941, var_e17b46fa85d01b0a.zone_name)) {
        level musicbank_utility::function_4f253fd35ec68cbc(player, level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50].var_b49e1be260d71436);
      }
    }

    level.var_d65cbbdf8c6f3548 = function_a5c1175d3ea3c25a(level.var_d65cbbdf8c6f3548, level.var_d65cbbdf8c6f3548[var_729ff37e18b65c50]);

    if(level.var_d65cbbdf8c6f3548.size <= 0) {
      level callback::remove("zone_changed", &function_8a55ac9e27337f7f);
    }
  }
}

function function_8a55ac9e27337f7f(params) {
  var_d56981529221d44 = params.zone_struct.script_zone_name;
  var_e74a9e7fb261982 = params.var_8ae71adf8dda3776.script_zone_name;
  var_b7966432b3849215 = 0;

  foreach(var_45d94aa2ba397deb in level.var_d65cbbdf8c6f3548) {
    if(arraycontains(var_45d94aa2ba397deb.var_3795322f46f40941, var_d56981529221d44)) {
      level musicbank_utility::function_5aca66c390aa347d(self, var_45d94aa2ba397deb.var_b49e1be260d71436);
      var_b7966432b3849215 = 1;
      break;
    }

    if(var_b7966432b3849215) {
      break;
    }
  }

  if(!var_b7966432b3849215) {
    foreach(var_45d94aa2ba397deb in level.var_d65cbbdf8c6f3548) {
      level musicbank_utility::function_4f253fd35ec68cbc(self, var_45d94aa2ba397deb.var_b49e1be260d71436);
    }
  }
}

function function_446e6e39d7feeb7c(zone_array, var_86ae23112f10f464) {
  foreach(player in level.players) {
    var_e17b46fa85d01b0a = player zone_manager::get_current_zone();

    if(var_e17b46fa85d01b0a.zone_name && arraycontains(zone_array, var_e17b46fa85d01b0a.zone_name)) {
      level musicbank_utility::function_5aca66c390aa347d(player, var_86ae23112f10f464);
    }
  }
}

function function_e2da5400b2dd2d1c(var_729ff37e18b65c50, var_3795322f46f40941, var_b49e1be260d71436) {
  if(!isDefined(level.var_1f5d69097b6211f6)) {
    level.var_1f5d69097b6211f6 = [];
  }

  if(isDefined(level.var_1f5d69097b6211f6[var_729ff37e18b65c50])) {
    return;
  }

  level.var_1f5d69097b6211f6[var_729ff37e18b65c50] = spawnStruct();
  level.var_1f5d69097b6211f6[var_729ff37e18b65c50].var_3795322f46f40941 = var_3795322f46f40941;
  level.var_1f5d69097b6211f6[var_729ff37e18b65c50].var_b49e1be260d71436 = var_b49e1be260d71436;
  level.var_1f5d69097b6211f6[var_729ff37e18b65c50].var_c9685d4ac43132cf = [];

  if(level.var_1f5d69097b6211f6.size <= 1) {
    level callback::add("zone_changed", &function_c45cba0e9c225e0d);
  }
}

function function_c45cba0e9c225e0d(params) {
  var_d56981529221d44 = params.zone_struct.script_zone_name;
  var_e74a9e7fb261982 = params.var_8ae71adf8dda3776.script_zone_name;

  foreach(var_45d94aa2ba397deb in level.var_1f5d69097b6211f6) {
    if(arraycontains(var_45d94aa2ba397deb.var_3795322f46f40941, var_d56981529221d44)) {
      if(!arraycontains(var_45d94aa2ba397deb.var_c9685d4ac43132cf, self)) {
        level musicbank_utility::function_5aca66c390aa347d(self, var_45d94aa2ba397deb.var_b49e1be260d71436);
        var_45d94aa2ba397deb.var_c9685d4ac43132cf[var_45d94aa2ba397deb.var_c9685d4ac43132cf.size] = self;

        if(var_45d94aa2ba397deb.var_c9685d4ac43132cf.size == level.players.size) {
          level.var_1f5d69097b6211f6 = function_a5c1175d3ea3c25a(level.var_1f5d69097b6211f6, var_45d94aa2ba397deb);

          if(level.var_1f5d69097b6211f6.size <= 0) {
            level callback::remove("zone_changed", &function_c45cba0e9c225e0d);
          }
        }
      }
    }
  }
}