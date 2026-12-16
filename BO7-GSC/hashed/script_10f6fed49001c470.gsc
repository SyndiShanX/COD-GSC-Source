/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_10f6fed49001c470.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\omnvar_utility;

#namespace namespace_59f63cf8cb6ba727;

function function_37ae6307d0ac97e3(timer = 0, progress_percentage = 0) {
  var_449fbce3a1386b34 = self;
  var_2cd9af8ca52e34b = {
    #progress_percentage: progress_percentage, #timer: timer, #state: var_449fbce3a1386b34 function_1ff0d9e9d3365773(), #enabled: var_449fbce3a1386b34 function_9646d91740047c87()
  };

  foreach(player in level.players) {
    var_2cd9af8ca52e34b.var_903c4447066d2c79 = 0;

    if(player.team != var_449fbce3a1386b34.team) {
      var_2cd9af8ca52e34b.var_903c4447066d2c79 = 1;
    }

    player function_91af022d0a1bf722(var_2cd9af8ca52e34b);
  }

  var_449fbce3a1386b34 function_da12e30b443225d0();
}

function function_d8f0bed02cdc016(timer = 0, progress_percentage = 0) {
  var_449fbce3a1386b34 = self;
  var_2cd9af8ca52e34b = {
    #progress_percentage: progress_percentage, #timer: timer, #state: var_449fbce3a1386b34 function_1ff0d9e9d3365773(), #var_903c4447066d2c79: 0, #enabled: var_449fbce3a1386b34 function_9646d91740047c87()
  };
  var_449fbce3a1386b34 function_da12e30b443225d0();
  teammates = teams::getteamdata(var_449fbce3a1386b34.team, "players");

  foreach(player in teammates) {
    player function_91af022d0a1bf722(var_2cd9af8ca52e34b);
    player function_55a8519aae4d0ba8(var_449fbce3a1386b34.var_4dcc3dcc85f5b22);
  }
}

function function_da12e30b443225d0() {
  var_449fbce3a1386b34 = self;

  if(isDefined(var_449fbce3a1386b34.var_4dcc3dcc85f5b22)) {
    teammates = teams::getteamdata(var_449fbce3a1386b34.team, "players");

    foreach(player in teammates) {
      player function_55a8519aae4d0ba8(var_449fbce3a1386b34.var_4dcc3dcc85f5b22);
    }
  }
}

function function_da5de86e82247545(player, item_bundle, pickup) {
  var_449fbce3a1386b34 = self;

  if(player.team == var_449fbce3a1386b34.team) {
    slot = int(player.sessionuimemberindex) & 3;

    if(item_bundle == % "hash_5fb15d7c2a806cf5") {
      var_449fbce3a1386b34.var_4dcc3dcc85f5b22[slot].var_92108c29967c3c62 = pickup ? 1 : 0;
    } else {
      var_449fbce3a1386b34.var_4dcc3dcc85f5b22[slot].var_306fbbbdbe568781 = pickup ? 1 : 0;
    }

    var_449fbce3a1386b34 function_da12e30b443225d0();
  }
}

function function_282f2cca3997a1f2(player, zone_index, var_a88f34d38839a510) {
  var_449fbce3a1386b34 = self;
  slot = int(player.sessionuimemberindex) & 3;

  if(zone_index == 1) {
    var_449fbce3a1386b34.var_4dcc3dcc85f5b22[slot].var_ec964e3496c62793 = var_a88f34d38839a510 ? 1 : 0;
  } else if(zone_index == 2) {
    var_449fbce3a1386b34.var_4dcc3dcc85f5b22[slot].var_ec964f3496c629c6 = var_a88f34d38839a510 ? 1 : 0;
  }

  var_449fbce3a1386b34 function_da12e30b443225d0();
}

