/*************************************************************
 * Decompiled and Edited by SyndiShanX
 * Script: scripts\mp\br\gametypes\br_publicevents_meter.gsc
*************************************************************/

#using scripts\mp\br\gametypes\br_dev.gsc;
#using scripts\mp\br\gametypes\br_publicevents.gsc;
#using scripts\common\omnvar_utility;
#using scripts\common\script;
#using scripts\common\utility;
#using scripts\mp\flags;

#namespace br_publicevents_meter;

function init() {
  level.var_9b5ecff11fb1b9d6 = spawnStruct();
  level.var_9b5ecff11fb1b9d6.timescompleted = 0;
  level.var_9b5ecff11fb1b9d6.state = 0;
  level.var_9b5ecff11fb1b9d6.targets = function_9b28ca4930622c71();

  if(function_d7a09e27a2ddab8e()) {
    level.var_9b5ecff11fb1b9d6.var_c15ab3855b429d99 = function_6e9c7ceabbc36444();
  }

  level.var_9b5ecff11fb1b9d6.timer = spawnStruct();
  level.var_9b5ecff11fb1b9d6.timer.duration = level.var_9b5ecff11fb1b9d6.targets[0];
  thread function_ba5553a84113ac87();

  function_728a5ccb9cecae47();
}

function function_3579c7d501f13cef() {
  return getdvarint(@ "hash_4558abf9d259b284", 0) > 0;
}

function function_d7a09e27a2ddab8e() {
  return getdvarint(@ "scr_br_pe_meter_predetermined_events_enabled", 1) > 0;
}

function function_9b28ca4930622c71() {
  var_2775e4f818fb071d = getDvar(@ "hash_bc9d24d7d03581e3", "0 0 0");
  var_547b8a5217454b25 = [];

  if(var_2775e4f818fb071d != "") {
    var_cb87b17d283434f0 = strtok(var_2775e4f818fb071d, " ");

    foreach(target in var_cb87b17d283434f0) {
      targetvalue = int(target);
      var_547b8a5217454b25[var_547b8a5217454b25.size] = targetvalue;
    }
  }

  return var_547b8a5217454b25;
}

function function_8ef0c602af29d92c(eventname) {
  var_acf417c99a1c26b7 = getDvar(hashcat(@ "hash_abb46656d4b7e51c", eventname, "_pe_meter_event_weights"), "0 0 0 0 0 0 0 0");
  var_6dc02acf6b07a4a7 = [];

  if(var_acf417c99a1c26b7 != "") {
    var_81c66ecf1b4ec281 = strtok(var_acf417c99a1c26b7, " ");

    foreach(weight in var_81c66ecf1b4ec281) {
      var_6dc02acf6b07a4a7[var_6dc02acf6b07a4a7.size] = float(weight);
    }
  }

  return var_6dc02acf6b07a4a7;
}

function private function_6e9c7ceabbc36444() {
  var_c15ab3855b429d99 = spawnStruct();
  var_c15ab3855b429d99.eventtypes = [];
  var_4ce43ddbd0ef949e = getDvar(@ "scr_br_pe_meter_predetermined_events", "");
  var_4d63578308f9369d = strtok(var_4ce43ddbd0ef949e, ",");

  if(var_4d63578308f9369d.size == 0) {
    script::demoforcesre("Public Event Meters: No predetermined public events set! Set dvar 'scr_br_pe_meter_predetermined_events'");
    return;
  }

  for(i = 0; i < var_4d63578308f9369d.size; i++) {
    var_c15ab3855b429d99.eventtypes[i] = [];
    meterevents = strtok(var_4d63578308f9369d[i], " ");

    foreach(event in meterevents) {
      if(event.size == 0) {
        continue;
      }

      var_c15ab3855b429d99.eventtypes[i][var_c15ab3855b429d99.eventtypes[i].size] = getxhashasset(event);
    }
  }

  return var_c15ab3855b429d99;
}

function function_e77d68f68a9a6e76() {
  meterlevel = level.var_9b5ecff11fb1b9d6.timescompleted;
  meterlevel = clamp(meterlevel, 0, level.var_9b5ecff11fb1b9d6.targets.size - 1);
  return int(meterlevel);
}

function function_3a7daaaa98464cc6() {
  endtimems = level.var_9b5ecff11fb1b9d6.timer.endtime;

  if(!isDefined(endtimems)) {
    return;
  }

  currenttimems = gettime();

  if(currenttimems >= endtimems) {
    return;
  }

  meterlevel = function_e77d68f68a9a6e76();
  var_db6fabc51a76faaa = utility::function_4b74c15943231980(level.var_9b5ecff11fb1b9d6.targets[meterlevel]);

  if(var_db6fabc51a76faaa <= 0) {
    assertmsg("<dev string:x24>");
    var_db6fabc51a76faaa = 1;
  }

  starttimems = endtimems - var_db6fabc51a76faaa;
  timeelapsed = currenttimems - starttimems;
  var_c462407b993fbcfb = timeelapsed / var_db6fabc51a76faaa;
  return var_c462407b993fbcfb;
}

