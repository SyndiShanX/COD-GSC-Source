/**********************************************
 * Decompiled and Edited by SyndiShanX
 * Script: hashed\script_1746f14cc7bde851.gsc
**********************************************/

#using script_354b7d73ef5d4ead;
#using scripts\common\utility;

#namespace namespace_492d4ed3c588587e;

function init() {
  function_f29511759e3ab138();
  function_62c400e98e1569df();
  thread function_930e7b2a05f2b1b5();

  thread function_f629f8071d914c55();
}

function function_106d3cd3d57cf4f5() {
  return getdvarint(@ "hash_4424ca8b4ba52855", 0);
}

function function_f29511759e3ab138() {
  level.armsrace = spawnStruct();
  level.var_e298f874f79103ed = 0;
  level.var_c3258700fcc17d2 = getdvarint(@ "hash_3a46a72925b4f73d", 0);
  level.armsrace.start_delay = getdvarint(@ "hash_9bcad531e37e189f", 0);
  level.armsrace.change_interval = getdvarint(@ "hash_6d65b9271397b983", 30);
  level.armsrace.var_7b8b60b7a83dacfb = [];
  level.armsrace.var_7d990459773a78fd = [];
  var_3d71e60acb29c1fd = getDvar(@ "hash_d29a39db193366b3", "");

  if(var_3d71e60acb29c1fd != "") {
    level.armsrace.var_7b8b60b7a83dacfb = strtok(var_3d71e60acb29c1fd, ",");
  }

  if(getdvarint(@ "hash_7ede86a9bc79f83d", 1) == 1) {
    utility::registersharedfunc(#"gametype", #"hash_17812df302dd419a", &function_43b8f21016ee24e7);
  }
}

function function_62c400e98e1569df() {
  utility::registersharedfunc(#"gametype", #"hash_c9f08d54474fc48b", &function_86bab32eaa909797);
}

function function_86bab32eaa909797(var_f335c7605b3a6a48, botdifficulty) {
  if(var_f335c7605b3a6a48 == 0) {
    return "classtable:classtable_br_bot_armsrace_loadouts_phase1";
  }

  return "classtable:classtable_br_bot_armsrace_loadouts_phase2";
}

function function_2b5e4706e2adcd8f(time, countdowntime) {
  setomnvar("ui_br_quick_buystation_refresh_countdown", -1);

  if(!isDefined(countdowntime)) {
    countdowntime = 5;
  }

  tick_time = 0.1;

  while(time > 0) {
    time -= tick_time;

    if(time < 0) {
      time = 0;
    }

    if(time <= countdowntime) {
      setomnvar("ui_br_quick_buystation_refresh_countdown", time);
    }

    wait tick_time;
  }

  setomnvar("ui_br_quick_buystation_refresh_countdown", -1);
}

function function_930e7b2a05f2b1b5() {
  level endon(#"game_ended");
  level waittill(#"prematch_done");
  function_2b5e4706e2adcd8f(level.armsrace.start_delay);
  var_7b8b60b7a83dacfb = level.armsrace.var_7b8b60b7a83dacfb;
  var_7d990459773a78fd = level.armsrace.var_7d990459773a78fd;
  var_1ae31039c0b0d80 = 2;

  if(var_7b8b60b7a83dacfb.size == 0) {
    return;
  }

  printarray(var_7b8b60b7a83dacfb, "<dev string:x24>");

  changetimes = 0;

  while(true) {
    randomindex = randomintrange(0, var_7b8b60b7a83dacfb.size);
    var_7f9c5820ecf9c1dd = var_7b8b60b7a83dacfb[randomindex];
    var_ee2959415617142f = changetimes % var_1ae31039c0b0d80;
    var_b4c0acf8e1dcd457 = var_7d990459773a78fd[var_ee2959415617142f];
    var_7d990459773a78fd[var_ee2959415617142f] = var_7f9c5820ecf9c1dd;
    namespace_c1eb57f703cec4be::function_da1991d7d5596e0a(var_7f9c5820ecf9c1dd);

    if(isDefined(var_b4c0acf8e1dcd457)) {
      var_7b8b60b7a83dacfb[randomindex] = var_b4c0acf8e1dcd457;
    } else {
      var_7b8b60b7a83dacfb[randomindex] = undefined;

      if(isint(randomindex)) {
        function_cdc669dbc8ea2101(var_7b8b60b7a83dacfb);
      }
    }

    changetimes += 1;

    printarray(var_7b8b60b7a83dacfb, "<dev string:x24>");
    printarray(var_7d990459773a78fd, "<dev string:x49>");

    function_2b5e4706e2adcd8f(level.armsrace.change_interval);
  }
}

function function_43b8f21016ee24e7(kiosk, itemdata) {
  if(itemdata.type == "weapon") {
    return 1;
  }
}

function printarray(arr, tag) {
  logstring(tag + arr.size);

  foreach(ele in arr) {
    logstring(tag + ele);
  }

  logstring("<dev string:x69>");
}

function function_f629f8071d914c55() {}

# /