function function_fe5bec2ab8fe0bbc() {
  var_449fbce3a1386b34 = self;
  var_1c7ed7a088890164 = {};
  teammates = teams::getteamdata(var_449fbce3a1386b34.team, "players");

  foreach(player in teammates) {
    slot = int(player.sessionuimemberindex) & 3;

    if(var_449fbce3a1386b34.var_4dcc3dcc85f5b22[slot].var_92108c29967c3c62) {
      var_1c7ed7a088890164.var_92108c29967c3c62 = 1;
    }

    if(var_449fbce3a1386b34.var_4dcc3dcc85f5b22[slot].var_306fbbbdbe568781) {
      var_1c7ed7a088890164.var_306fbbbdbe568781 = 1;
    }
  }

  return var_1c7ed7a088890164;
}

function private function_9646d91740047c87() {
  var_449fbce3a1386b34 = self;
  return var_449fbce3a1386b34.state > 0;
}

function private function_1ff0d9e9d3365773() {
  var_449fbce3a1386b34 = self;
  return var_449fbce3a1386b34.state;
}

function private function_91af022d0a1bf722(data) {
  var_980ccb887d524c6e = 1;
  var_cebe535596695ef4 = 1;
  var_69d3ffeedfd5ac32 = 15;
  var_45cf6b7605c79d5e = 511;
  var_5c420a217c5ada17 = 127;
  assert(data.enabled >= 0 && data.enabled <= var_980ccb887d524c6e);
  assert(data.var_903c4447066d2c79 >= 0 && data.var_903c4447066d2c79 <= var_cebe535596695ef4);
  assert(data.state >= 0 && data.state <= var_69d3ffeedfd5ac32);
  assert(data.timer >= 0 && data.timer <= var_45cf6b7605c79d5e);
  assert(data.progress_percentage >= 0 && data.progress_percentage <= var_5c420a217c5ada17);
  omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_data", 0, 1, int(data.enabled) &var_980ccb887d524c6e);
  omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_data", 1, 1, int(data.var_903c4447066d2c79) &var_cebe535596695ef4);
  omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_data", 2, 4, int(data.state) &var_69d3ffeedfd5ac32);
  omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_data", 6, 9, int(data.timer) &var_45cf6b7605c79d5e);
  omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_data", 15, 7, int(data.progress_percentage) &var_5c420a217c5ada17);
}

function function_55a8519aae4d0ba8(var_785d904b89f92b39) {
  if(!isDefined(var_785d904b89f92b39)) {
    return;
  }

  var_e5d66c1f7fd67a10 = 1;

  for(slot = 0; slot < 4; slot++) {
    var_c1b0af8862ae5d74 = slot * 4;
    var_ec964e3496c62793 = 0;
    var_ec964f3496c629c6 = 0;
    var_92108c29967c3c62 = 0;
    var_306fbbbdbe568781 = 0;

    if(isDefined(var_785d904b89f92b39[slot])) {
      var_ec964e3496c62793 = int(var_785d904b89f92b39[slot].var_ec964e3496c62793) &var_e5d66c1f7fd67a10;
      var_ec964f3496c629c6 = int(var_785d904b89f92b39[slot].var_ec964f3496c629c6) &var_e5d66c1f7fd67a10;
      var_92108c29967c3c62 = int(var_785d904b89f92b39[slot].var_92108c29967c3c62) &var_e5d66c1f7fd67a10;
      var_306fbbbdbe568781 = int(var_785d904b89f92b39[slot].var_306fbbbdbe568781) &var_e5d66c1f7fd67a10;
    }

    omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_players", var_c1b0af8862ae5d74 + 0, 1, var_ec964e3496c62793);
    omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_players", var_c1b0af8862ae5d74 + 1, 1, var_ec964f3496c629c6);
    omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_players", var_c1b0af8862ae5d74 + 2, 1, var_92108c29967c3c62);
    omnvar_utility::function_85d5f88af471ac4b("ui_br_elite_contract_mission_players", var_c1b0af8862ae5d74 + 3, 1, var_306fbbbdbe568781);
  }
}