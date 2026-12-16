/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1539edd625bc1ef0.gsc
**********************************************/

#using script_14d76aa023628152;
#using script_37e87851cbfac2fa;
#using script_596b87215f1ff115;
#using scripts\common\callbacks;
#using scripts\common\system;
#using scripts\common\utility;
#using scripts\mp\class;
#using scripts\mp\playerlogic;

#namespace namespace_7e21d1c06d9a6833;

function private autoexec __init__system__() {
  system::register(#"hash_e160bc4eb33ccd66", undefined, &function_7d730f4c289e66fd, undefined);
}

function private function_7d730f4c289e66fd() {
  callback::add(#"player_spawned", &function_23dc6374beef11d7);
  callback::add(#"player_disconnect", &function_96b1996b4efe0b19);
  callback::add(#"player_death", &function_5a3cfb3c48551ca7);
  callback::add(#"hash_cef9136f9b434dc1", &function_3bdbd02e4890d7ef);
  callback::add(#"ob_exfil_success", &function_38655c4c3f702b3d);
  callback::add(#"hash_499d8fe1192e27d3", &function_fcd08bf551d35709);
  level.var_87445ca8378539fd = getdvarint(@ "hash_b439761b168c3e68", 0);
}

function private function_23dc6374beef11d7(params) {
  if(!isPlayer(params.player)) {
    return;
  }

  params.player.playertospectate = undefined;
  params.player setclientomnvar("ui_show_spectateHud", -1);
}

function private function_96b1996b4efe0b19(params) {
  if(!self.var_5cd415442d3a3551) {
    function_5feb516b1d2551de(self, undefined);
  }
}

function private function_5a3cfb3c48551ca7(death_data) {
  if(function_293ea095d59c3a08(death_data.victim)) {
    return;
  }

  if(getdvarint(@ "hash_4ff15fd679ad3eba", 1)) {
    waittillframeend();
  }

  if(utility::issharedfuncdefined(#"hash_191fc34350eebf23", #"hash_14be8027375a5e11")) {
    if(utility::callsharedfunc(#"hash_191fc34350eebf23", #"hash_14be8027375a5e11", death_data.victim)) {
      return;
    }
  }

  function_5feb516b1d2551de(death_data.victim, death_data);

  if(level.var_bb86f77304f193c4.spectateondeath) {
    function_3e2a2e88b6fbc377(death_data.victim, death_data);
  }
}

function private function_293ea095d59c3a08(var_83ad9167b9f331a1) {
  if(utility::callsharedfunc(#"hash_7fb2e1e120e72d78", #"hash_7110702dfa987255", var_83ad9167b9f331a1)) {
    return true;
  }

  return false;
}

function private function_3bdbd02e4890d7ef(params) {
  if(!self.var_5cd415442d3a3551 && !self.disconnecting) {
    function_5feb516b1d2551de(self, undefined);
  }
}

function private function_38655c4c3f702b3d(params) {
  function_5feb516b1d2551de(self, undefined);
}

function private function_fcd08bf551d35709(params) {
  setDvar(@ "g_spectateonlysquadmembers", 0);
}

function function_3e2a2e88b6fbc377(spectator, death_data) {
  if(spectator.spawnedasspectator) {
    return;
  }

  spectator.spawnedasspectator = 1;
  var_78c287b7f36f9491 = function_d5c69fa2a7c18dab(spectator, death_data.attacker);

  if(function_9f46745add453bb9(var_78c287b7f36f9491) && !spectator.var_5cd415442d3a3551) {
    spectator.playertospectate = var_78c287b7f36f9491;
    spectator allowspectateallteams(0);
    spectator allowspectateteam(var_78c287b7f36f9491.team, 1);
    spectator setclientomnvar("ui_show_spectateHud", var_78c287b7f36f9491 getentitynumber());
    spectator spectateclientnum(var_78c287b7f36f9491 getentitynumber(), 1);
    return;
  }

  if(!spectator.var_5cd415442d3a3551 && level.var_87445ca8378539fd) {
    spectator setclientomnvar("ui_show_spectateHud", spectator getentitynumber());
    spectator class::setthirdpersonview();
    return;
  }

  spectator setclientomnvar("ui_show_spectateHud", -1);

  if(!getdvarint(@ "hash_c49a40a4534e6549", 0)) {
    stopspectateplayer(spectator getentitynumber(), 1);

    if(spectator.liveragdoll) {
      spectator.liveragdoll = 0;
      spectator function_53d446e6e6a7f1ac(0);
      spectator function_715e8b27564eeece(0);
      spectator stopliveragdoll();
    }

    if(isDefined(spectator.origin) && isDefined(spectator.angles)) {
      spawnpoint = {};
      spawnpoint.origin = spectator.origin - 64 * anglesToForward(spectator.angles) + (0, 0, 32);
      spawnpoint.angles = spectator.angles;
      spectator thread playerlogic::spawnintermission(spawnpoint, undefined, 0);
      return;
    }

    spectator thread playerlogic::spawnintermission(undefined, undefined, 0);
  }
}

function function_5feb516b1d2551de(spectated_player, death_data) {
  spectators = function_7c45a27af67ae771(spectated_player);

  if(spectators.size == 0) {
    return;
  }

  var_78c287b7f36f9491 = function_d5c69fa2a7c18dab(spectated_player, death_data.attacker);

  if(function_9f46745add453bb9(var_78c287b7f36f9491)) {
    foreach(spectator in spectators) {
      spectator.playertospectate = var_78c287b7f36f9491;
      spectator allowspectateallteams(0);
      spectator allowspectateteam(var_78c287b7f36f9491.team, 1);
      spectator setclientomnvar("ui_show_spectateHud", var_78c287b7f36f9491 getentitynumber());
      spectator spectateclientnum(var_78c287b7f36f9491 getentitynumber(), 1);
    }

    return;
  }

  foreach(spectator in spectators) {
    spectator setclientomnvar("ui_show_spectateHud", spectator getentitynumber());
    stopspectateplayer(spectator getentitynumber(), 1, 0);
    spectator.playertospectate = undefined;
    spectator class::setthirdpersonview();
  }
}

function function_4bb7cdb8b9fe5fec(spectator) {
  if(isDefined(spectator.playertospectate)) {
    return spectator.playertospectate;
  }
}

function function_7c45a27af67ae771(target_player) {
  spectators = [];

  foreach(player in level.players) {
    if(isPlayer(player)) {
      var_4a6c38084cd1e1cf = function_4bb7cdb8b9fe5fec(player);

      if(var_4a6c38084cd1e1cf == target_player) {
        spectators[spectators.size] = player;
      }
    }
  }

  return spectators;
}

function function_9f46745add453bb9(var_78c287b7f36f9491) {
  if(!isPlayer(var_78c287b7f36f9491)) {
    return false;
  }

  if(var_78c287b7f36f9491.sessionstate != "playing") {
    return false;
  }

  if(!isalive(var_78c287b7f36f9491)) {
    return false;
  }

  if(var_78c287b7f36f9491.var_5cd415442d3a3551) {
    return false;
  }

  if(var_78c287b7f36f9491.disconnecting) {
    return false;
  }

  if(namespace_d09a185ed4e90d62::function_cf564904f7af50b3(var_78c287b7f36f9491)) {
    return false;
  }

  return true;
}

function function_d5c69fa2a7c18dab(spectator, attacker) {
  if(function_9f46745add453bb9(spectator.playertospectate)) {
    var_78c287b7f36f9491 = spectator.playertospectate;
    spectator.playertospectate = undefined;
    return var_78c287b7f36f9491;
  }

  squadmates = spectator squad_utility::getsquadmembers(spectator.team);

  foreach(player in squadmates) {
    if(function_9f46745add453bb9(player) && player != spectator) {
      return player;
    }
  }

  if(!utility::callsharedfunc(#"ob_pvp", #"is_enabled")) {
    return;
  }

  teammates = spectator team_utility::getfriendlyplayers(spectator.team);

  foreach(player in teammates) {
    if(function_9f46745add453bb9(player) && player != spectator) {
      return player;
    }
  }

  if(isPlayer(attacker) && attacker != spectator) {
    if(function_9f46745add453bb9(attacker)) {
      return attacker;
    } else {
      var_db64936caca6749f = attacker team_utility::getfriendlyplayers(attacker.team);

      foreach(player in var_db64936caca6749f) {
        if(function_9f46745add453bb9(player)) {
          return player;
        }
      }
    }
  }

  if(isPlayer(attacker) && attacker != spectator) {
    candidate = attacker;
    var_950466e04d93a8fa = [];

    while(isDefined(candidate) && !function_9f46745add453bb9(candidate) && var_950466e04d93a8fa.size < 100) {
      var_25db34bca7a3fac3 = candidate getentitynumber();

      if(isDefined(var_950466e04d93a8fa[var_25db34bca7a3fac3])) {
        candidate = undefined;
        break;
      }

      var_950466e04d93a8fa[var_25db34bca7a3fac3] = candidate;
      candidate = function_4bb7cdb8b9fe5fec(candidate);
    }

    if(isDefined(candidate)) {
      return candidate;
    }
  }

  foreach(player in level.players) {
    if(function_9f46745add453bb9(player) && player != spectator) {
      return player;
    }
  }
}