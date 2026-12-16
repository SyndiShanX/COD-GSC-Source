/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_5c71abbf7c9f54bc.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_596b87215f1ff115;
#using scripts\mp\hostmigration;

#namespace dialog_utility;

function private function_2ae9409f7b464b0f(deftype) {
  if(!isDefined(deftype)) {
    return false;
  }

  switch (deftype) {
    case #"hash_1ffc0efa5ad2a952":
    case #"hash_3ba2e9bad3b576e6":
    case #"hash_6129c50ada7bcca3":
    case #"hash_6f6034fb855eddca":
    case #"hash_7d493ed7181c2fae":
      return false;
  }

  return true;
}

function private function_b5b9585bd5e11b3d(parentref, deftype) {
  if(!isDefined(parentref) || parentref == "" && deftype != "Character") {
    return false;
  }

  tokens = strtok(parentref, "_");

  if(tokens.size == 0 || tokens[0] == "mp") {
    return true;
  }

  return false;
}

function private function_5aff4ec2b2c43d1d(longname, deftype, parentref) {
  if(!isDefined(longname) || longname == "") {
    return false;
  }

  switch (deftype) {
    case #"hash_174c0a6c9c845cf1":
      tokens = strtok(longname, "_");

      if(tokens.size > 0 && isDefined(tokens[1]) && (tokens[1] == "killstreak" || tokens[1] == "fieldupgrade" || tokens[1] == "equipment")) {
        return true;
      }

      break;
    case #"hash_c75355ed41b5bc53":
      if(isDefined(parentref)) {
        tokens = strtok(parentref, "_");

        if(tokens.size > 0 && isDefined(tokens[1]) && (tokens[1] == "killstreak" || tokens[1] == "fieldupgrade" || tokens[1] == "equipment")) {
          return true;
        }
      }

      break;
    case #"hash_fa9a9f82be7c7750":
      tokens = strtok(longname, " ");

      if(tokens.size > 0 && (isDefined(tokens[0]) && function_57c828aa1fdae86f(tokens[0]) || isDefined(tokens[1]) && tokens[1] == "Team")) {
        return true;
      }

      break;
    case #"hash_6f8dfe52d0c03fdf":
      tokens = strtok(longname, "_");

      if(tokens.size > 0 && isDefined(tokens[2]) && (tokens[2] == "leader" || tokens[2] == "operator")) {
        return true;
      }

      break;
  }

  return false;
}

function function_57c828aa1fdae86f(ref) {
  switch (ref) {
    case #"hash_1f2f530b7da0d4ba":
    case #"hash_2892a50b525254f1":
    case #"hash_30f1996ee57c42bd":
    case #"hash_332a13e51c2db6b1":
    case #"hash_3a46650ad52c6c11":
    case #"hash_3b16a09f5f1b3166":
    case #"hash_3c2a798e47904879":
    case #"hash_5cf7a3d66f350a91":
    case #"hash_61d85e6b18faf229":
    case #"hash_6e4683d5f1bfa231":
    case #"hash_9915ff80cffdfc33":
    case #"hash_9b5058cbb64f5c19":
    case #"hash_ced4765484d765a9":
    case #"hash_f88271914675e646":
    case #"hash_fa73f1f6bd9f2642":
    case #"hash_faa2b3f6bdc39581":
    case #"hash_fab58df6bdd26439":
    case #"hash_fab8a3f6bdd4c572":
      return 1;
    default:
      return 0;
  }
}

function function_b857dac241739eeb(typeref, var_b8f4471fe22db504, parentref) {
  if(!isDefined(level.dialogmap)) {
    iprintln("<dev string:x24>");

    return;
  }

  var_2f40117570488a6a = level.dialogmap[typeref];

  if(!isDefined(var_2f40117570488a6a)) {
    iprintln("<dev string:x5e>" + typeref);
  }

  aliascode = undefined;

  foreach(dialoginfo in var_2f40117570488a6a) {
    if(dialoginfo.longname != var_b8f4471fe22db504) {
      continue;
    }

    if(isDefined(parentref)) {
      if(dialoginfo.parent != parentref) {
        continue;
      }
    }

    aliascode = dialoginfo.shortname;
    break;
  }

  return aliascode;
}

function createdialogalias(moderef, mapref, sceneref, characterref, eventref) {}

function function_8f16d04b74c7bcd1(team) {
  teamref = function_d960812ed4930188(team);

  if(!isDefined(teamref)) {
    return;
  }

  return teamref;
}

