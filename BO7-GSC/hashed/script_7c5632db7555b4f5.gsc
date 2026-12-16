/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_7c5632db7555b4f5.gsc
**********************************************/

#using script_194f8050b4a6d3a1;
#using script_df8c162c8d4de02;
#using scripts\common\utility;

#namespace musicbank_utility;

function function_237aede9267c8f53() {
  if(!(isDefined(level.gamemodebundle) && isDefined(level.gametypebundle))) {
    return;
  }

  if(isDefined(level.gamemodebundle.musicbankdefault)) {
    musicbank_load(level.gamemodebundle.musicbankdefault, #"default");
  }

  mapinfo = getactivemapinfobundle();
  var_5708d08d1d02a6e0 = function_755e4a85f26ab8c0(mapinfo);

  if(isDefined(mapinfo.var_7b2643292d43850b) && mapinfo.var_7b2643292d43850b != % "") {
    listbundle = getscriptbundle(mapinfo.var_7b2643292d43850b);

    foreach(bundle in listbundle.var_8f9a65c1dbfb4243) {
      musicbank_load(bundle.musicbank, undefined, var_5708d08d1d02a6e0);
    }
  } else if(isDefined(level.gametypebundle.var_8f9a65c1dbfb4243)) {
    listbundle = getscriptbundle(level.gametypebundle.var_8f9a65c1dbfb4243);

    foreach(bundle in listbundle.var_8f9a65c1dbfb4243) {
      musicbank_load(bundle.musicbank, undefined, var_5708d08d1d02a6e0);
    }
  } else if(isDefined(level.gamemodebundle.var_8f9a65c1dbfb4243)) {
    listbundle = getscriptbundle(level.gamemodebundle.var_8f9a65c1dbfb4243);

    foreach(bundle in listbundle.var_8f9a65c1dbfb4243) {
      musicbank_load(bundle.musicbank, undefined, var_5708d08d1d02a6e0);
    }
  }

  function_cb0f128f671c5655();
}

function function_755e4a85f26ab8c0(mapinfo) {
  var_5708d08d1d02a6e0 = [];

  if(isDefined(mapinfo.var_2cbf900c178e69a8) && mapinfo.var_2cbf900c178e69a8 != % "") {
    var_3cda5966d0c1aba1 = getscriptbundle(mapinfo.var_2cbf900c178e69a8);

    foreach(event in var_3cda5966d0c1aba1.musicevent) {
      var_5708d08d1d02a6e0[var_5708d08d1d02a6e0.size] = event;
    }
  }

  if(isDefined(level.gametypebundle.var_2cbf900c178e69a8) && level.gametypebundle.var_2cbf900c178e69a8 != % "") {
    var_82d32e5b22c5a6c5 = getscriptbundle(level.gametypebundle.var_2cbf900c178e69a8);

    foreach(event in var_82d32e5b22c5a6c5.musicevent) {
      var_5708d08d1d02a6e0[var_5708d08d1d02a6e0.size] = event;
    }
  }

  return var_5708d08d1d02a6e0;
}

function musicbank_load(str_musicbank, var_3d784ff0eaf38cef, var_5708d08d1d02a6e0) {
  bundle = getscriptbundle(str_musicbank);

  if(isDefined(bundle)) {
    statekey = bundle.scriptid;

    if(isDefined(var_3d784ff0eaf38cef)) {
      statekey = var_3d784ff0eaf38cef;
    }

    if(var_5708d08d1d02a6e0.size > 0) {
      if(isDefined(bundle.var_729199aa7771deeb)) {
        var_74a48bab35cca7b = function_bf569ff9d7d76954(var_5708d08d1d02a6e0);

        foreach(var_8b471eb8181aa1e9 in var_74a48bab35cca7b) {
          bundle.var_729199aa7771deeb[var_8b471eb8181aa1e9.eventid] = var_8b471eb8181aa1e9;
        }
      } else if(isDefined(bundle.musicevent)) {
        foreach(event in var_5708d08d1d02a6e0) {
          bundle.musicevent[bundle.musicevent.size] = event;
        }
      }
    }

    if(!isDefined(bundle.var_729199aa7771deeb) || !isarray(bundle.var_729199aa7771deeb)) {
      bundle.var_729199aa7771deeb = function_bf569ff9d7d76954(bundle.musicevent);
    }

    if(isarray(bundle.var_729199aa7771deeb)) {
      bundle.musicevent = undefined;

      foreach(event in bundle.var_729199aa7771deeb) {}
    }

    audio_utility::function_23f0ab01b3a03ad1("musicbank_bundles", statekey, bundle);
  }
}

function function_bf569ff9d7d76954(var_dcc09b136378b561) {
  dict = undefined;

  if(isarray(var_dcc09b136378b561)) {
    dict = [];

    foreach(event in var_dcc09b136378b561) {
      isvalidevent = isstruct(event) && (isstring(event.eventid) || isxhash(event.eventid)) && isarray(event.musicstates);

      if(isvalidevent) {
        dict[event.eventid] = event;
      }
    }
  }

  return dict;
}

function function_cb0f128f671c5655() {
  data = spawnStruct();
  data.var_381e9306b931987b = 0;
  data.var_8930ff838cbc44e = [];
  level.var_122f0ec859569086 = data;
}

function function_c5abc550e9f75f30() {
  if(!(isDefined(level.gamemodebundle) && isDefined(level.gametypebundle))) {
    return;
  }

  if(!isDefined(game["musicbank_bundles"])) {
    return;
  }

  function_a778b84b8e815f44();
  playbacktype = undefined;

  if(level.gametypebundle.var_dfd5c868e0b0aa7e != #"no_override") {
    playbacktype = level.gametypebundle.var_dfd5c868e0b0aa7e;
  } else {
    playbacktype = level.gamemodebundle.var_dfd5c868e0b0aa7e;
  }

  if(isDefined(playbacktype)) {
    switch (playbacktype) {
      case #"list_order":
        function_3df6f124d6e45d3f();
        break;
      case #"randomize_set":
        function_24ea55c02c02d284();
        break;
      case #"hash_2f322b9eedb23ba7":
        function_a85d9a3c4b066713();
        break;
    }
  }
}

function function_3df6f124d6e45d3f() {
  temparray = game["musicbank_bundles"];
  temparray = arrayremove(temparray, temparray[#"default"]);
  var_936a88feb4a4b400 = utility::array_get_first_item(temparray);
  function_386364349468bbb3(var_936a88feb4a4b400.scriptid);
}

function function_24ea55c02c02d284() {
  if(!isDefined(game["musicbank_bundles"]["global_random_bank"])) {
    var_e3426b3180fa2baf = [];

    foreach(datapoint in game["musicbank_bundles"]) {
      if(isstruct(datapoint) && isDefined(datapoint.scriptid)) {
        var_e3426b3180fa2baf[var_e3426b3180fa2baf.size] = datapoint.scriptid;
      }
    }

    musicbank = undefined;

    if(var_e3426b3180fa2baf.size > 1) {
      musicbank = var_e3426b3180fa2baf[randomintrange(1, var_e3426b3180fa2baf.size)];
    }

    if(isDefined(musicbank)) {
      game["musicbank_bundles"]["global_random_bank"] = musicbank;
    }
  }

  if(isDefined(game["musicbank_bundles"]["global_random_bank"])) {
    function_386364349468bbb3(game["musicbank_bundles"]["global_random_bank"]);
  }
}

function function_a85d9a3c4b066713() {
  if(!isDefined(level.gamemodebundle.var_faf239404f56b013)) {
    return;
  }

  alliesfaction = teams::getteamvoiceinfix("allies");
  axisfaction = teams::getteamvoiceinfix("axis");
  var_748dc39c2072903b = teams::getteamvoiceinfix("team_three");
  str_musicbank = undefined;

  if(isDefined(self.team)) {
    switch (self.team) {
      case #"hash_5f54b9bf7583687f":
        str_musicbank = level.gamemodebundle.var_faf239404f56b013 + alliesfaction;
        break;
      case #"hash_7c2d091e6337bf54":
        str_musicbank = level.gamemodebundle.var_faf239404f56b013 + axisfaction;
        break;
      case #"hash_11f9d28d306ceab7":
        str_musicbank = level.gamemodebundle.var_faf239404f56b013 + var_748dc39c2072903b;
        break;
    }
  }

  if(isDefined(str_musicbank)) {
    function_386364349468bbb3(str_musicbank);
  }
}

function function_386364349468bbb3(str_musicbank) {
  if(!isDefined(self.var_61a7b5db3cf27971)) {
    self.var_61a7b5db3cf27971 = [];
  }

  self.var_61a7b5db3cf27971["musicbank"] = str_musicbank;
}

function function_a778b84b8e815f44() {
  if(!isDefined(self.var_61a7b5db3cf27971)) {
    self.var_61a7b5db3cf27971 = [];
  }

  self.var_61a7b5db3cf27971["musicbankdefault"] = #"default";
}

function function_292d0c5a95501e81(str_musicbank) {
  foreach(player in level.players) {
    player function_386364349468bbb3(str_musicbank);
  }
}

function function_5aca66c390aa347d(players, musicevent, trackarray) {
  if(function_c38bbd90b1085674()) {
    return;
  }

  if(arraycontains(level.var_122f0ec859569086.var_8930ff838cbc44e, musicevent)) {
    return;
  }

  if(!isDefined(players)) {
    return;
  }

  if(isPlayer(players)) {
    players = [players];
  }

  if(isarray(players)) {
    foreach(player in players) {
      if(!isDefined(player)) {
        continue;
      }

      if(isPlayer(player) && !isagent(player)) {
        level thread function_859093e0ed5edcd6(player, musicevent, trackarray);
      }
    }

    return;
  }

  assertmsg("<dev string:x24>");
}

function function_859093e0ed5edcd6(player, musicevent, trackarray) {
  if(!isDefined(player.var_61a7b5db3cf27971)) {
    return;
  }

  if(player.var_61a7b5db3cf27971["music_disabled"]) {
    return;
  }

  active_event = player.var_61a7b5db3cf27971["activeEvent"];

  if(active_event == musicevent) {
    return;
  }

  eventdata = player function_bf29b32d284c6a8d(musicevent);

  if(!isDefined(eventdata)) {
    return;
  }

  event_statename = eventdata.statename;

  if(!isDefined(event_statename)) {
    return;
  }

  var_9e9a0f17632bdc29 = eventdata.var_c712d55d99d7af78;

  if(!function_627e5ec9546734df(var_9e9a0f17632bdc29)) {
    return;
  }

  event_priority = eventdata.eventpriority;

  if(player function_f30434bb0103e318(event_priority)) {
    return;
  }

  if(player function_bb5615e55107cb71(musicevent)) {
    return;
  }

  player notify(#"hash_852ea487435d0dbd");
  eventstartdelay = eventdata.eventstartdelay;
  event_length = eventdata.eventlength;
  var_14cb719f9b895b63 = eventdata.var_92a6670f8e172ce7;
  player function_3f451ebacf2e4533(musicevent, event_length, event_priority, eventstartdelay);
  player function_7cdaea98282cdab0(musicevent, event_length, var_14cb719f9b895b63, eventstartdelay);
  level thread function_c855af206e3670e3(player, event_statename, trackarray, eventstartdelay);
}

function function_c855af206e3670e3(player, event_statename, trackarray, eventstartdelay) {
  player endon(#"disconnect");
  player endon(#"hash_852ea487435d0dbd");
  player endon(#"hash_25bfa197e16df507");

  if(eventstartdelay > 0) {
    wait eventstartdelay;
  }

  if(isDefined(player)) {
    if(isarray(trackarray)) {
      player setplayermusicstate(event_statename, trackarray);
      return;
    }

    player setplayermusicstate(event_statename);
  }
}

function function_4f253fd35ec68cbc(players, music_event_id) {
  if(isPlayer(players)) {
    players = [players];
  }

  if(isarray(players)) {
    foreach(player in players) {
      if(isPlayer(player) && !isagent(player)) {
        active_event = player.var_61a7b5db3cf27971["activeEvent"];

        if(isDefined(music_event_id)) {
          if(active_event == music_event_id) {
            player function_fc6bd251f203728e();
            player setplayermusicstate("");
            player notify(#"hash_25bfa197e16df507");
          }

          continue;
        }

        player function_fc6bd251f203728e();
        player setplayermusicstate("");
        player notify(#"hash_25bfa197e16df507");
      }
    }

    return;
  }

  assertmsg("<dev string:x50>");
}

function function_3f451ebacf2e4533(musicevent, event_length, event_priority, eventstartdelay) {
  if(event_length != 0) {
    self.var_61a7b5db3cf27971["activeEvent"] = musicevent;
    self.var_61a7b5db3cf27971["activeEventPriority"] = event_priority;

    if(event_length > 0) {
      thread function_4a869a690a26b441(eventstartdelay + event_length + 1);
    }

    return;
  }

  function_fc6bd251f203728e();
}

function function_7cdaea98282cdab0(musicevent, event_length, var_14cb719f9b895b63, eventstartdelay) {
  if(var_14cb719f9b895b63 <= 0) {
    return;
  }

  timetowait = utility::function_4b74c15943231980(var_14cb719f9b895b63);
  timetowait += utility::function_4b74c15943231980(eventstartdelay);

  if(event_length > 0) {
    timetowait += utility::function_4b74c15943231980(event_length);
  }

  self.var_61a7b5db3cf27971["cooldownEndTimes"][musicevent] = timetowait + gettime();
}

function function_bf29b32d284c6a8d(music_event_id) {
  if(music_event_id == "") {
    return;
  }

  statekey = self.var_61a7b5db3cf27971["musicbank"] ?? self.var_61a7b5db3cf27971["musicbankdefault"];

  if(!isDefined(statekey)) {
    return;
  }

  musicbank = audio_utility::function_72015cb5d5677cad("musicbank_bundles", statekey);

  if(!isDefined(musicbank)) {
    return;
  }

  musicevent = undefined;
  var_616e1a7d29b0df2b = musicbank.var_25e42c38932ccaf4;

  if(!isDefined(var_616e1a7d29b0df2b)) {
    var_616e1a7d29b0df2b = "default";
  }

  if(isarray(musicbank.var_729199aa7771deeb) && isDefined(musicbank.var_729199aa7771deeb[music_event_id])) {
    musicevent = musicbank.var_729199aa7771deeb[music_event_id];
  } else if(isarray(musicbank.musicevent)) {
    foreach(event in musicbank.musicevent) {
      if(event.eventid == music_event_id) {
        musicevent = event;
        break;
      }
    }
  }

  if(isDefined(musicevent)) {
    statename = undefined;
    eventstartdelay = 0;
    eventlength = 0;
    eventpriority = 0;
    var_92a6670f8e172ce7 = 0;
    var_c712d55d99d7af78 = "default";
    music_state = utility::array_random(musicevent.musicstates);

    if(isDefined(music_state)) {
      statename = music_state.statename;
    }

    if(isDefined(musicevent.eventstartdelay)) {
      eventstartdelay = musicevent.eventstartdelay;
    }

    if(isDefined(musicevent.eventlength)) {
      eventlength = musicevent.eventlength;
    }

    if(isDefined(musicevent.eventpriority)) {
      eventpriority = musicevent.eventpriority;
    }

    if(isDefined(musicevent.var_92a6670f8e172ce7)) {
      var_92a6670f8e172ce7 = musicevent.var_92a6670f8e172ce7;
    }

    if(isDefined(musicevent.var_c712d55d99d7af78)) {
      var_c712d55d99d7af78 = musicevent.var_c712d55d99d7af78;
    }

    return {
      #var_c712d55d99d7af78: var_c712d55d99d7af78, #var_92a6670f8e172ce7: var_92a6670f8e172ce7, #eventpriority: eventpriority, #eventlength: eventlength, #eventstartdelay: eventstartdelay, #statename: statename
    };
  }
}

function function_96c166c09b344538() {
  if(level.gamemodebundle.var_4f105518d87a5e1 && isDefined(level.gamemodebundle.var_faf239404f56b013)) {
    return true;
  }

  return false;
}

function function_627e5ec9546734df(var_ba923614276cba64) {
  return true;
}

function function_c38bbd90b1085674() {
  if(level.var_122f0ec859569086.var_381e9306b931987b) {
    return true;
  }

  return false;
}

function function_2194c80dafa12a29() {
  level.var_122f0ec859569086.var_381e9306b931987b = 1;
}

function function_633af2f4cf020850() {
  level.var_122f0ec859569086.var_381e9306b931987b = 0;
}

function function_9e41ebfa125d6fc1() {
  if(!isDefined(self.var_61a7b5db3cf27971)) {
    self.var_61a7b5db3cf27971 = [];
  }

  self.var_61a7b5db3cf27971["music_disabled"] = 1;
}

function function_7a910198a184c7b6() {
  if(!isDefined(self.var_61a7b5db3cf27971)) {
    self.var_61a7b5db3cf27971 = [];
  }

  self.var_61a7b5db3cf27971["music_disabled"] = 0;
}

function function_683e33ddcb824d18(eventid) {
  if(arraycontains(level.var_122f0ec859569086.var_8930ff838cbc44e, eventid)) {
    return;
  }

  level.var_122f0ec859569086.var_8930ff838cbc44e[level.var_122f0ec859569086.var_8930ff838cbc44e.size] = eventid;
}

function function_e146ca500a84f52f(eventid) {
  if(arraycontains(level.var_122f0ec859569086.var_8930ff838cbc44e, eventid)) {
    level.var_122f0ec859569086.var_8930ff838cbc44e = arrayremove(level.var_122f0ec859569086.var_8930ff838cbc44e, eventid);
  }
}

function function_f30434bb0103e318(incomingpriority) {
  if(isDefined(self.var_61a7b5db3cf27971["activeEvent"])) {
    if(isDefined(self.var_61a7b5db3cf27971["activeEventPriority"])) {
      if(self.var_61a7b5db3cf27971["activeEventPriority"] > incomingpriority) {
        return true;
      }
    }
  }

  return false;
}

function function_4a869a690a26b441(waittime) {
  self endon(#"disconnect");
  self endon(#"hash_852ea487435d0dbd");
  wait waittime;
  function_fc6bd251f203728e();
}

function function_fc6bd251f203728e() {
  if(!isDefined(self.var_61a7b5db3cf27971)) {
    self.var_61a7b5db3cf27971 = [];
  }

  self.var_61a7b5db3cf27971["activeEvent"] = undefined;
  self.var_61a7b5db3cf27971["activeEventPriority"] = undefined;
}

function function_bb5615e55107cb71(musicevent) {
  if(!isDefined(self.var_61a7b5db3cf27971["cooldownEndTimes"])) {
    self.var_61a7b5db3cf27971["cooldownEndTimes"] = [];
  }

  if(isDefined(self.var_61a7b5db3cf27971["cooldownEndTimes"][musicevent])) {
    if(gettime() < self.var_61a7b5db3cf27971["cooldownEndTimes"][musicevent]) {
      return true;
    } else {
      self.var_61a7b5db3cf27971["cooldownEndTimes"][musicevent] = undefined;
    }
  }

  return false;
}

function function_cf0583320b8b0d2(music_event_id) {
  if(music_event_id == "") {
    return false;
  }

  statekey = self.var_61a7b5db3cf27971["musicbank"] ?? self.var_61a7b5db3cf27971["musicbankdefault"];

  if(!isDefined(statekey)) {
    return false;
  }

  musicbank = audio_utility::function_72015cb5d5677cad("musicbank_bundles", statekey);

  if(!isDefined(musicbank)) {
    return false;
  }

  var_616e1a7d29b0df2b = musicbank.var_25e42c38932ccaf4;

  if(!isDefined(var_616e1a7d29b0df2b)) {
    var_616e1a7d29b0df2b = "default";
  }

  foreach(event in musicbank.musicevent) {
    if(event.eventid == music_event_id) {
      return true;
    }
  }

  return false;
}

function function_9f1344352533f3a7(player) {
  return player.var_61a7b5db3cf27971["activeEvent"];
}