/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_77639abe4c11dbcf.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_4f9ce8d249a99f4a;
#using scripts\common\callbacks;
#using scripts\common\utility;
#using scripts\common\values;
#using scripts\mp\dev;

#namespace Forfeit;

function init(var_cd5820d7b0306214) {
  level thread function_73e4c1c2fa628bca();

  var_f4588fa5cdaab8b8 = function_415a7fc2027b3f30(1);
  level.var_cd5820d7b0306214 = var_cd5820d7b0306214;

  foreach(player in level.players) {
    player thread function_430342f467b24bc2(var_cd5820d7b0306214);
  }

  callback::add(#"player_disconnect", &onplayerdisconnect);
  callback::add(#"player_connect", &onplayerconnect);
  callback::add(#"player_spawned", &onspawnplayer);
  callback::add(#"round_ended", &onroundended);
}

function onplayerdisconnect(params) {
  var_179a6cedd1b8b790 = function_c9e5799d0d8b30d8();

  if(isDefined(var_179a6cedd1b8b790[self.team])) {
    if(arraycontains(var_179a6cedd1b8b790[self.team].var_3b2b7f443bdb9bb, self)) {
      var_179a6cedd1b8b790[self.team].var_3b2b7f443bdb9bb = arrayremove(var_179a6cedd1b8b790[self.team].var_3b2b7f443bdb9bb, self);
    }

    if(arraycontains(var_179a6cedd1b8b790[self.team].players, self)) {
      var_179a6cedd1b8b790[self.team].players = arrayremove(var_179a6cedd1b8b790[self.team].players, self);
    }

    var_179a6cedd1b8b790[self.team].var_310c994aad723dff = level.var_179a6cedd1b8b790[self.team].players;
  }
}

function onplayerconnect(params) {
  thread function_430342f467b24bc2(level.var_cd5820d7b0306214);
}

function onspawnplayer(params) {
  var_179a6cedd1b8b790 = function_c9e5799d0d8b30d8();

  if(isDefined(var_179a6cedd1b8b790[self.team])) {
    if(var_179a6cedd1b8b790[self.team].var_e673084d0ae8af37 > 0) {
      self setclientomnvar("ui_is_team_currently_voting", 1);
      return;
    }

    self setclientomnvar("ui_is_team_currently_voting", 0);
  }
}

function function_430342f467b24bc2(var_cd5820d7b0306214) {
  level endon(#"hash_46bfecf0ec889820");
  level endon(#"hash_d31863ea978adee");
  level endon(#"hash_ecb815d9469aba2b");
  self endon(#"disconnect");

  while(true) {
    self waittill(#"luinotifyserver", result, index, value);

    if(result == var_cd5820d7b0306214 && !isDefined(function_c9e5799d0d8b30d8()[self.team])) {
      var_556607637637dbf2 = self;
      function_a30de8b35dea91d9(var_556607637637dbf2);
      var_556607637637dbf2 setclientomnvar("ui_has_already_started_a_vote", 1);
      break;
    }
  }
}

function function_a30de8b35dea91d9(var_556607637637dbf2) {
  var_eeb5d57866a9cc1e = teams::getteamdata(var_556607637637dbf2.team, "players");
  var_179a6cedd1b8b790 = function_c9e5799d0d8b30d8();
  var_179a6cedd1b8b790[var_556607637637dbf2.team] = {
    #var_e673084d0ae8af37: level.gametypebundle.var_a4e59e057abacb8a ?? 15, #var_398f8a6550791158: 0, #var_3b2b7f443bdb9bb: [], #var_310c994aad723dff: var_eeb5d57866a9cc1e.size, #players: var_eeb5d57866a9cc1e
  };
  utility::array_thread(var_eeb5d57866a9cc1e, &function_13b1ed876d10520, var_556607637637dbf2);
  function_a8348e0da243181f(var_556607637637dbf2);

  foreach(player in var_179a6cedd1b8b790[var_556607637637dbf2.team].players) {
    function_2a06e01a94795292(player);
    player notify(#"hash_2d4bde50812f715c");
  }

  level thread function_5ea4d34ec8efac84(var_556607637637dbf2.team);
  level thread function_6293439477269a34(var_179a6cedd1b8b790[var_556607637637dbf2.team].var_e673084d0ae8af37, var_556607637637dbf2.team);
}

function private function_13b1ed876d10520(var_556607637637dbf2) {
  self endon(#"disconnect");
  self.var_8e7c7ec69a013857 = 1;
  var_dc08b254666d0d8d = var_556607637637dbf2.team;
  var_179a6cedd1b8b790 = function_c9e5799d0d8b30d8();
  var_e673084d0ae8af37 = var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_e673084d0ae8af37;
  thread function_4cfcb93168ca1ac5(var_e673084d0ae8af37);

  while(var_e673084d0ae8af37 >= 0 && isDefined(var_179a6cedd1b8b790[var_dc08b254666d0d8d])) {
    if(self.var_bfe20944d5de9d78 || var_556607637637dbf2 == self || var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_3b2b7f443bdb9bb.size >= var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_310c994aad723dff) {
      var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_3b2b7f443bdb9bb = arraycombineunique(var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_3b2b7f443bdb9bb, [self]);

      if(var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_3b2b7f443bdb9bb.size >= var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_310c994aad723dff) {
        var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_398f8a6550791158 = 1;
        var_179a6cedd1b8b790[var_dc08b254666d0d8d] notify(#"forfeit_opt_in_done");
      }

      break;
    } else if(self.var_fe3f502f0ef4916f) {
      var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_398f8a6550791158 = 0;
      var_179a6cedd1b8b790[var_dc08b254666d0d8d] notify(#"forfeit_opt_in_done");
      break;
    }

    waitframe();
    var_e673084d0ae8af37 -= level.framedurationseconds;
  }

  self notify(#"forfeit_opt_in_done");
}

function private function_4cfcb93168ca1ac5(var_e673084d0ae8af37) {
  self endon(#"disconnect");

  if(!self usinggamepad()) {
    self notifyonplayercommand("forfeit_vote_accept", "accept_vote");
  }

  if(getdvarint(@ "hash_2bc388151cb3eaf6", 0)) {
    player::function_ba055eee4438741e("forfeit_vote_accept", "actionslot 2", &function_5f2bb1590a2b5b5a, undefined, undefined, 1.5, &function_5da0b76f2cdc82bb, "gamepad_only");
  } else {
    self notifyonplayercommand("forfeit_vote_accept", "-actionslot 2");
  }

  val::set("forfeit", "prone", 0);
  msg = utility::waittill_any_timeout_no_endon_death(var_e673084d0ae8af37, "forfeit_vote_accept", "forfeit_opt_in_done");

  if(msg == "forfeit_vote_accept") {
    self.var_bfe20944d5de9d78 = 1;
    self playlocalsound(#"hash_27de9a10f2ebd146");
  } else {
    self.var_fe3f502f0ef4916f = 1;
  }

  if(!getdvarint(@ "hash_2bc388151cb3eaf6", 0)) {
    self notifyonplayercommandremove("forfeit_vote_accept", "-actionslot 2");
  }

  self notifyonplayercommandremove("forfeit_vote_accept", "accept_vote");
  val::reset("forfeit", "prone");
}

function function_5da0b76f2cdc82bb(var_c1fa5c1e922e62d6, progress, iscomplete) {
  self setclientomnvar("forfeit_vote_fill", progress / 1500);
}

function function_5f2bb1590a2b5b5a(params) {
  level endon(#"hash_46bfecf0ec889820");
  level endon(#"hash_d31863ea978adee");
  self endon(#"disconnect");
  self playlocalsound(#"hash_27de9a10f2ebd146");
  self notify(#"hash_d8b0841dad519398");
  self.var_bfe20944d5de9d78 = 1;
  self setclientomnvar("forfeit_vote_fill", 1);
}

function function_a8348e0da243181f(var_556607637637dbf2) {
  var_179a6cedd1b8b790 = function_c9e5799d0d8b30d8();

  foreach(player in var_179a6cedd1b8b790[var_556607637637dbf2.team].players) {
    player setclientomnvar("ui_is_team_currently_voting", 1);
    player setclientomnvar("forfeit_vote_time", var_179a6cedd1b8b790[var_556607637637dbf2.team].var_e673084d0ae8af37);
    player setclientomnvar("forfeit_vote_min_accepted_player", var_179a6cedd1b8b790[var_556607637637dbf2.team].var_310c994aad723dff);
    player setclientomnvar("forfeit_vote_initiator", var_556607637637dbf2 getentitynumber());
    player setclientomnvar("forfeit_vote_player_vote_result", 0);
    player setclientomnvar("forfeit_vote_team_vote_result", 0);
  }
}

function private function_5ea4d34ec8efac84(var_dc08b254666d0d8d, var_e673084d0ae8af37) {
  level endon(#"hash_46bfecf0ec889820");
  level endon(#"hash_d31863ea978adee");
  var_179a6cedd1b8b790 = function_c9e5799d0d8b30d8();
  var_179a6cedd1b8b790[var_dc08b254666d0d8d] endon(#"forfeit_opt_in_done");
  var_e673084d0ae8af37 = var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_e673084d0ae8af37;
  var_9604129ac35311b = 1;

  while(var_e673084d0ae8af37 >= 0) {
    function_d62c719ab3e7b487(var_dc08b254666d0d8d, var_e673084d0ae8af37, var_9604129ac35311b == 1);

    if(var_9604129ac35311b == 1) {
      var_9604129ac35311b = 0;
    }

    wait 0.5;
    var_e673084d0ae8af37 -= 0.5;
    var_9604129ac35311b += 0.5;
  }
}

function private function_d62c719ab3e7b487(var_dc08b254666d0d8d, var_e673084d0ae8af37, var_9ef64a95e0065805) {
  var_179a6cedd1b8b790 = function_415a7fc2027b3f30().var_179a6cedd1b8b790;

  foreach(player in var_179a6cedd1b8b790[var_dc08b254666d0d8d].players) {
    if(isDefined(player)) {
      var_585d75a1d75f340f = max(var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_310c994aad723dff - var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_3b2b7f443bdb9bb.size, 0);
      player setclientomnvar("forfeit_vote_min_accepted_player", var_585d75a1d75f340f);

      if(arraycontains(var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_3b2b7f443bdb9bb, player)) {
        player setclientomnvar("forfeit_vote_player_vote_result", 1);
      }

      if(var_9ef64a95e0065805) {
        player playlocalsound(#"hash_f326a0cf1090ba43");
      }

      player setclientomnvar("forfeit_vote_time", var_e673084d0ae8af37);
    }
  }
}

function function_26b8b4c5145631e2(team) {
  var_179a6cedd1b8b790 = function_415a7fc2027b3f30().var_179a6cedd1b8b790;
  var_398f8a6550791158 = var_179a6cedd1b8b790[team].var_398f8a6550791158;
  var_fdb81b6fd15d75ce = var_398f8a6550791158 ? #"hash_ed2acbdc3a80a541" : #"hash_c415924615c42636";

  foreach(player in var_179a6cedd1b8b790[team].players) {
    player setclientomnvar("forfeit_vote_team_vote_result", var_398f8a6550791158 ? 1 : -1);
    thread function_801668abc974652(player);
    player playlocalsound(var_fdb81b6fd15d75ce);

    if(isDefined(player)) {
      player.var_8e7c7ec69a013857 = undefined;
      player.var_bfe20944d5de9d78 = undefined;
      player.var_fe3f502f0ef4916f = undefined;
    }
  }
}

function function_801668abc974652(player) {
  player setclientomnvar("ui_is_team_currently_voting", 0);
}

function function_6293439477269a34(var_e673084d0ae8af37, var_dc08b254666d0d8d) {
  function_18478fd8aab2f6c2(var_e673084d0ae8af37, var_dc08b254666d0d8d);
  function_26b8b4c5145631e2(var_dc08b254666d0d8d);
  var_179a6cedd1b8b790 = function_c9e5799d0d8b30d8();

  if(var_179a6cedd1b8b790[var_dc08b254666d0d8d].var_398f8a6550791158) {
    if(isDefined(level.var_4aa00295f34bae97)) {
      [[level.var_4aa00295f34bae97]](var_dc08b254666d0d8d);
    }
  }

  var_179a6cedd1b8b790[var_dc08b254666d0d8d] = undefined;
}

function private function_2a06e01a94795292(player) {
  if(isDefined(player)) {
    player setclientomnvar("ui_is_team_currently_voting", 1);
    player playlocalsound(#"hash_55e276943e528f6");
  }
}

function private function_c9e5799d0d8b30d8() {
  return function_415a7fc2027b3f30().var_179a6cedd1b8b790;
}

function private function_415a7fc2027b3f30(forceinit) {
  if(forceinit || !isDefined(game["forfeit"])) {
    game["forfeit"] = spawnStruct();
    game["forfeit"].var_179a6cedd1b8b790 = [];
  }

  return game["forfeit"];
}

function private function_18478fd8aab2f6c2(var_e673084d0ae8af37, var_dc08b254666d0d8d) {
  level endon(#"hash_46bfecf0ec889820");
  level endon(#"hash_d31863ea978adee");
  function_c9e5799d0d8b30d8()[var_dc08b254666d0d8d] utility::waittill_any_timeout_no_endon_death(var_e673084d0ae8af37, "forfeit_opt_in_done");
}

function private onroundended(params) {
  if(params.lastround) {
    level notify(#"hash_46bfecf0ec889820");
  }
}

function function_73e4c1c2fa628bca() {
  while(true) {
    if(getdvarint(@ "hash_f076f413905ac465", 0) == 1) {
      host = dev_mp::devfindhost();

      if(!isDefined(host)) {
        return;
      }

      team = host.team;
      teammates = teams::getteamdata(team, "<dev string:x24>");

      foreach(player in teammates) {
        if(isbot(player) && !player.var_731fc00d83069eb7) {
          player notify(#"luinotifyserver", "<dev string:x2c>", undefined, player);
          player.var_731fc00d83069eb7 = 1;
          break;
        }
      }

      setDvar(@ "hash_f076f413905ac465", 0);
    }

    if(getdvarint(@ "hash_9b3e2afe0d004880", 0) == 1) {
      foreach(player in level.players) {
        player setclientomnvar("<dev string:x3f>", 0);
      }

      setDvar(@ "hash_9b3e2afe0d004880", 0);
    }

    waitframe();
  }
}

# /