function function_d960812ed4930188(team) {
  validteam = isDefined(team) && arraycontains(level.teamnamelist, team);

  if(!validteam) {
    iprintln("<dev string:x98>");

    return;
  }

  teamfaction = undefined;
  gameteam = game[team] ?? #"unknown";

  switch (gameteam) {
    case #"hash_6182550308f4c7e":
    case #"hash_aec089865f37db9e":
    case #"hash_d5db7454b6a73a3d":
      teamfaction = "RS";
      break;
    case #"hash_6151370d8d0dafbd":
    case #"hash_de67d44ee82442a5":
      teamfaction = "SA";
      break;
    case #"hash_16af78da11bad4f5":
    case #"hash_7e32e56cd23412de":
    case #"hash_d56d8529d86b9c8d":
      teamfaction = "UK";
      break;
    case #"hash_253aa9d445fc8bc7":
    case #"hash_7e4b9c6cd24727ab":
      teamfaction = "DE";
      break;
    case #"hash_e1df00fac0b78d5c":
      teamfaction = "Militia";
      break;
    case #"hash_2892a50b525254f1":
      teamfaction = "Navy Seals";
      break;
    case #"hash_9b5058cbb64f5c19":
      teamfaction = "OpFor";
      break;
    case #"hash_61d85e6b18faf229":
      teamfaction = "Rangers";
      break;
    case #"hash_f88271914675e646":
      teamfaction = "Spetsnaz";
      break;
    case #"hash_332a13e51c2db6b1":
      teamfaction = "TF141";
      break;
    default:

      iprintln("<dev string:xc0>");

      teamfaction = "UK";
      break;
  }

  return teamfaction;
}

function function_7162cf91018ef73e(dialog, team, group, excludelist, forceplay) {
  if(!function_43fdffbf2a27712c(dialog, team)) {
    if(isxhash(dialog)) {
      dialog = getxhashsourcename(dialog);
    }

    println("<dev string:xfd>" + dialog + "<dev string:x111>");

    return;
  }

  if(!isDefined(team)) {
    println("<dev string:x13b>");
    return;
  }

  playerlist = undefined;

  if(isDefined(team)) {
    playerlist = teams::getteamdata(team, "players");
  }

  if(playerlist.size > 0) {
    foreach(player in playerlist) {
      if(isDefined(excludelist) && arraycontains(excludelist, player)) {
        continue;
      }

      if(player issplitscreenplayer() && !player issplitscreenplayerprimary()) {
        continue;
      }

      player function_c106996cffda95fe(dialog, group, forceplay);
    }
  }
}

function function_c106996cffda95fe(dialog, group, forceplay) {
  assert(isDefined(self), "<dev string:x1b7>");

  if(!forceplay) {
    if(level.disableannouncer) {
      return;
    }

    if(isDefined(level.modeplayerskipdialog) && self[[level.modeplayerskipdialog]](dialog)) {
      return;
    }
  }

  dialogentry = function_51c8a1c4bba55ed2(dialog, self.team);
  assert(isDefined(dialogentry), "<dev string:x1ea>" + getxhashsourcename(dialog) + "<dev string:x111>");
  dialogonplayer(dialog, dialogentry, self.team, group);
}

function function_e1a46131d485b5d4(dialog) {
  var_54ee4b7fae6d3690 = function_51c8a1c4bba55ed2(dialog, self.team);
  function_78b949128eb252eb(dialog, var_54ee4b7fae6d3690);
}