function function_8d403249f88e4fa5() {
  if(!level.var_9b5ecff11fb1b9d6.var_f975f4a4814d9bda) {
    return false;
  }

  return level.var_9b5ecff11fb1b9d6.timescompleted > level.var_9b5ecff11fb1b9d6.targets.size - 1;
}

function private function_ba5553a84113ac87() {
  self notify(#"hash_7ac0d96e611be07");
  self endon(#"hash_7ac0d96e611be07");
  level endon(#"cancel_public_event");
  flags::gameflagwait("prematch_done");
  function_8c4945d1b37cfa5(1);
  thread function_a07592046f99cf10();
}

function private function_636f709b6065e6eb() {
  meterlevel = function_e77d68f68a9a6e76();

  if(function_d7a09e27a2ddab8e()) {
    eventtypes = level.var_9b5ecff11fb1b9d6.var_c15ab3855b429d99.eventtypes[meterlevel];

    foreach(eventtype in eventtypes) {
      level thread br_publicevents::runpubliceventoftype(eventtype, 1, meterlevel, 1);
    }
  } else {
    level thread br_publicevents::choosepubliceventtype(1, meterlevel, 1);
  }

  level.var_9b5ecff11fb1b9d6.timescompleted += 1;
}

function private function_a07592046f99cf10() {
  self notify(#"hash_338a6cdbe11e8d40");
  self endon(#"hash_338a6cdbe11e8d40");
  level endon(#"game_ended");

  while(true) {
    meterlevel = function_e77d68f68a9a6e76();
    target = level.var_9b5ecff11fb1b9d6.targets[meterlevel];
    endtime = gettime() + target * 1000;
    function_8c4945d1b37cfa5(1);
    function_70f4cde9daa4a7d4(endtime);
    function_d0991ec5846f2b31(target);

    while(gettime() < level.var_9b5ecff11fb1b9d6.timer.endtime || level.var_9b5ecff11fb1b9d6.state == 0) {
      wait 0.1;
    }

    function_8c4945d1b37cfa5(2);
    function_636f709b6065e6eb();

    while(br_publicevents::function_c0107b0309333b0d()) {
      level utility::waittill_any("br_pe_end", "cancel_public_event");
    }

    if(level.var_9b5ecff11fb1b9d6.var_a3bf88e374a5882c) {
      function_8c4945d1b37cfa5(3);
      return;
    }

    waitframe();
  }
}

function function_867babbd9eab0091(seconds) {
  if(!isDefined(seconds) || seconds == 0 || !isDefined(level.var_9b5ecff11fb1b9d6.timer.endtime)) {
    return;
  }

  endtime = level.var_9b5ecff11fb1b9d6.timer.endtime;
  endtime += seconds * 1000;
  function_70f4cde9daa4a7d4(endtime);
}

function function_a3bf88e374a5882c() {
  level.var_9b5ecff11fb1b9d6.var_a3bf88e374a5882c = 1;
}

function function_b26490b1e738864f() {
  if(level.var_9b5ecff11fb1b9d6.var_a3bf88e374a5882c) {
    level thread function_ba5553a84113ac87();
  }
}

function private function_8c4945d1b37cfa5(state) {
  if(!isDefined(state) || level.var_9b5ecff11fb1b9d6.state == state) {
    return;
  }

  assert(-1, "<dev string:x68>");
  level.var_9b5ecff11fb1b9d6.state = state;
  omnvar_utility::function_8b206c75cb7ad548("ui_br_pe_meter_data", 0, 2, state);
}

function private function_70f4cde9daa4a7d4(endtime) {
  level.var_9b5ecff11fb1b9d6.timer.endtime = endtime;
  secondsendtime = int(endtime / 1000);
  omnvar_utility::function_8b206c75cb7ad548("ui_br_pe_meter_data", 2, 11, secondsendtime);
}

function private function_d0991ec5846f2b31(duration) {
  level.var_9b5ecff11fb1b9d6.timer.duration = duration;
  omnvar_utility::function_8b206c75cb7ad548("ui_br_pe_meter_data", 13, 8, duration);
}

function function_728a5ccb9cecae47() {
  br_dev::registerhandlecommand(&function_e78ba1d577b51e3a);
}

function private function_e78ba1d577b51e3a(cmd, args) {
  if(cmd != "<dev string:xc4>") {
    return;
  }

  switch (args[0]) {
    case #"hash_c61546c10a51754":
      function_867babbd9eab0091(int(args[1]));
      break;
    case #"hash_e9545d0bee0d374a":
      level.var_9b5ecff11fb1b9d6.timescompleted = int(args[1]);
      break;
    default:
      break;
  }
}

# /