/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1f995c07c7e9620d.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using scripts\common\activity_nexus\activity_instance_common.gsc;
#using scripts\common\activity_nexus\activity_definition_utils.gsc;
#using scripts\common\activity_nexus\activity_common;
#using scripts\common\activity_nexus\activity_participation;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace namespace_4a529cbf42ea49f3;

function init() {
  level endon(#"game_ended");
  var_75cc3518b631c785 = level.brgametype.var_8fd6d40106436cee;

  if(!getdvarint(@ "hash_df33f1ae344d3ef", var_75cc3518b631c785.var_3b90b45d773438fe ?? 0)) {
    return;
  }

  level.var_9bccaca3ba7eeef3 = {
    #enabled: 0, #var_fa06a5ae63b9b375: var_75cc3518b631c785.var_87f679b699a326c7 ?? "wz_sat_activity_mostwanted_bongo_hp", #var_8a16d102c01f16a1: getdvarint(@ "hash_1c0ae7b1f5e09c90", var_75cc3518b631c785.var_b1cd5393ad12cd53 ?? 30000), #decayrate: getdvarint(@ "hash_a500d2b2b320678f", var_75cc3518b631c785.var_b681e146ac4ee9c4 ?? 1), #var_d594121334fe24de: getdvarint(@ "hash_900b5a010584ca07", var_75cc3518b631c785.var_1af5417eb0a91220 ?? 2), #var_c0ce27506784888f: getdvarint(@ "hash_c269e665d005f90e", var_75cc3518b631c785.var_b8c990913578edb5 ?? 1), #var_7ba482fce4f869eb: getdvarint(@ "hash_af4dfb133d89056d", var_75cc3518b631c785.var_9628fbeb7289c398 ?? 5), #var_315868abc72ccc5: getdvarint(@ "hash_c095f28b90082c5", var_75cc3518b631c785.var_2377ee14cab67072 ?? 5), #var_cc0e4315eede2fec: []
  };
  level callback::add(#"player_death", &onplayerdeath);
  level callback::add(#"player_spawned", &onplayerspawned);
  flags::function_2f3408423ccc9b2e("prematch_fade_done");
  level thread function_92c6508c55390714();
  activity_common::function_2dd4f07fa5c3e911("ActivitySuccess", &function_9bbe799f77e34961);
  level.var_9bccaca3ba7eeef3.var_90afe28c5dc51d7 = function_3d5b35daca15228b();
  level.var_9bccaca3ba7eeef3.enabled = level.var_9bccaca3ba7eeef3.var_90afe28c5dc51d7;

  level thread function_b52fcca431f4ec96();
}

function private onplayerspawned(params) {
  if(!isDefined(self.var_9bccaca3ba7eeef3)) {
    self.var_9bccaca3ba7eeef3 = 0;
  }

  if(!isDefined(self.var_d0471a7afc72c327)) {
    self.var_d0471a7afc72c327 = 0;
  }
}

function private onplayerdeath(deathdata) {
  attacker = deathdata.attacker;
  victim = self;

  if(!attacker || !isPlayer(attacker)) {
    return;
  }

  if(attacker == victim || attacker.team == victim.team) {
    return;
  }

  function_2ac36ac53fe9721f(attacker, level.var_9bccaca3ba7eeef3.var_c0ce27506784888f);
}

function private function_9bbe799f77e34961(params) {
  activityinstance = self;

  if(activityinstance.var_d0471a7afc72c327) {
    return;
  }

  players = activityinstance.playerparticipants;

  foreach(player in players) {
    if(player && isPlayer(player)) {
      function_2ac36ac53fe9721f(player, level.var_9bccaca3ba7eeef3.var_d594121334fe24de);
    }
  }
}

function private function_2ac36ac53fe9721f(player, amount) {
  if(!player || !isalive(player)) {
    return;
  }

  if(player.var_d0471a7afc72c327) {
    return;
  }

  if(!isDefined(player.var_9bccaca3ba7eeef3)) {
    player.var_9bccaca3ba7eeef3 = 0;
  }

  player.var_9bccaca3ba7eeef3 += amount;
  threshold = getdvarint(@ "hash_af4dfb133d89056d", level.var_9bccaca3ba7eeef3.var_7ba482fce4f869eb);

  if(player.var_9bccaca3ba7eeef3 >= threshold) {
    function_f7a871614eeb8df9(player);
  }
}

function private function_f7a871614eeb8df9(player) {
  if(!level.var_9bccaca3ba7eeef3.enabled) {
    return;
  }

  if(player.var_d0471a7afc72c327) {
    return;
  }

  if(function_59a0146bdec2f555(player.team)) {
    return;
  }

  level.var_9bccaca3ba7eeef3.var_315868abc72ccc5 = getdvarint(@ "hash_c095f28b90082c5", level.var_9bccaca3ba7eeef3.var_315868abc72ccc5);
  function_10b67de62486ae56();

  if(level.var_9bccaca3ba7eeef3.var_cc0e4315eede2fec.size >= level.var_9bccaca3ba7eeef3.var_315868abc72ccc5) {
    return;
  }

  function_52ce51d81977840f(player);
}

function private function_52ce51d81977840f(player) {
  if(!level.var_9bccaca3ba7eeef3.var_90afe28c5dc51d7) {
    println("<dev string:x24>");
    return;
  }

  var_220d4cf1a177eed = activity_instance_common::function_9b387cb1af0d5b4b("hop_heat_mostwanted");

  if(!var_220d4cf1a177eed) {
    println("<dev string:x5f>");
    return;
  }

  var_220d4cf1a177eed.var_ca369031b554da2f = player;
  var_220d4cf1a177eed.var_d0471a7afc72c327 = 1;
  var_220d4cf1a177eed.team = player.team;
  teamplayers = teams::getteamdata(player.team, "players");
  activity_participation::function_fb0ec90aaf6d4c61(var_220d4cf1a177eed, teamplayers);
  entnum = player getentitynumber();

  foreach(teamplayer in teamplayers) {
    teamplayer setclientomnvar("ui_activity_description_param", entnum);
  }

  level.var_9bccaca3ba7eeef3.var_cc0e4315eede2fec[level.var_9bccaca3ba7eeef3.var_cc0e4315eede2fec.size] = var_220d4cf1a177eed;
  player.var_9bccaca3ba7eeef3 = 0;
  player.var_d0471a7afc72c327 = 1;
  var_220d4cf1a177eed thread function_90a48136a1c5dcc(player);
  var_220d4cf1a177eed thread function_6f7d741e2c504a79(player);
  var_13934742c9378caa = player getclientomnvar(o "ui_veh_occupant_faction") == 1;
  var_563452d5b74e342a = var_13934742c9378caa ? #"hash_f7dbf99fca4a57e2" : #"hash_f815cf9fca7b88cb";
  var_d1a9d0a532f284d3 = var_13934742c9378caa ? #"hash_f7dbeb9fca4a4018" : #"hash_f815dd9fca7ba095";

  if(var_13934742c9378caa && !player.var_8088c8dcb343d196 || !var_13934742c9378caa && !player.var_a183c6d545738866) {
    player playsoundtoplayer(var_563452d5b74e342a, player);

    foreach(otherplayer in level.players) {
      if(player != otherplayer) {
        otherplayer playsoundtoplayer(var_d1a9d0a532f284d3, otherplayer);
      }
    }

    if(var_13934742c9378caa) {
      player.var_8088c8dcb343d196 = 1;
      return;
    }

    player.var_a183c6d545738866 = 1;
  }
}

function private function_90a48136a1c5dcc(player) {
  utility::waittill_any("activity_failed", "activity_succeeded", "activity_ended", "instance_destroyed");

  if(player) {
    player.var_d0471a7afc72c327 = 0;
    targetentnum = player getentitynumber();
    teamplayers = teams::getteamdata(player.team, "players");

    foreach(teamplayer in teamplayers) {
      if(teamplayer getclientomnvar("ui_activity_description_param") == targetentnum) {
        teamplayer setclientomnvar("ui_activity_description_param", -1);
      }
    }
  }

  if(level.var_9bccaca3ba7eeef3) {
    level.var_9bccaca3ba7eeef3.var_cc0e4315eede2fec = arrayremove(level.var_9bccaca3ba7eeef3.var_cc0e4315eede2fec, self);
  }

  function_59fd972216991bd0();
}

function private function_6f7d741e2c504a79(player) {
  self endon(#"activity_ended");
  self endon(#"instance_destroyed");
  player waittill(#"hash_2e919cb981d2eddd");
  waittillframeend();

  if(self.var_332f929de1894b2b) {
    namespace_9085ae059032a84f::updatetimer(self.var_332f929de1894b2b.contracttime, self);
  }
}

function private function_3d5b35daca15228b() {
  if(isDefined(level.activities.definitions["hop_heat_mostwanted"])) {
    return true;
  }

  bundlename = level.var_9bccaca3ba7eeef3.var_fa06a5ae63b9b375;

  if(!isxhashasset(bundlename)) {
    bundlename = "activityDefinition:" + bundlename;
  }

  var_c50731bb02d7f496 = getscriptbundle(bundlename);

  if(!var_c50731bb02d7f496) {
    println("<dev string:x8f>" + level.var_9bccaca3ba7eeef3.var_fa06a5ae63b9b375 + "<dev string:xb6>");
    return false;
  }

  namespace_9085ae059032a84f::function_74af1ab4059e3c06(level.var_9bccaca3ba7eeef3.var_fa06a5ae63b9b375, "hop_heat_mostwanted");
  return isDefined(level.activities.definitions["hop_heat_mostwanted"]);
}

function private function_10b67de62486ae56() {
  state = level.var_9bccaca3ba7eeef3;
  var_df91fed32cc5d43a = [];

  foreach(instance in state.var_cc0e4315eede2fec) {
    if(instance) {
      var_440345b9568b8886 = activity_instance_common::getactivitystate(instance);

      if(var_440345b9568b8886 != "Ended" && var_440345b9568b8886 != "Cleanup") {
        var_df91fed32cc5d43a[var_df91fed32cc5d43a.size] = instance;
      }
    }
  }

  state.var_cc0e4315eede2fec = var_df91fed32cc5d43a;
}

function private function_59a0146bdec2f555(team) {
  foreach(instance in level.var_9bccaca3ba7eeef3.var_cc0e4315eede2fec) {
    if(instance && instance.team == team) {
      var_440345b9568b8886 = activity_instance_common::getactivitystate(instance);

      if(var_440345b9568b8886 != "Ended" && var_440345b9568b8886 != "Cleanup") {
        return true;
      }
    }
  }

  return false;
}

function private function_92c6508c55390714() {
  level endon(#"game_ended");

  while(true) {
    var_d21df1646c8c11d5 = getdvarint(@ "hash_1c0ae7b1f5e09c90", level.var_9bccaca3ba7eeef3.var_8a16d102c01f16a1) / 1000;
    wait max(0.1, var_d21df1646c8c11d5);
    decayrate = getdvarint(@ "hash_a500d2b2b320678f", level.var_9bccaca3ba7eeef3.decayrate);

    if(decayrate <= 0) {
      continue;
    }

    foreach(player in level.players) {
      if(player && isalive(player) && player.var_9bccaca3ba7eeef3 && player.var_9bccaca3ba7eeef3 > 0) {
        if(!player.var_d0471a7afc72c327) {
          player.var_9bccaca3ba7eeef3 = max(0, player.var_9bccaca3ba7eeef3 - decayrate);
        }
      }
    }
  }
}

function private function_59fd972216991bd0() {
  if(level.var_24ce2fa3f4e798ce) {
    level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec = arrayremove(level.var_24ce2fa3f4e798ce.var_cc0e4315eede2fec, self);

    if(level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[self.team]) {
      level.var_24ce2fa3f4e798ce.var_ec04bf3a584cbd90[self.team] = undefined;
    }
  }
}

function private function_b52fcca431f4ec96() {
  self endon(#"game_ended");
  flags::function_2f3408423ccc9b2e("<dev string:xfa>");

  while(true) {
    var_5f60981c4e3e1246 = getdvarint(@ "hash_bd852a7469d4fc4b", -1);

    if(var_5f60981c4e3e1246 >= 0 && var_5f60981c4e3e1246 < level.players.size) {
      function_2ac36ac53fe9721f(level.players[var_5f60981c4e3e1246], 999);
      setDvar(@ "hash_bd852a7469d4fc4b", -1);
    }

    wait 1;
  }
}

# /