function function_78b949128eb252eb(dialog, var_54ee4b7fae6d3690, bypasscooldown, delaytime) {
  if(level.disableannouncer) {
    return;
  }

  assert(isPlayer(self));

  if(delaytime > 0) {
    self endon(#"disconnect");
    hostmigration::function_e4966571d4968fe9(delaytime);
  }

  if(!isDefined(self.var_63e556063fa88e03) || bypasscooldown) {
    if(!isstruct(var_54ee4b7fae6d3690)) {
      return;
    }

    dialogonplayer(dialog, var_54ee4b7fae6d3690, self.team);
    self.var_63e556063fa88e03 = dialog;
    thread function_22baec0172342df7(5);
  }
}

function private function_22baec0172342df7(delaytime) {
  self endon(#"disconnect");
  self notify(#"clear_stored_dialog");
  self endon(#"clear_stored_dialog");
  wait delaytime;

  if(isDefined(self.var_63e556063fa88e03)) {
    self.var_63e556063fa88e03 = undefined;
  }
}

function private function_9e551031e15eafb3(soundname) {
  if(!isxhash(soundname)) {
    soundname = tolower(soundname);
  }

  dialogentry = {
    #aliases: []
  };
  dialogentry.aliases[0] = {
    #alias: soundname
  };
}

function function_4ecb0e9169d57eaa(dialog, var_74a7d63dc25b8396) {
  if(!isDefined(var_74a7d63dc25b8396)) {
    return;
  }

  if(isxhash(dialog)) {
    dialog = getxhashhexname(dialog);
  }

  self queuedialogforplayer(#"queue1", var_74a7d63dc25b8396, dialog, 2);
}

function dialogonplayer(dialog, dialogentry, team, group, groupoverride, location, aliasindex = 0) {
  assert(isDefined(dialogentry));

  if(!team_utility::isgameplayteam(team)) {
    return;
  }

  if(!isstruct(dialogentry)) {
    dialogentry = function_9e551031e15eafb3(dialogentry);
  }

  if(!isDefined(dialogentry.aliases.size) || dialogentry.aliases.size == 0) {
    return;
  }

  assert(aliasindex < dialogentry.aliases.size);
  soundname = dialogentry.aliases[aliasindex].alias;

  if(!isDefined(soundname)) {
    return;
  }

  queue = dialogentry.queue ?? #"queue1";
  intervaltimeout = dialogentry.interval ?? 2;

  if(isxhash(dialog)) {
    dialog = getxhashhexname(dialog);
  }

  if(isDefined(dialogentry.response) && isDefined(dialogentry.response.aliases[aliasindex].alias)) {
    var_251f3314c75557e7 = dialogentry.response.aliases[aliasindex].alias;
    intervaltimeout += dialogentry.response.interval ?? 2;
    var_e36d26f74ee01310 = 0.5;
    self function_ca811b99779932ad(queue, soundname, var_251f3314c75557e7, dialog, var_e36d26f74ee01310, intervaltimeout, group, groupoverride, location);
    return;
  }

  self queuedialogforplayer(queue, soundname, dialog, intervaltimeout, group, groupoverride, location);
}

function function_ab67da8d856d4d0e(olddialog, newdialogentry, team, group, location, aliasindex = 0) {
  assert(isDefined(newdialogentry));

  if(team_utility::isgameplayteam(team)) {
    queue = #"queue1";
    intervaltimeout = 2;

    if(isstruct(newdialogentry)) {
      if(!isDefined(newdialogentry.aliases.size) || newdialogentry.aliases.size == 0) {
        return 0;
      }

      assert(aliasindex < newdialogentry.aliases.size);
      var_11a9893f4a69fbb8 = newdialogentry.aliases[aliasindex].alias;
      queue = newdialogentry.queue ?? #"queue1";
      intervaltimeout = newdialogentry.interval ?? 2;

      if(!isDefined(var_11a9893f4a69fbb8)) {
        return 0;
      }
    } else {
      var_11a9893f4a69fbb8 = newdialogentry;

      if(!isxhash(var_11a9893f4a69fbb8)) {
        var_11a9893f4a69fbb8 = tolower(var_11a9893f4a69fbb8);
      }
    }

    if(isxhash(olddialog)) {
      olddialog = getxhashhexname(olddialog);
    }

    return self function_1d5c277727132848(queue, var_11a9893f4a69fbb8, olddialog, intervaltimeout, group, location);
  }

  return 0;
}

function private function_a99e709b204a14ee(dialogref, dialogset, var_7de9d0e850f0aa3b, var_7de9d1e850f0ac6e) {
  if(isDefined(dialogset)) {
    if(isDefined(var_7de9d0e850f0aa3b) && isDefined(var_7de9d1e850f0ac6e)) {
      if(isDefined(game["dialog"][dialogset][var_7de9d0e850f0aa3b][var_7de9d1e850f0ac6e])) {
        return game["dialog"][dialogset][var_7de9d0e850f0aa3b][var_7de9d1e850f0ac6e][dialogref];
      }

      return;
    } else if(isDefined(var_7de9d0e850f0aa3b)) {
      if(isDefined(game["dialog"][dialogset][var_7de9d0e850f0aa3b])) {
        return game["dialog"][dialogset][var_7de9d0e850f0aa3b][dialogref];
      }

      return;
    }

    if(isDefined(game["dialog"][dialogref])) {
      return game["dialog"][dialogref];
    } else if(isDefined(dialogset)) {
      if(isDefined(game["dialog"][dialogset])) {
        return game["dialog"][dialogset][dialogref];
      }

      return;
    }

    return;
  }

  if(isDefined(game["dialog"])) {
    return game["dialog"][dialogref];
  }
}

function function_51c8a1c4bba55ed2(dialogref, dialogset, var_7de9d0e850f0aa3b, var_7de9d1e850f0ac6e) {
  dialoghash = dialogref;

  if(!isxhash(dialogref)) {
    dialoghash = getxhash(dialogref);
  }

  entry = function_a99e709b204a14ee(dialoghash, dialogset, var_7de9d0e850f0aa3b, var_7de9d1e850f0ac6e);

  if(isDefined(entry)) {
    return entry;
  }

  if(!isxhash(dialogref)) {
    return function_a99e709b204a14ee(dialogref, dialogset, var_7de9d0e850f0aa3b, var_7de9d1e850f0ac6e);
  }
}

function function_43fdffbf2a27712c(dialog, team) {
  if(!isDefined(dialog)) {
    return false;
  }

  if(isDefined(function_51c8a1c4bba55ed2(dialog, team))) {
    return true;
  }

  return false;
}